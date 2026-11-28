import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { RoomEnvironment } from 'three/addons/environments/RoomEnvironment.js';
import { createBakedMotion } from './baked-motion.js';
import { loadOfflineGlb } from './assets.js';
import { renderQuality } from './render-quality.js';
import { createAdaptiveResolution, adaptiveEnabled } from './adaptive-resolution.js';
import { applyCharacter, characterAsset } from './characters.js';
import { loadFlareV5 } from './v5/renderer.js';
import { createV5TeachingMotion } from './v5/teaching-motion.js';
import { legacyLoopBounds, legacyPoseBounds } from './v5/legacy-framing.js';

export const DEFAULT_PLAYBACK_SPEED = 0.25;

export const CAMERA_PRESETS = {
  standard: new THREE.Vector3(0.18, 0.38, 1), front: new THREE.Vector3(0, 0.15, 1),
  side: new THREE.Vector3(1, 0.2, 0), back: new THREE.Vector3(0, 0.15, -1),
};

export class FlarePlayer {
  constructor(container, callbacks = {}) {
    this.container = container; this.callbacks = callbacks;
    this.scene = new THREE.Scene(); this.camera = new THREE.PerspectiveCamera(32, 1, 0.02, 40); this.baseFov = 32;
    // The canvas always fills the whole stage; the host covers its bottom
    // `viewInset` px with chrome (transport or the detail panel). The view is
    // framed into the visible part above it, so entering or leaving detail is
    // a camera move, never a WebView resize.
    this.viewTop = 0; this.viewInset = 0; this.viewInsetTarget = 0;
    this.stageHandoffFrames = 0;
    this.time = 0; this.period = 9; this.playing = false; this.speed = DEFAULT_PLAYBACK_SPEED; this.loopRange = null;
    this.visible = true; this.disposed = false; this.contextLost = false; this.sceneDirty = false; this.dirty = true;
    this.framingMode = 'main';
    this.loopBounds = new THREE.Box3(); this.stageProps = [];
    // Moving frames draw at a lower density; still frames at the quality's
    // full density. ?adaptive=0 keeps the fixed-density renderer.
    this.adaptive = createAdaptiveResolution({ enabled: adaptiveEnabled(location.search) });
    this.cameraMoved = false; this.shadowFresh = false;
    // Relative cost counters for ?perf=1 and offline checks (no GPU readback).
    this.perf = { renders: 0, colorPixels: 0, shadowPasses: 0, shadowPixels: 0, skippedShadows: 0,
      calls: 0, triangles: 0, intervals: [], renderTimes: [], lastRenderTick: -1, ticks: 0, resizes: 0 };
    this.renderer = new THREE.WebGLRenderer({ alpha: true, antialias: true, powerPreference: 'high-performance' });
    this.renderer.setClearColor(0x101116, 0);
    this.renderer.outputColorSpace = THREE.SRGBColorSpace;
    this.renderer.toneMapping = THREE.ACESFilmicToneMapping; this.renderer.toneMappingExposure = 1.15;
    this.renderer.domElement.setAttribute('aria-label', '托马斯全旋 3D 动画，可拖动旋转与双指缩放');
    container.prepend(this.renderer.domElement);
    this.controls = new OrbitControls(this.camera, this.renderer.domElement);
    Object.assign(this.controls, { enableDamping: true, dampingFactor: 0.13, enablePan: false, minDistance: 0.45, maxDistance: 7, minPolarAngle: 0.12, maxPolarAngle: Math.PI * 0.9 });
    // An orbit-only change bypasses the `dirty` setter, so the next frame
    // knows the pose, lights and stage did not change.
    this.onControlsChange = () => { this.requestRedraw(); this.cameraMoved = true; };
    this.controls.addEventListener('change', this.onControlsChange);
    this.autoFrame = true;
    this.controls.addEventListener('start', () => { this.autoFrame = false; this.glide = null; });
    this.glide = null;
    this.scene.add(new THREE.HemisphereLight(0xf6f2ea, 0x3c3a3e, 2));
    this.keyLight = new THREE.DirectionalLight(0xffead2, 3.7); this.keyLight.position.set(-2.5, 4, 4); this.scene.add(this.keyLight);
    const rim = new THREE.DirectionalLight(0xf0f2ff, 2.2); rim.position.set(2, 2, -3); this.scene.add(rim); this.rimLight = rim;
    const fill = new THREE.DirectionalLight(0xe2e2ea, 0.8); fill.position.set(4, 0.7, 2); this.scene.add(fill);
    // V5's toon, hair and stage materials provide their own lighting. Only
    // the older standard-material actors need the room environment.
    if (!callbacks.v5) this.createEnvironment();
    this.scene.environmentIntensity = 0.32;
    this.renderer.shadowMap.type = THREE.PCFSoftShadowMap;
    this.keyLight.shadow.mapSize.set(1024, 1024); this.keyLight.shadow.bias = -0.0004; this.keyLight.shadow.normalBias = 0.02; this.keyLight.shadow.radius = 6;
    Object.assign(this.keyLight.shadow.camera, { left: -1.9, right: 1.9, top: 1.9, bottom: -1.9, near: 1, far: 12 });
    this.keyLight.shadow.camera.updateProjectionMatrix();
    this.shadowCatcher = new THREE.Mesh(new THREE.PlaneGeometry(8, 8), new THREE.ShadowMaterial({ color: 0x000000, opacity: 0.28 }));
    this.shadowCatcher.rotation.x = -Math.PI / 2; this.shadowCatcher.position.y = -0.006; this.shadowCatcher.receiveShadow = true;
    this.floor = litFloor(); this.stageProps.push(this.shadowCatcher, this.floor); this.scene.add(...this.stageProps);
    this.setQuality('medium');
    this.resizeObserver = new ResizeObserver(() => this.resize()); this.resizeObserver.observe(container); this.resize();
    this.onVisibility = () => {
      this.trainingHub?.setVisible?.(this.visible && !document.hidden);
      if (document.hidden) { this.playing = false; this.stop(); callbacks.onTime?.(this.time); }
      else if (this.visible) { this.dirty = true; this.start(); }
    };
    this.onContextLost = event => {
      event.preventDefault(); this.contextLost = true; this.playing = false; this.stop(); this.shadowFresh = false;
      // Three.js keeps disposal listeners on CPU resources. Release their old
      // GL bindings while loss is active; the arrays/materials remain reusable
      // and the restored renderer uploads them to its fresh resource cache.
      disposeTree(this.scene);
      this.keyLight.shadow.map?.dispose(); this.keyLight.shadow.map = null;
      // Release the environment's old context handles while the context is
      // lost. After restore, build a new PMREM rather than deleting stale GPU
      // handles in the new context.
      this.scene.environment = null; this.environment?.dispose(); this.environment = null;
      callbacks.onContext?.(false); callbacks.onTime?.(this.time);
    };
    this.onContextRestored = () => {
      this.contextLost = false;
      if (!callbacks.v5) {
        if (this.trainingHub?.getState()?.mode === 'muscle') this.needsActorEnvironment = true;
        else this.createEnvironment();
      }
      this.dirty = true; this.resize(); this.start(); callbacks.onContext?.(true);
    };
    document.addEventListener('visibilitychange', this.onVisibility);
    this.renderer.domElement.addEventListener('webglcontextlost', this.onContextLost);
    this.renderer.domElement.addEventListener('webglcontextrestored', this.onContextRestored);
  }

  // Every request outside the orbit handler may change the scene itself.
  get dirty() { return this.redraw; }
  set dirty(value) {
    if (value) { this.sceneDirty = true; this.requestRedraw(); }
    else this.redraw = false;
  }
  /** Redraw for overlay-only motion (labels): pose, lights and stage unchanged. */
  requestRedraw() {
    this.redraw = true;
    if (this.demandFrames) this.start();
  }

  createEnvironment() {
    this.environment?.dispose();
    const pmrem = new THREE.PMREMGenerator(this.renderer), room = new RoomEnvironment();
    this.environment = pmrem.fromScene(room, 0.04); this.scene.environment = this.environment.texture;
    this.needsActorEnvironment = false;
    room.dispose(); pmrem.dispose();
  }

  releaseActorGpu() {
    // Disposal invalidates Three's GPU caches. The rig, materials and decoded
    // arrays still belong to the actor scene and are uploaded if it returns.
    disposeTree(this.scene);
    const shadow = this.keyLight.shadow;
    shadow?.map?.dispose();
    if (shadow) shadow.map = null;
    this.shadowFresh = false;
    this.renderer.renderLists?.dispose();
    if (this.environment) {
      this.scene.environment = null;
      this.environment.dispose();
      this.environment = null;
      this.needsActorEnvironment = true;
    }
  }

  async load() {
    if (this.callbacks.v5) {
      const stage = await loadFlareV5(this.renderer, { scene: this.scene });
      if (this.disposed) { stage.dispose(); return; }
      this.v5 = stage;
      this.coach = stage.root;
      this.motion = createV5TeachingMotion(stage);
      this.period = this.motion.clock.period;
      this.loopBounds.min.fromArray(legacyLoopBounds.min);
      this.loopBounds.max.fromArray(legacyLoopBounds.max);
      this.v5.setShadowsEnabled(this.renderer.shadowMap.enabled);
      this.setTime(0); this.resetView(); this.start();
      return;
    }
    // Relative URLs work under Flutter asset paths, localhost and Android's WebView origin.
    const [gltf, rig] = await Promise.all([
      // The App's saved body selection supplies ?body=training for the faceless
      // collar-fixed training human. The original actor remains the other choice;
      // both use the identical 22-bone rig and v42/R17 clip.
      // ?character= picks one of the dressed characters on the same bodies.
      loadOfflineGlb(characterAsset(this.callbacks.character ?? { base: new URLSearchParams(location.search).get('body') === 'training' ? 'training' : 'coach' })),
      fetch(new URL('./coach/coach-v41-rig.json', document.baseURI)).then(response => {
        if (!response.ok) throw new Error('rig_load_failed'); return response.json();
      }),
    ]);
    if (this.disposed) { disposeTree(gltf.scene); return; }
    this.coach = gltf.scene; this.shadowFresh = false;
    applyCharacter(this.coach, this.callbacks.character);
    if (this.callbacks.character?.rim) this.rimLight.color.set(this.callbacks.character.rim);
    applyTrainingClothSink(this.coach);
    // The actor already contains the baked waist helpers. Playback uses the
    // supplied tracks without a second IK pass; historical study assets remain
    // available on disk and are not loaded or attached to the current actor.
    this.motion = createBakedMotion(gltf, rig);
    this.coach.traverse(object => { if (object.isMesh) object.castShadow = this.renderer.shadowMap.enabled; });
    this.scene.add(this.coach); this.period = this.motion.getMetrics().period;
    for (let i = 0; i < 18; i++) {
      this.motion.update(i * this.period / 18); const bounds = this.motion.getMetrics().bounds;
      this.loopBounds.union(new THREE.Box3(new THREE.Vector3().fromArray(bounds.min), new THREE.Vector3().fromArray(bounds.max)));
    }
    this.loopBounds.expandByScalar(rig.height * 0.045);
    this.setTime(0); this.resetView(); this.start();
  }

  start() {
    if (this.running || this.disposed || this.contextLost || !this.visible || document.hidden) return;
    this.running = true; this.last = performance.now();
    this.scheduleFrame();
  }
  stop() {
    this.running = false;
    if (this.animationFrame != null) cancelAnimationFrame(this.animationFrame);
    this.animationFrame = null;
  }
  setDemandFrames(enabled) {
    if (!!this.demandFrames === enabled) return;
    this.demandFrames = enabled;
    this.dirty = true;
    this.start();
  }
  scheduleFrame() {
    if (!this.running || this.animationFrame != null) return;
    this.animationFrame = requestAnimationFrame(now => {
      this.animationFrame = null;
      const moving = this.tick(now);
      if (!this.running || this.animationFrame != null) return;
      if (!this.demandFrames || moving || this.dirty || this.adaptive.moving) this.scheduleFrame();
      else this.running = false;
    });
  }
  tick(now) {
    const interval = Math.max(0, now - this.last);
    const delta = Math.min(interval / 1000, 0.06); this.last = now;
    const animated = !!(this.motion && this.playing && !this.stageHandoffFrames);
    if (animated) {
      this.time = this.motion.clock.advance(this.time, delta, this.speed, this.loopRange);
      this.motion.update(this.time); this.callbacks.onTime?.(this.time); this.dirty = true;
    }
    if (!this.hubFlight && !this.stageHandoffFrames) {
      this.stepGlide(now);
      if (!this.trainingHub) this.controls.update();
    }
    const hubMoving = !this.hubFlight?.returning && !this.stageHandoffFrames && this.trainingHub?.tick(now);
    const flightMoving = this.hubFlight?.sample(now);
    if (flightMoving) this.dirty = true;
    const moving = animated || !!this.glide || !!this.projectionGlide || this.cameraMoved || hubMoving;
    // A frame requested only by the orbit keeps the pose and the shadow map.
    this.cameraOnly = this.cameraMoved && !this.sceneDirty;
    this.cameraMoved = false;
    const density = this.adaptive.update(now, moving, interval);
    const ratio = this.stagePixelRatio(density.ratio);
    if (ratio !== this.renderer.getPixelRatio()) { this.applyPixelRatio(ratio); this.dirty = true; }
    this.perf.ticks++;
    if (this.dirty) {
      // Render hooks may request another frame while an effect settles.
      // Consume this frame's request before running those hooks.
      this.redraw = false; this.sceneDirty = false; const complete = this.render(); this.callbacks.onRender?.(complete);
      this.hubFlight?.rendered();
      if (this.stageHandoffFrames > 0) {
        this.stageHandoffFrames--;
        this.requestRedraw();
      }
      const perf = this.perf;
      if (perf.lastRenderTick === perf.ticks - 1) pushRing(perf.intervals, interval, 240);
      perf.lastRenderTick = perf.ticks; pushRing(perf.renderTimes, now, 240);
    }
    return moving || flightMoving;
  }
  render() {
    if (this.trainingHub && !this.hubFlight?.returning) return this.trainingHub.render();
    this.callbacks.onBeforeRender?.();
    const flight = this.hubFlight;
    const bottom = flight?.bottomInset ?? this.viewInset;
    const top = flight?.topInset ?? this.viewTop ?? 0;
    this.withStageScissor(bottom, top, () => this.renderActor(this.scene, flight?.camera ?? this.camera,
      !!flight || (this.adaptive.enabled && this.cameraOnly)));
    this.cameraOnly = false;
    const r = this.renderer;
    const perf = this.perf, canvas = r.domElement;
    perf.renders++; perf.colorPixels += canvas.width * canvas.height;
    perf.calls = r.info.render.calls; perf.triangles = r.info.render.triangles;
  }
  withStageScissor(bottom, top, render) {
    const r = this.renderer, height = this.container.clientHeight;
    top = Math.round(top);
    bottom = Math.round(bottom);
    if (top + bottom === 0) return render();
    // Match the destination viewport at the handoff, including its shadow.
    r.setScissorTest(false); r.clear();
    if (top + bottom >= height) return;
    r.setScissor(0, bottom, this.container.clientWidth, height - bottom - top);
    r.setScissorTest(true);
    try { return render(); }
    finally { r.setScissorTest(false); }
  }
  renderActor(scene, camera, reusePoseShadow) {
    const r = this.renderer;
    if (scene === this.scene && this.needsActorEnvironment) this.createEnvironment();
    const time = this.hubFlight?.poseTime ?? this.time;
    const shadows = r.shadowMap.enabled && this.keyLight.castShadow && scene === this.scene;
    // While the rig is paused, the light-space shadow follows the camera
    // from the existing map. A new pose gets its own projection.
    const reuse = reusePoseShadow && shadows && this.shadowFresh && this.shadowPoseTime === time;
    const autoUpdate = r.shadowMap.autoUpdate;
    if (reuse) { r.shadowMap.autoUpdate = false; r.shadowMap.needsUpdate = false; }
    try { r.render(scene, camera); }
    finally { r.shadowMap.autoUpdate = autoUpdate; }
    if (reuse) this.perf.skippedShadows++;
    else if (shadows) {
      const size = this.keyLight.shadow.mapSize;
      this.perf.shadowPasses++; this.perf.shadowPixels += size.x * size.y;
      this.shadowFresh = !!this.keyLight.shadow.map;
      this.shadowPoseTime = time;
    }
  }
  setViewTop(px) {
    const top = Math.max(0, px);
    if (this.viewTop === top) return;
    this.viewTop = top;
    this.updateFramingTarget();
    this.viewBias = { ...this.viewBiasTarget };
    this.applyProjection();
    if (this.autoFrame && this.motion) this.resetView();
    this.dirty = true;
  }
  /** Bottom px of the stage hidden under host chrome. A running glide carries
   * the change; otherwise it eases on its own (reduced motion: at once). */
  setViewInset(px, animate = true) {
    const value = Math.max(0, Number(px) || 0);
    if (Math.abs(value - this.viewInsetTarget) < 0.5 && Math.abs(value - this.viewInset) < 0.5 && !this.glide) return;
    this.viewInsetTarget = value;
    this.updateFramingTarget();
    if (animate && this.projectionGlide) {
      this.projectionGlide.toInset = value;
      this.projectionGlide.toBias = { ...this.viewBiasTarget };
      return;
    }
    const canGlide = this.running || (this.demandFrames && this.visible && !document.hidden && !this.contextLost);
    if (animate && canGlide && Math.abs(value - this.viewInset) > 0.5) {
      this.glideTo(this.camera.position.clone(), this.controls.target.clone(), 420);
    } else { this.projectionGlide = null; this.viewInset = value; this.viewBias = { ...this.viewBiasTarget }; this.applyProjection(); }
    this.dirty = true;
  }
  setTime(time) {
    this.time = THREE.MathUtils.clamp(time, 0, this.period);
    this.motion?.update(this.time); this.coach?.updateMatrixWorld(true); this.dirty = true;
    this.callbacks.onTime?.(this.time);
  }
  pacingRate(time) { return (this.motion.clock.toSequence(Math.min(this.motion.clock.toWall(time) + 0.001, this.motion.clock.duration)) - time) / 0.001; }
  paceStep(delta) { return this.motion.clock.advance(this.time, delta, this.speed, this.loopRange) - this.time; }
  getMetrics() { return this.motion?.getMetrics() ?? null; }
  getMotionCameraBounds() {
    return this.v5 ? legacyPoseBounds(this.time) : this.getMetrics().bounds;
  }
  setVisible(visible) {
    this.visible = !!visible;
    this.trainingHub?.setVisible?.(this.visible && !document.hidden);
    if (this.visible && !document.hidden) { this.dirty = true; this.start(); }
    else { this.playing = false; this.stop(); this.callbacks.onTime?.(this.time); }
  }
  setQuality(value) {
    const quality = renderQuality(value); this.quality = quality.name; this.shadowFresh = false;
    this.updatePixelRatio();
    this.renderer.shadowMap.enabled = quality.shadows; this.keyLight.castShadow = quality.shadows;
    this.shadowCatcher.visible = quality.shadows;
    if (this.v5) this.v5.setShadowsEnabled(quality.shadows);
    else this.coach?.traverse(object => { if (object.isMesh) object.castShadow = quality.shadows; });
    this.dirty = true; this.resize();
  }
  updatePixelRatio() {
    // The quality setting owns resolution. Changing detail mode must not
    // reallocate the canvas buffer midway through a camera transition.
    // Adaptive density only lowers moving frames below this full density.
    const full = renderQuality(this.quality, window.devicePixelRatio).pixelRatio;
    this.fullPixelRatio = full;
    this.applyPixelRatio(this.stagePixelRatio(this.adaptive.configure(full, this.quality)));
  }
  holdStageHandoff() {
    // Hold the last drawn buffer for the first two destination frames.
    this.stageHandoffRatio = this.renderer.getPixelRatio();
    this.stageHandoffFrames = 2;
    this.requestRedraw();
  }
  stagePixelRatio(adaptiveRatio) {
    if (this.hubFlight) return this.hubFlight.pixelRatio ?? this.fullPixelRatio;
    return this.stageHandoffFrames > 0 ? this.stageHandoffRatio : adaptiveRatio;
  }
  applyPixelRatio(ratio) {
    // setPixelRatio reallocates the drawing buffer; only call it on a change.
    if (this.renderer.getPixelRatio() === ratio) return;
    this.renderer.setPixelRatio(ratio); this.perf.resizes++;
  }
  resize() {
    const width = this.container.clientWidth, height = this.container.clientHeight;
    if (!(width > 0 && height > 0)) return;
    const changed = this.lastSize !== `${width}x${height}`;
    this.lastSize = `${width}x${height}`;
    this.updateFramingTarget();
    this.applyProjection();
    if (changed) this.renderer.setSize(width, height);
    if (changed && this.autoFrame && this.motion) this.resetView();
    if (changed && this.framingMode === 'detail') this.callbacks.onResize?.();
    this.dirty = true;
  }
  /** Visible stage height for an inset (the part above the host's chrome). */
  visibleHeight(inset = this.viewInset) { return Math.max(1, this.container.clientHeight - (this.viewTop ?? 0) - inset); }
  updateFramingTarget() {
    const width = this.container.clientWidth, visible = this.visibleHeight(this.viewInsetTarget);
    const fullStage = this.framingMode === 'main' && width <= 600 && visible >= 500;
    this.insetLeft = this.framingMode === 'detail' || fullStage ? 0 : visible <= 320 ? 48 : 64;
    this.viewBiasTarget = { x: fullStage ? 10 / 390 : -this.insetLeft / (2 * Math.max(1, width)),
      y: fullStage ? 0.5 - 187 / 650 : 0 };
    this.viewBias ??= { ...this.viewBiasTarget };
  }
  applyProjection() {
    const width = this.container.clientWidth, canvasHeight = this.container.clientHeight;
    const top = this.viewTop ?? 0;
    const height = canvasHeight - top;
    if (!(width > 0 && height > 0)) return;
    const visible = this.visibleHeight();
    // Map the original home lens into its rectangle inside the shared canvas.
    this.camera.fov = THREE.MathUtils.radToDeg(2 * Math.atan(Math.tan(THREE.MathUtils.degToRad(this.baseFov / 2)) * height / visible));
    if (!this.viewBias) this.updateFramingTarget();
    // h1 embeds the 650px stage at global y108. Lift the visual composition
    // 40px from the first pass. Only 10px of the static reference's horizontal
    // shift is retained for v38; its slightly wider envelope is fitted below.
    this.offsetY = visible * this.viewBias.y + (height - visible) / 2;
    this.offsetX = width * this.viewBias.x;
    this.camera.setViewOffset(width, height, this.offsetX, this.offsetY - top, width, canvasHeight);
  }
  setFramingMode(value) { this.framingMode = value; this.resize(); }
  resetView(direction = CAMERA_PRESETS.standard) {
    this.autoFrame = true;
    const fullStage = this.container.clientWidth <= 600 && this.visibleHeight(this.viewInsetTarget) >= 500;
    this.fitBounds(this.loopBounds, direction, fullStage ? 0.75 : this.container.clientWidth <= 600 ? 0.78 : 0.74);
  }
  setCameraView(position, target) {
    this.glide = null; this.projectionGlide = null;
    // A quick model switch must not carry an unfinished orbit into the next
    // model's camera. Flush its damping before installing the saved view.
    const damping = this.controls.enableDamping;
    this.controls.enableDamping = false; this.controls.update(); this.controls.enableDamping = damping;
    this.controls.target.copy(target); this.camera.position.copy(position);
    this.viewInset = this.viewInsetTarget;
    this.updateFramingTarget(); this.viewBias = { ...this.viewBiasTarget }; this.applyProjection();
    this.controls.update(); this.dirty = true;
  }
  /** Ease the camera to a view instead of cutting to it (detail open/close).
   * The camera orbits the subject: the target moves in a straight line, the
   * offset from it travels on a sphere (shortest azimuth, never over the top)
   * and the distance eases geometrically. A straight position lerp would cut
   * through or past the body when the two views face opposite sides, which
   * reads as a sudden zoom-in and a flip. Longer turns get a little more time. */
  glideTo(position, target, ms = null) {
    const reduce = typeof matchMedia === 'function' && matchMedia('(prefers-reduced-motion: reduce)').matches;
    if ((!this.running && !this.demandFrames) || reduce || ms === 0) { this.setCameraView(position, target); return; }
    const damping = this.controls.enableDamping;
    this.controls.enableDamping = false; this.controls.update(); this.controls.enableDamping = damping;
    const fromT = this.controls.target.clone(), toT = target.clone();
    const from = new THREE.Spherical().setFromVector3(this.camera.position.clone().sub(fromT));
    const to = new THREE.Spherical().setFromVector3(position.clone().sub(toT));
    let dTheta = to.theta - from.theta;
    dTheta = Math.atan2(Math.sin(dTheta), Math.cos(dTheta));
    const turn = Math.abs(dTheta) + Math.abs(to.phi - from.phi);
    const duration = ms ?? Math.round(Math.min(900, 560 + turn * 110));
    this.updateFramingTarget();
    this.glide = { fromP: this.camera.position.clone(), fromT, toP: position.clone(), toT,
      from, dTheta, to, start: performance.now(), ms: duration, fromInset: this.viewInset, toInset: this.viewInsetTarget,
      fromBias: { ...this.viewBias }, toBias: { ...this.viewBiasTarget } };
    // Pointer orbiting interrupts only the camera. The host's panel still
    // settles into place, so its inset and projection must finish separately.
    this.projectionGlide = this.glide;
    this.dirty = true;
  }
  stepGlide(now) {
    const projection = this.projectionGlide;
    if (projection) {
      const k = THREE.MathUtils.clamp((now - projection.start) / projection.ms, 0, 1);
      const e = k < 0.5 ? 4 * k * k * k : 1 - Math.pow(-2 * k + 2, 3) / 2;
      this.viewInset = projection.fromInset + (projection.toInset - projection.fromInset) * e;
      this.viewBias = { x: THREE.MathUtils.lerp(projection.fromBias.x, projection.toBias.x, e),
        y: THREE.MathUtils.lerp(projection.fromBias.y, projection.toBias.y, e) };
      if (k >= 1) { this.viewInset = projection.toInset; this.viewBias = { ...projection.toBias }; this.projectionGlide = null; }
      this.applyProjection(); this.dirty = true;
    }
    const g = this.glide; if (!g) return;
    const raw = (now - g.start) / g.ms, k = raw >= 1 - 1e-9 ? 1 : Math.max(0, raw);
    // Ease-in-out cubic: a soft start, a settled landing.
    const e = k < 0.5 ? 4 * k * k * k : 1 - Math.pow(-2 * k + 2, 3) / 2;
    if (k >= 1) {
      this.controls.target.copy(g.toT); this.camera.position.copy(g.toP); this.glide = null;
    } else {
      this.controls.target.lerpVectors(g.fromT, g.toT, e);
      const radius = Math.max(1e-4, g.from.radius) * Math.pow(Math.max(1e-4, g.to.radius) / Math.max(1e-4, g.from.radius), e);
      const phi = THREE.MathUtils.clamp(g.from.phi + (g.to.phi - g.from.phi) * e, 0.05, Math.PI - 0.05);
      const offset = new THREE.Vector3().setFromSpherical(new THREE.Spherical(radius, phi, g.from.theta + g.dTheta * e));
      this.camera.position.copy(this.controls.target).add(offset);
    }
    this.camera.lookAt(this.controls.target);
    this.dirty = true;
  }
  fitBounds(box, direction, padding = 1, glide = false) {
    if (box.isEmpty()) return;
    const dir = direction.clone().normalize(), center = box.getCenter(new THREE.Vector3());
    const right = new THREE.Vector3().crossVectors(new THREE.Vector3(0, 1, 0), dir).normalize();
    const up = new THREE.Vector3().crossVectors(dir, right).normalize();
    // Fit the box into the visible part the view will have once settled.
    const tan = Math.tan(THREE.MathUtils.degToRad(this.baseFov / 2));
    const aspect = this.container.clientWidth / this.visibleHeight(this.viewInsetTarget);
    const horizontal = tan * aspect * Math.max(0.4, (this.container.clientWidth - (this.insetLeft || 0)) / this.container.clientWidth);
    let distance = 0.6;
    for (const x of [box.min.x, box.max.x]) for (const y of [box.min.y, box.max.y]) for (const z of [box.min.z, box.max.z]) {
      const offset = new THREE.Vector3(x, y, z).sub(center), depth = offset.dot(dir);
      distance = Math.max(distance, depth + Math.abs(offset.dot(up)) / tan, depth + Math.abs(offset.dot(right)) / horizontal);
    }
    const position = center.clone().addScaledVector(dir, distance * padding);
    if (glide) this.glideTo(position, center); else this.setCameraView(position, center);
  }
  project(point, camera = this.camera) {
    const v = point.clone().project(camera), rect = this.renderer.domElement.getBoundingClientRect();
    return { x: (v.x + 1) * 0.5 * rect.width, y: (1 - v.y) * 0.5 * rect.height, behind: v.z > 1 || v.z < -1 };
  }
  dispose() {
    if (this.disposed) return; this.disposed = true; this.stop();
    this.resizeObserver.disconnect(); document.removeEventListener('visibilitychange', this.onVisibility);
    this.renderer.domElement.removeEventListener('webglcontextlost', this.onContextLost);
    this.renderer.domElement.removeEventListener('webglcontextrestored', this.onContextRestored);
    this.controls.removeEventListener('change', this.onControlsChange); this.controls.dispose();
    this.trainingHub?.releaseGpu();
    this.motion?.dispose();
    disposeTree(this.scene); this.environment?.dispose(); this.renderer.dispose();
    if (this.trainingHub) this.renderer.forceContextLoss();
    this.renderer.domElement.remove();
  }
}

// Match the accepted video shader's post-skinning cloth sink. Keep POSITION,
// skin weights and the baked rig intact; detail focus proxies call this same
// compile hook before adding their own fragment tint.
export function applyTrainingClothSink(model) {
  model.traverse(mesh => {
    const sink = mesh.geometry?.getAttribute('_sink');
    if (!mesh.isSkinnedMesh || !sink) return;
    mesh.geometry.setAttribute('trainingClothSink', sink);
    for (const material of [].concat(mesh.material)) {
      const compile = material.onBeforeCompile, key = material.customProgramCacheKey();
      material.onBeforeCompile = function (shader, renderer) {
        compile.call(this, shader, renderer);
        shader.vertexShader = 'attribute float trainingClothSink;\n' + shader.vertexShader.replace(
          '#include <skinning_vertex>',
          '#include <skinning_vertex>\ntransformed -= normalize(objectNormal) * trainingClothSink;');
      };
      material.customProgramCacheKey = () => key + '|training-cloth-sink-v1';
      material.needsUpdate = true;
    }
  });
}

function pushRing(list, value, max) { list.push(value); if (list.length > max) list.shift(); }

function litFloor() {
  const canvas = document.createElement('canvas'); canvas.width = canvas.height = 256; const context = canvas.getContext('2d');
  const gradient = context.createRadialGradient(128, 128, 0, 128, 128, 128);
  gradient.addColorStop(0, 'rgba(255,255,255,.055)'); gradient.addColorStop(0.45, 'rgba(255,255,255,.018)'); gradient.addColorStop(1, 'rgba(255,255,255,0)');
  context.fillStyle = gradient; context.fillRect(0, 0, 256, 256);
  const texture = new THREE.CanvasTexture(canvas); texture.colorSpace = THREE.SRGBColorSpace;
  const floor = new THREE.Mesh(new THREE.PlaneGeometry(4.2, 4.2), new THREE.MeshBasicMaterial({ map: texture, transparent: true, depthWrite: false }));
  floor.rotation.x = -Math.PI / 2; floor.position.y = -0.014; floor.renderOrder = -1; return floor;
}

function disposeTree(root) {
  const geometries = new Set(), materials = new Set(), textures = new Set(), skeletons = new Set();
  root.traverse(object => {
    if (object.geometry) geometries.add(object.geometry);
    if (object.skeleton) skeletons.add(object.skeleton);
    for (const material of object.material ? [].concat(object.material) : []) {
      materials.add(material); for (const value of Object.values(material)) if (value?.isTexture) textures.add(value);
    }
  });
  for (const value of [...geometries, ...materials, ...textures, ...skeletons]) value.dispose();
}
