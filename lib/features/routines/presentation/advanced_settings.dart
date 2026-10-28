import 'package:flutter/material.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../workout/domain/progression.dart';
import '../application/routine_builder_controller.dart';
import '../domain/routine_draft.dart';

/// F03-12: ajustes avanzados de un ejercicio dentro del constructor. Todo son
/// pastillas de 1 toque con valores sensatos; nada obliga a teclear.
class AdvancedSettings extends StatelessWidget {
  const AdvancedSettings({
    required this.index,
    required this.item,
    required this.ctrl,
    required this.isLast,
    super.key,
  });

  final int index;
  final DraftItem item;
  final RoutineBuilderController ctrl;
  final bool isLast;

  static const ranges = [(5, 5), (6, 8), (8, 12), (12, 15)];
  static const rests = [60, 75, 90, 120];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final base = item.weightKg ?? item.lastKg ?? 20;
    Widget label(String t) => Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 8),
      child: Text(t, style: context.sqType.caps.copyWith(color: c.textSecondary)),
    );
    Widget pill(String key, String t, bool on, VoidCallback tap) => Expanded(
      child: SqPressable(
        key: Key(key),
        onTap: () {
          SqFeedback.tap();
          tap();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: on ? c.accent : c.bgSurface,
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: on ? c.accent : c.borderSubtle),
          ),
          child: Text(
            t,
            style: context.sqType.bodyL.copyWith(
              fontWeight: FontWeight.w600,
              color: on ? c.textOnAccent : c.textPrimary,
            ),
          ),
        ),
      ),
    );
    return Container(
      margin: const EdgeInsets.only(bottom: SqSpace.s),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(SqRadius.md),
        border: Border.all(color: c.accent, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.advancedSettings,
                  style: context.sqType.caps.copyWith(color: c.accent),
                ),
              ),
              Text(l.optional, style: context.sqType.bodyM.copyWith(color: c.textMuted)),
            ],
          ),
          label(l.weightLabel),
          Row(
            spacing: 8,
            children: [
              pill('w-minus', '−2,5', false, () => ctrl.setWeight(index, base - 2.5)),
              pill(
                'w-base',
                fmtKg(base),
                item.weightKg != null,
                () => ctrl.setWeight(index, item.weightKg == null ? base : null),
              ),
              pill('w-plus', '+2,5', false, () => ctrl.setWeight(index, base + 2.5)),
              pill('w-plus5', '+5', false, () => ctrl.setWeight(index, base + 5)),
            ],
          ),
          label(l.repRange),
          Row(
            spacing: 8,
            children: [
              for (final (a, b) in ranges)
                pill(
                  'range-$a',
                  a == b ? '$a' : '$a–$b',
                  item.repMin == a && item.repMax == b,
                  () => ctrl.setRange(index, a, b),
                ),
            ],
          ),
          label(l.advRest),
          Row(
            spacing: 8,
            children: [
              for (final s in rests)
                pill(
                  'rest-$s',
                  s < 120 ? l.restPill(s) : l.restPillMin(s ~/ 60),
                  item.restSec == s,
                  () => ctrl.setRest(index, s),
                ),
            ],
          ),
          if (!isLast) ...[
            label(l.supersetLabel),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: c.bgSurface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.borderSubtle),
              ),
              child: Row(
                children: [
                  for (final (on, t) in [(false, l.supersetNo), (true, l.supersetNext)])
                    Expanded(
                      child: SqPressable(
                        key: Key('superset-$on'),
                        onTap: () => ctrl.setSuperset(index, next: on),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          height: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: item.supersetNext == on ? c.accent : Colors.transparent,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Text(
                            t,
                            style: context.sqType.bodyL.copyWith(
                              fontWeight: FontWeight.w600,
                              color: item.supersetNext == on ? c.textOnAccent : c.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          TextFormField(
            key: Key('note-$index'),
            initialValue: item.notes,
            style: context.sqType.bodyM,
            decoration: InputDecoration(
              hintText: l.noteHint,
              isDense: true,
              filled: true,
              fillColor: c.bgSurface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: c.borderSubtle),
              ),
            ),
            onChanged: (v) => ctrl.setNotes(index, v),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => ctrl.remove(index),
              child: Text(l.removeExercise, style: TextStyle(color: c.danger)),
            ),
          ),
        ],
      ),
    );
  }
}
