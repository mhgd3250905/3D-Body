import 'package:flutter/widgets.dart';
import 'package:ugk_coach/ugk_coach.dart' as coach;
import 'package:ugk_trainer_runtime/ugk_trainer_runtime.dart' as sdk;

import '../l10n/app_localizations.dart';
import '../l10n/languages.dart';
import '../l10n/plan_equipment_strings.dart';
import 'catalog.dart';
import 'flare_action_picker_scope.dart';
import 'flare_public_media.dart';
import 'flare_shared_library.dart';

/// Make selectable SDK actions resolvable by existing routine and history code.
Catalog withFlarePickerRoutineDrills(
  Catalog catalog,
  FlareShared shared, {
  Locale locale = const Locale('zh'),
}) {
  final localIds = {
    catalog.straightLegFlare.id,
    ...catalog.drills.map((d) => d.id),
  };
  final actionIds = FlareActionPickerScope.fromCatalog(catalog).actionIds;
  final language = languageForLocale(locale);
  final strings = lookupAppLocalizations(localeForLanguage(language));
  final overlay = <Drill>[];

  for (final id in actionIds) {
    if (localIds.contains(id)) continue;
    final definition = shared.catalog[id];
    final action = shared.pack.tryGet(id);
    final resolved = definition == null || action == null
        ? null
        : _routineDrill(catalog, definition, action, locale, language, strings);
    // An action disappearing from the live catalogue must not make an
    // already-saved routine or training record unresolvable mid-session.
    if ((resolved ?? catalog.drillById(id)) case final definition?) {
      overlay.add(definition);
    }
  }
  return catalog.withRoutineDrills(overlay);
}

Drill? _routineDrill(
  Catalog catalog,
  coach.Drill definition,
  coach.PoseHubPackAction action,
  Locale locale,
  String language,
  AppLocalizations strings,
) {
  final source = definition.defaultDose;
  final mode = source.mode == coach.DoseMode.time
      ? DoseMode.time
      : DoseMode.reps;
  final amount = mode == DoseMode.time ? source.seconds : source.reps;
  if (amount == null ||
      amount < 1 ||
      source.sets < 1 ||
      source.restSeconds < 0) {
    return null;
  }

  final groupId =
      definition.muscleGroups
          .where((id) => catalog.groupById(id) != null)
          .firstOrNull ??
      definition.muscleGroups.firstOrNull ??
      definition.muscles.firstOrNull ??
      '';
  final equipment = definition.equipment;
  final tier =
      definition.scenes.length == 1 && definition.scenes.single == 'gym'
      ? 'C'
      : equipment.every((id) => id == 'mat' || id == 'wall')
      ? 'A'
      : 'B';
  final quantity = mode == DoseMode.time
      ? strings.secondsLabel(amount)
      : strings.countLabel(amount);
  final doseLabel = strings.libraryDose(source.sets, quantity);
  final prescription = definition.unilateral
      ? strings.planDosePerSide(doseLabel)
      : doseLabel;

  final publishedEnglish = action.raw['nameEn'];
  final nameEn =
      definition.name.values['en'] ??
      (publishedEnglish is String ? publishedEnglish : definition.name.of());
  final name = language == 'en' ? nameEn : definition.name.of(language);
  final cues =
      definition.cues[language] ??
      (language == 'en' ? _strings(action.raw['cuesEn']) : null) ??
      definition.cues['zh'] ??
      const <String>[];
  final mistakes = _strings(
    action.raw[language == 'en' ? 'commonErrorsEn' : 'commonErrors'],
  );
  final safety =
      (language == 'en' ? _strings(action.raw['cautionsEn']) : null) ??
      definition.cautions;
  return Drill(
    id: definition.id,
    groupId: groupId,
    tier: tier,
    tierLabel: catalog.tiers[tier] ?? tier,
    name: name.isEmpty ? action.nameZh : name,
    nameEn: nameEn,
    equipment: equipment.isEmpty
        ? strings.planBodyweightScene
        : equipment
              .map(
                (id) =>
                    planEquipmentName(id, locale) ??
                    sdk.poseHubEquipmentLabels[id] ??
                    id,
              )
              .join(' · '),
    prescription: prescription,
    cues: cues,
    mistake: mistakes?.join('\n') ?? '',
    why: definition.purpose,
    difficulty: definition.level,
    imageAsset: FlarePublicMedia.coverAssetFor(definition.id),
    thumbnailAsset: FlarePublicMedia.thumbnailAssetFor(definition.id),
    dose: Dose(
      sets: source.sets,
      perSide: definition.unilateral,
      mode: mode,
      min: amount,
      max: amount,
      restSec: source.restSeconds,
      raw: prescription,
    ),
    safety: safety.isEmpty ? null : safety.join('\n'),
  );
}

List<String>? _strings(Object? value) =>
    value is List ? value.whereType<String>().toList() : null;
