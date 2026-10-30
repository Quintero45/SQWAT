import 'package:flutter/material.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../domain/injury_rules.dart';
import 'body_map.dart';

/// Textos de zonas y molestias (la BD guarda claves estables).
extension InjuryLabels on AppLocalizations {
  String zoneBase(String base) => switch (base) {
    'cuello' => zone_cuello,
    'hombro' => zone_hombro,
    'codo' => zone_codo,
    'muneca' => zone_muneca,
    'cadera' => zone_cadera,
    'rodilla' => zone_rodilla,
    'tobillo' => zone_tobillo,
    _ => zone_lumbar,
  };

  /// "Rodilla der." (corto) o "Rodilla derecha" (largo).
  String zoneName(String zone, {bool long = false}) {
    final b = zoneBase(baseZone(zone));
    if (zone.endsWith('_d')) return long ? sideRightLong(b) : sideRight(b);
    if (zone.endsWith('_i')) return long ? sideLeftLong(b) : sideLeft(b);
    return b;
  }

  /// Para frases: "tu rodilla", "Carga tu hombro".
  String zoneLower(String zone) => zoneBase(baseZone(zone)).toLowerCase();

  String severity(String s) => switch (s) {
    'moderada' => sevModerada,
    'fuerte' => sevFuerte,
    _ => sevLeve,
  };

  /// "Leve · crónica".
  String markSummary(InjuryMark m) =>
      '${severity(m.severity)} · ${m.chronic ? injChronicShort : injAcuteShort}';
}

Color severityColor(BuildContext context, String s) => switch (s) {
  'moderada' => SqPalette.amber500,
  'fuerte' => SqPalette.red500,
  _ => context.sq.accent,
};

/// Aviso ámbar "Orientativo. No reemplaza a un médico o fisio." (F18-03).
class InjuryDisclaimer extends StatelessWidget {
  const InjuryDisclaimer({super.key});

  @override
  Widget build(BuildContext context) => Container(
    key: const Key('inj-disclaimer'),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(color: SqPalette.amber950, borderRadius: BorderRadius.circular(10)),
    child: Text(
      AppLocalizations.of(context).injWarn,
      style: context.sqType.bodyM.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: SqPalette.amber500,
      ),
    ),
  );
}

/// Editor F18-03: FRONTAL/POSTERIOR, mapa grande + mapa pequeño, globo de la
/// zona marcada, chips rápidos y aviso. Al tocar una zona abre F18-04.
class InjuryEditor extends StatefulWidget {
  const InjuryEditor({required this.marks, required this.onChanged, super.key});

  final List<InjuryMark> marks;
  final ValueChanged<List<InjuryMark>> onChanged;

  @override
  State<InjuryEditor> createState() => _InjuryEditorState();
}

class _InjuryEditorState extends State<InjuryEditor> {
  bool _back = false;
  bool _allChips = false;
  String? _focus;

  static const _quick = ['rodilla', 'hombro', 'lumbar'];
  static const _more = ['cuello', 'codo', 'muneca', 'cadera', 'tobillo'];

  Future<void> _edit(String zone) async {
    final current = widget.marks.where((m) => m.zone == zone).firstOrNull;
    final res = await showZoneSheet(
      context,
      current ?? InjuryMark(zone: zone),
      isNew: current == null,
    );
    if (res == null || !mounted) return;
    final list = [
      for (final m in widget.marks)
        if (m.zone != zone) m,
    ];
    if (!res.remove) list.add(res.mark);
    setState(() => _focus = res.remove ? null : zone);
    widget.onChanged(list);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final sel = {for (final m in widget.marks) m.zone};
    final focus = widget.marks
        .where((m) => m.zone == (_focus ?? widget.marks.lastOrNull?.zone))
        .firstOrNull;
    String label(String z) => l.zoneName(z, long: true);
    final bases = {for (final m in widget.marks) baseZone(m.zone)};
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SqSegmented<bool>(
          options: const [false, true],
          selected: _back,
          labelOf: (b) => (b ? l.injBack : l.injFront).toUpperCase(),
          onChanged: (b) => setState(() => _back = b),
        ),
        SizedBox(
          height: 330,
          child: Stack(
            children: [
              Positioned(
                left: 40,
                top: 16,
                child: BodyMap(
                  key: const Key('body-big'),
                  selected: sel,
                  back: _back,
                  onTap: _edit,
                  zoneLabel: label,
                ),
              ),
              Positioned(
                right: 0,
                top: 16,
                child: Column(
                  children: [
                    const SizedBox(height: 72),
                    BodyMap(
                      key: const Key('body-small'),
                      selected: sel,
                      back: !_back,
                      scale: .7,
                      onTap: _edit,
                      zoneLabel: label,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      (_back ? l.injFront : l.injBack).toUpperCase(),
                      style: context.sqType.caps.copyWith(fontSize: 9, color: c.textMuted),
                    ),
                  ],
                ),
              ),
              if (focus != null)
                Positioned(
                  right: 14,
                  top: 20,
                  child: GestureDetector(
                    onTap: () => _edit(focus.zone),
                    child: Container(
                      key: const Key('inj-bubble'),
                      width: 130,
                      padding: const EdgeInsets.fromLTRB(14, 9, 10, 9),
                      decoration: BoxDecoration(
                        color: c.bgElevated,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: c.accent),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l.zoneName(focus.zone).toUpperCase(),
                            style: context.sqType.caps.copyWith(fontSize: 12, color: c.accent),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l.markSummary(focus),
                            style: context.sqType.bodyM.copyWith(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: c.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            SqChip(
              key: const Key('inj-none'),
              label: l.injNone,
              selected: widget.marks.isEmpty,
              onTap: () {
                setState(() => _focus = null);
                widget.onChanged(const []);
              },
            ),
            for (final b in [..._quick, if (_allChips) ..._more])
              SqChip(
                key: Key('inj-chip-$b'),
                label: l.zoneBase(b),
                selected: bases.contains(b),
                onTap: () => _edit(b == 'lumbar' || b == 'cuello' ? b : '${b}_d'),
              ),
            if (!_allChips)
              SqChip(
                key: const Key('inj-more'),
                label: l.injMore(_more.length),
                selected: false,
                onTap: () => setState(() => _allChips = true),
              ),
          ],
        ),
        const SizedBox(height: 12),
        const InjuryDisclaimer(),
      ],
    );
  }
}

/// Resultado de la hoja F18-04.
typedef ZoneSheetResult = ({InjuryMark mark, bool remove});

/// Hoja F18-04 "ZONA SELECCIONADA": molestia LEVE/MODERADA/FUERTE, ¿desde cuándo?,
/// GUARDAR y "Quitar zona".
Future<ZoneSheetResult?> showZoneSheet(
  BuildContext context,
  InjuryMark mark, {
  bool isNew = false,
}) => showModalBottomSheet<ZoneSheetResult>(
  context: context,
  backgroundColor: Colors.transparent,
  isScrollControlled: true,
  useRootNavigator: true,
  builder: (_) => SqSheet(
    child: _ZoneSheet(mark: mark, isNew: isNew),
  ),
);

class _ZoneSheet extends StatefulWidget {
  const _ZoneSheet({required this.mark, required this.isNew});

  final InjuryMark mark;
  final bool isNew;

  @override
  State<_ZoneSheet> createState() => _ZoneSheetState();
}

class _ZoneSheetState extends State<_ZoneSheet> {
  late InjuryMark _m = widget.mark;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final caps = context.sqType.caps.copyWith(
      fontSize: 10,
      letterSpacing: 1.5,
      color: c.textSecondary,
    );
    return Column(
      key: const Key('zone-sheet'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.injSheetKicker.toUpperCase(),
          style: context.sqType.kicker.copyWith(color: c.accent),
        ),
        const SizedBox(height: 8),
        Text(
          l.zoneName(_m.zone, long: true).toUpperCase(),
          style: context.sqType.displayM.copyWith(fontSize: 36),
        ),
        const SizedBox(height: 18),
        Text(l.injHowMuch.toUpperCase(), style: caps),
        const SizedBox(height: 10),
        Row(
          spacing: 6,
          children: [
            for (final (s, sub) in [
              ('leve', l.sevLeveSub),
              ('moderada', l.sevModeradaSub),
              ('fuerte', l.sevFuerteSub),
            ])
              Expanded(
                child: _SevCard(
                  key: Key('sev-$s'),
                  title: l.severity(s),
                  subtitle: sub,
                  dot: severityColor(context, s),
                  selected: _m.severity == s,
                  onTap: () => setState(() => _m = _m.copyWith(severity: s)),
                ),
              ),
          ],
        ),
        const SizedBox(height: 22),
        Text(l.injSince.toUpperCase(), style: caps),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            SqChip(
              key: const Key('since-acute'),
              label: l.injAcute,
              selected: !_m.chronic,
              onTap: () => setState(() => _m = _m.copyWith(chronic: false)),
            ),
            SqChip(
              key: const Key('since-chronic'),
              label: l.injChronic,
              selected: _m.chronic,
              onTap: () => setState(() => _m = _m.copyWith(chronic: true)),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          l.injSheetNote(l.zoneLower(_m.zone)),
          style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
        ),
        const SizedBox(height: 22),
        SqButton(
          key: const Key('zone-save'),
          label: l.save,
          onPressed: () => Navigator.pop(context, (mark: _m, remove: false)),
        ),
        if (!widget.isNew)
          Center(
            child: TextButton(
              key: const Key('zone-remove'),
              onPressed: () => Navigator.pop(context, (mark: _m, remove: true)),
              child: Text(
                l.injRemove,
                style: context.sqType.bodyM.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: c.textSecondary,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _SevCard extends StatelessWidget {
  const _SevCard({
    required this.title,
    required this.subtitle,
    required this.dot,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String title;
  final String subtitle;
  final Color dot;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final fg = selected ? c.textOnAccent : c.textPrimary;
    return Semantics(
      button: true,
      selected: selected,
      child: SqPressable(
        onTap: onTap,
        child: AnimatedContainer(
          duration: SqMotion.tab,
          height: 76,
          padding: const EdgeInsets.fromLTRB(14, 14, 8, 10),
          decoration: BoxDecoration(
            color: selected ? c.accent : c.bgRaised,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: selected ? c.accent : c.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? c.textOnAccent : dot,
                ),
              ),
              const Spacer(),
              Text(
                title.toUpperCase(),
                style: context.sqType.displayM.copyWith(fontSize: 19, height: 1, color: fg),
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.sqType.bodyM.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: selected ? c.textOnAccent : c.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Insignia ámbar "⚠ CARGA TU RODILLA" (F18-05).
class LoadBadge extends StatelessWidget {
  const LoadBadge({required this.zone, super.key});

  final String zone;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      key: const Key('load-badge'),
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: SqPalette.amber900,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: SqPalette.amber500),
      ),
      child: Text(
        l.injLoadBadge(l.zoneLower(zone)).toUpperCase(),
        style: context.sqType.caps.copyWith(fontSize: 11, color: SqPalette.amber500),
      ),
    );
  }
}

/// Tarjeta de aviso + alternativas sugeridas en la ficha del ejercicio (F18-05).
class ExerciseInjurySection extends StatelessWidget {
  const ExerciseInjurySection({
    required this.mark,
    required this.alternatives,
    required this.nameOf,
    required this.onOpenAlternative,
    required this.onSeeZone,
    super.key,
  });

  final InjuryMark mark;
  final List<Alternative> alternatives;
  final String Function(String id) nameOf;
  final ValueChanged<String> onOpenAlternative;
  final VoidCallback onSeeZone;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final zl = l.zoneLower(mark.zone);
    return Column(
      key: const Key('injury-section'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          decoration: BoxDecoration(
            color: SqPalette.amberCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: SqPalette.amber500),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.injCardTitle(
                  l.zoneName(mark.zone, long: true).toLowerCase(),
                  l.severity(mark.severity).toLowerCase(),
                  mark.chronic ? l.injChronicShort : l.injAcuteShort,
                ),
                style: context.sqType.bodyM.copyWith(fontSize: 12, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                l.injCardBody,
                style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textSecondary),
              ),
              const SizedBox(height: 4),
              InkWell(
                key: const Key('see-zone'),
                onTap: onSeeZone,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(
                    l.injSeeZone.toUpperCase(),
                    style: context.sqType.caps.copyWith(fontSize: 11, color: SqPalette.amber500),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (alternatives.isNotEmpty) ...[
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: Text(
                  l.altTitle.toUpperCase(),
                  style: context.sqType.kicker.copyWith(color: c.textPrimary),
                ),
              ),
              Text(
                l.altHint(zl),
                style: context.sqType.bodyM.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: c.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final a in alternatives)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _AltRow(
                key: Key('alt-${a.exerciseId}'),
                name: nameOf(a.exerciseId),
                subtitle: a.ideal
                    ? l.altNoLoad(l.muscle(a.sharedMuscle), zl)
                    : l.altSomeLoad(l.muscle(a.sharedMuscle)),
                ideal: a.ideal,
                onTap: () => onOpenAlternative(a.exerciseId),
              ),
            ),
        ],
      ],
    );
  }
}

class _AltRow extends StatelessWidget {
  const _AltRow({
    required this.name,
    required this.subtitle,
    required this.ideal,
    required this.onTap,
    super.key,
  });

  final String name;
  final String subtitle;
  final bool ideal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final col = ideal ? c.accent : SqPalette.amber500;
    return SqPressable(
      onTap: onTap,
      child: Container(
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: c.bgSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: c.borderSubtle),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: c.bgRaised, borderRadius: BorderRadius.circular(10)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.sqType.displayM.copyWith(fontSize: 17, height: 1.1),
                  ),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.sqType.bodyM.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: c.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              height: 22,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(11),
                border: Border.all(color: col),
              ),
              child: Text(
                (ideal ? l.altIdeal : l.altCare).toUpperCase(),
                style: context.sqType.caps.copyWith(fontSize: 9, color: col),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
