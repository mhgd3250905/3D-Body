import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../data/flare_action_picker_scope.dart';
import '../data/flare_public_media.dart';
import '../data/flare_shared_library.dart';
import '../domain/training_plan.dart' show TrainingRoutine;
import '../l10n/plan_equipment_strings.dart';
import '../l10n/languages.dart';
import 'components.dart';
import 'drill_media.dart';
import 'flare_plan_detail_page.dart' show FlarePlanSegments, FlarePlanTag;
import 'motion.dart';
import 'page_kit.dart';
import 'theme.dart';

/// Returns newly chosen action IDs in tap order, or null when dismissed.
Future<List<String>?> showDrillPicker(
  BuildContext context, {
  required Catalog catalog,
  Set<String> exclude = const {},
  int room = TrainingRoutine.maxDrills,
  bool soundEnabled = true,
}) => Navigator.of(context).push<List<String>>(
  MaterialPageRoute(
    builder: (_) => _FlareActionPickerPage(
      catalog: catalog,
      exclude: exclude,
      room: room,
      soundEnabled: soundEnabled,
    ),
  ),
);

class _FlareActionPickerPage extends StatefulWidget {
  const _FlareActionPickerPage({
    required this.catalog,
    required this.exclude,
    required this.room,
    required this.soundEnabled,
  });

  final Catalog catalog;
  final Set<String> exclude;
  final int room;
  final bool soundEnabled;

  @override
  State<_FlareActionPickerPage> createState() => _FlareActionPickerPageState();
}

class _FlareActionPickerPageState extends State<_FlareActionPickerPage>
    with SingleTickerProviderStateMixin {
  late final _scope = FlareActionPickerScope.fromCatalog(widget.catalog);
  late final _listFade = AnimationController(
    vsync: this,
    value: 1,
    duration: const Duration(milliseconds: 150),
  );
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  final _scroll = ScrollController();
  final _tags = ScrollController();
  final _picked = <String>{};
  int _mode = 0;
  FlareActionPickerCategory? _category;
  String _query = '';

  @override
  void dispose() {
    _listFade.dispose();
    _search.dispose();
    _searchFocus.dispose();
    _scroll.dispose();
    _tags.dispose();
    super.dispose();
  }

  void _filterChanged(VoidCallback change, {bool resetTags = false}) {
    setState(change);
    if (_scroll.hasClients) _scroll.jumpTo(0);
    if (resetTags && _tags.hasClients) _tags.jumpTo(0);
    if (FlareMotion.reduced(context)) {
      _listFade.value = 1;
    } else {
      _listFade.forward(from: 0);
    }
  }

  bool _canAdd(String id) =>
      !widget.exclude.contains(id) &&
      !_picked.contains(id) &&
      _picked.length < widget.room;

  void _toggle(String id) {
    if (!mounted || (!_picked.contains(id) && !_canAdd(id))) return;
    FlareHaptics.selection();
    setState(() {
      if (!_picked.remove(id)) _picked.add(id);
    });
  }

  Future<void> _openDetails(String id) async {
    FocusScope.of(context).unfocus();
    final s = context.strings;
    final added = widget.exclude.contains(id) || _picked.contains(id);
    await FlareShared.openDetail(
      context,
      id,
      fromAuthoredPlan: true,
      soundEnabled: widget.soundEnabled,
      detailActionLabel: added ? s.pickerAdded : s.planAddTo,
      detailActionEnabled: _canAdd(id),
      onDetailAction: () => _toggle(id),
    );
  }

  _PickerAction? _action(String id, BuildContext context) {
    final catalog = widget.catalog;
    final shared = FlareShared.current?.catalog;
    final definition = shared?[id];
    final local = catalog.drillById(id);
    if (definition == null && local == null) return null;
    final s = context.strings;
    final locale = Localizations.localeOf(context);
    final name = local?.name ?? definition!.name.of(languageForLocale(locale));
    final muscleIds = definition?.muscleGroups ?? [local!.groupId];
    final muscles = <String>{
      for (final id in muscleIds)
        catalog.groupById(id)?.shortLabel ??
            catalog.translate(shared?.taxonomy.muscleGroups[id] ?? id),
    };
    if (muscles.isEmpty) {
      for (final category in _scope.muscles) {
        if (category.actionIds.contains(id)) muscles.add(category.label);
      }
    }
    final equipment =
        definition?.equipment
            .map(
              (id) =>
                  planEquipmentName(id, locale) ??
                  catalog.translate(shared?.taxonomy.equipment[id] ?? id),
            )
            .join('、') ??
        local?.equipment ??
        '';
    final gear = equipment.isEmpty ? s.planBodyweightScene : equipment;
    final subtitle = [
      if (muscles.isNotEmpty) s.pickerPrimaryMuscles(muscles.join('、')),
      gear,
    ].join(' · ');
    final searchText = [
      name,
      if (local != null) local.nameEn,
      if (definition != null) ...[
        definition.name.of('zh'),
        definition.name.of('en'),
      ],
      ...muscles,
      gear,
    ].join(' ').toLowerCase();
    return _PickerAction(id, name, subtitle, searchText);
  }

  @override
  Widget build(BuildContext context) {
    final s = context.strings;
    final p = FlareColors.palette;
    final categories = _mode == 0 ? _scope.angles : _scope.muscles;
    final ids =
        _category?.actionIds ??
        {for (final category in categories) ...category.actionIds};
    final words = _query.trim().toLowerCase().split(RegExp(r'\s+'));
    final media = FlarePublicMedia.of(context);
    final rows = [
      for (final id in ids)
        if (media == null || media.actionFor(id) != null)
          if (_action(id, context) case final action?
              when words.every(action.searchText.contains))
            action,
    ];

    return Scaffold(
      body: FlareNavPage(
        title: s.planAddDrills,
        onBack: () => Navigator.pop(context),
        bodyScrollsUnderBar: false,
        blurBackdrop: false,
        bottomBar: SafeArea(
          top: false,
          child: FlareBottomAction(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: PrimaryAction(
              key: const ValueKey('picker-done'),
              label: _picked.isEmpty
                  ? s.planAddDrills
                  : s.pickerAddCount(_picked.length),
              onPressed: _picked.isEmpty
                  ? null
                  : () => Navigator.pop(context, _picked.toList()),
            ),
          ),
        ),
        body: CustomScrollView(
          key: const ValueKey('picker-scroll'),
          controller: _scroll,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverToBoxAdapter(child: _searchBox(context)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: FlarePlanSegments(
                  key: const ValueKey('picker-mode'),
                  selected: _mode,
                  labels: [(0, s.hubAngle), (1, s.hubMuscle)],
                  height: 44,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  onChanged: (mode) => _filterChanged(() {
                    _mode = mode;
                    _category = null;
                  }, resetTags: true),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: SizedBox(
                  height: 32,
                  child: ListView(
                    controller: _tags,
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      FlarePlanTag(
                        key: const ValueKey('picker-all'),
                        label: s.all,
                        selected: _category == null,
                        onTap: () => _filterChanged(() => _category = null),
                        height: 32,
                        horizontalPadding: 14,
                      ),
                      for (final category in categories) ...[
                        const SizedBox(width: 8),
                        FlarePlanTag(
                          key: ValueKey(category.id),
                          label: category.label,
                          selected: _category == category,
                          onTap: () =>
                              _filterChanged(() => _category = category),
                          height: 32,
                          horizontalPadding: 14,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(
                  s.pickerResultsCount(rows.length),
                  style: TextStyle(fontSize: 13, color: p.secondary),
                ),
              ),
            ),
            SliverFadeTransition(
              opacity: _listFade,
              sliver: rows.isEmpty
                  ? SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 48, 16, 0),
                        child: Text(
                          s.pickerNoResults,
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 14, color: p.secondary),
                        ),
                      ),
                    )
                  : SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      sliver: SliverList.builder(
                        itemCount: rows.length,
                        itemBuilder: (context, index) {
                          final action = rows[index];
                          final id = action.id;
                          return _PickerRow(
                            key: ValueKey('picker-row-$id'),
                            action: action,
                            selected:
                                _picked.contains(id) ||
                                widget.exclude.contains(id),
                            separator: index != rows.length - 1,
                            onDetail: FlareShared.current?.catalog[id] == null
                                ? null
                                : () => _openDetails(id),
                            onToggle: _picked.contains(id) || _canAdd(id)
                                ? () => _toggle(id)
                                : null,
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _searchBox(BuildContext context) {
    final s = context.strings;
    final p = FlareColors.palette;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: ListenableBuilder(
        listenable: _searchFocus,
        builder: (context, child) => SizedBox(
          height: 48,
          child: DecoratedBox(
            key: const ValueKey('picker-search-control'),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: const BorderRadius.all(Radius.circular(14)),
              border: Border.all(
                color: _searchFocus.hasFocus ? p.accent : p.hairline,
                width: _searchFocus.hasFocus ? 1.5 : 1,
              ),
            ),
            child: child,
          ),
        ),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          excludeFromSemantics: true,
          onTap: _searchFocus.requestFocus,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
            child: Row(
              children: [
                Icon(Icons.search_rounded, size: 20, color: p.secondary),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    key: const ValueKey('picker-search'),
                    controller: _search,
                    focusNode: _searchFocus,
                    textAlignVertical: TextAlignVertical.center,
                    textInputAction: TextInputAction.search,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: p.text,
                    ),
                    decoration: InputDecoration(
                      isCollapsed: true,
                      contentPadding: EdgeInsets.zero,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      hintText: s.pickerSearchHint,
                      hintStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: p.secondary,
                      ),
                      filled: false,
                    ),
                    onChanged: (value) => setState(() => _query = value),
                    onSubmitted: (_) => _searchFocus.unfocus(),
                  ),
                ),
                if (_query.isNotEmpty)
                  SizedBox.square(
                    dimension: 44,
                    child: IconButton(
                      tooltip: s.clearSearch,
                      padding: EdgeInsets.zero,
                      iconSize: 18,
                      color: p.secondary,
                      icon: const Icon(Icons.cancel_rounded),
                      onPressed: () {
                        _search.clear();
                        setState(() => _query = '');
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PickerAction {
  const _PickerAction(this.id, this.name, this.subtitle, this.searchText);

  final String id;
  final String name;
  final String subtitle;
  final String searchText;
}

class _PickerRow extends StatelessWidget {
  const _PickerRow({
    super.key,
    required this.action,
    required this.selected,
    required this.separator,
    required this.onDetail,
    required this.onToggle,
  });

  final _PickerAction action;
  final bool selected;
  final bool separator;
  final VoidCallback? onDetail;
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    final s = context.strings;
    final p = FlareColors.palette;
    final id = action.id;
    return Column(
      children: [
        Stack(
          alignment: AlignmentDirectional.centerEnd,
          children: [
            FlarePressable(
              key: ValueKey('picker-detail-$id'),
              scale: .99,
              onTap: onDetail,
              plainWhenDisabled: true,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0, 12, 48, 12),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: ColoredBox(
                        color: p.isDark ? p.raised : p.surface,
                        child: SizedBox.square(
                          dimension: 64,
                          child: DrillMediaCard(
                            drillId: id,
                            active: false,
                            thumbnail: true,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            action.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16,
                              color: p.text,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            action.subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 13, color: p.secondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            FlarePressable(
              key: ValueKey('pick-$id'),
              semanticLabel: selected ? s.pickerAdded : s.planAddTo,
              selected: selected,
              onTap: onToggle,
              child: SizedBox.square(
                dimension: 44,
                child: Center(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected
                          ? p.accent.withValues(alpha: .12)
                          : onToggle == null
                          ? p.disabled
                          : p.accent,
                    ),
                    child: SizedBox.square(
                      dimension: 32,
                      child: Icon(
                        selected ? Icons.check_rounded : Icons.add_rounded,
                        size: 18,
                        color: selected
                            ? p.accentInk
                            : onToggle == null
                            ? p.onDisabled
                            : Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        if (separator)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 76),
            child: SizedBox(
              height: 1,
              width: double.infinity,
              child: ColoredBox(color: p.hairline),
            ),
          ),
      ],
    );
  }
}
