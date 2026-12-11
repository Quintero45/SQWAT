import 'package:flutter/material.dart';

import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../domain/plan_builder.dart';
import 'plan_labels.dart';

/// Fase 7C · Las 3 opciones de equipo (onboarding, Perfil y «Tu plan»).
class EquipmentOptions extends StatelessWidget {
  const EquipmentOptions({required this.selected, required this.onSelect, super.key});

  final String selected;
  final ValueChanged<String> onSelect;

  static const icons = {
    EquipmentProfiles.gym: SqIcons.mancuerna,
    EquipmentProfiles.mancuernas: SqIcons.pesaRusa,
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
            subtitle: equipmentSub(l, p),
            icon: icons[p],
            selected: p == selected,
            onTap: () => onSelect(p),
          ),
      ],
    );
  }
}

/// Hoja para elegir equipo; devuelve el perfil elegido o null.
Future<String?> showEquipmentSheet(BuildContext context, String current) => showSqSheet<String>(
  context,
  title: AppLocalizations.of(context).equipSheetTitle,
  child: Builder(
    builder: (ctx) => EquipmentOptions(selected: current, onSelect: (p) => Navigator.pop(ctx, p)),
  ),
);
