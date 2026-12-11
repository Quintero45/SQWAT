import 'package:flutter/material.dart';

import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../domain/plan_builder.dart';
import 'plan_labels.dart';
import 'plan_widgets.dart';

/// Fase 7C · Las 3 opciones de equipo (onboarding, Perfil y «Tu plan»; Figma F23-01/F23-04).
/// Con [counts] el subtítulo añade «· N ejercicios» (los que puede hacer ese perfil).
class EquipmentOptions extends StatelessWidget {
  const EquipmentOptions({
    required this.selected,
    required this.onSelect,
    super.key,
    this.counts = const {},
  });

  final String selected;
  final ValueChanged<String> onSelect;
  final Map<String, int> counts;

  static const icons = {
    EquipmentProfiles.gym: SqIcons.pesaRusa,
    EquipmentProfiles.mancuernas: SqIcons.mancuerna,
    EquipmentProfiles.casa: SqIcons.inicio,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 10,
      children: [
        for (final p in EquipmentProfiles.all)
          SqOptionCard(
            key: Key('equip-$p'),
            title: equipmentLabel(l, p),
            subtitle: counts[p] == null
                ? equipmentSub(l, p)
                : l.planEquipCount(equipmentSub(l, p), counts[p]!),
            icon: icons[p],
            selected: p == selected,
            onTap: () => onSelect(p),
          ),
      ],
    );
  }
}

/// Hoja «¿Dónde entrenas?» (F23-04): elige y confirma con LISTO; devuelve el perfil o null.
Future<String?> showEquipmentSheet(
  BuildContext context,
  String current, {
  Map<String, int> counts = const {},
  bool note = true,
}) {
  final l = AppLocalizations.of(context);
  var picked = current;
  return showPlanSheet<String>(
    context,
    kicker: l.planSheetKicker(l.planSheetEquipKicker),
    title: l.equipTitle.replaceAll('|', ' '),
    footnote: note ? l.planSheetEquipNote : null,
    body: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => EquipmentOptions(
        selected: picked,
        counts: counts,
        onSelect: (p) => setState(() => picked = p),
      ),
    ),
    footer: Builder(
      builder: (ctx) => SqButton(
        key: const Key('equip-done'),
        label: l.planSheetDone,
        onPressed: () => Navigator.pop(ctx, picked),
      ),
    ),
  );
}
