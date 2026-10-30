import 'package:flutter/material.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../injuries/presentation/profile_widgets.dart';

/// Términos con hoja de ayuda ⓘ (F19-06).
enum HelpTopic { kilos, oneRm, streak, recovery }

typedef _HelpText = ({
  String title,
  String body,
  String from,
  String to,
  String formula,
  String why,
});

_HelpText _text(AppLocalizations l, HelpTopic t) => switch (t) {
  HelpTopic.kilos => (
    title: l.helpKgTitle,
    body: l.helpKgBody,
    from: l.helpKgFrom,
    to: l.helpKgTo,
    formula: l.helpKgFormula,
    why: l.helpKgWhy,
  ),
  HelpTopic.oneRm => (
    title: l.helpRmTitle,
    body: l.helpRmBody,
    from: l.helpRmFrom,
    to: l.helpRmTo,
    formula: l.helpRmFormula,
    why: l.helpRmWhy,
  ),
  HelpTopic.streak => (
    title: l.helpStreakTitle,
    body: l.helpStreakBody,
    from: l.helpStreakFrom,
    to: l.helpStreakTo,
    formula: l.helpStreakFormula,
    why: l.helpStreakWhy,
  ),
  HelpTopic.recovery => (
    title: l.helpRecTitle,
    body: l.helpRecBody,
    from: l.helpRecFrom,
    to: l.helpRecTo,
    formula: l.helpRecFormula,
    why: l.helpRecWhy,
  ),
};

/// Abre la hoja de ayuda F19-06: AYUDA ⓘ, pregunta, explicación, EJEMPLO y ENTENDIDO.
Future<void> showHelpSheet(BuildContext context, HelpTopic topic) => showModalBottomSheet<void>(
  context: context,
  backgroundColor: Colors.transparent,
  isScrollControlled: true,
  useRootNavigator: true,
  builder: (_) => SqSheet(child: HelpSheetBody(topic: topic)),
);

/// ⓘ listo para poner junto a un término.
class HelpButton extends StatelessWidget {
  const HelpButton(this.topic, {super.key, this.color});

  final HelpTopic topic;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return InfoDot(
      key: Key('help-${topic.name}'),
      color: color,
      semantic: l.helpSemantic(_text(l, topic).title),
      onTap: () => showHelpSheet(context, topic),
    );
  }
}

class HelpSheetBody extends StatelessWidget {
  const HelpSheetBody({required this.topic, super.key});

  final HelpTopic topic;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final t = _text(l, topic);
    return Column(
      key: const Key('help-sheet'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 16,
              height: 16,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: c.accent, width: 1.5),
              ),
              child: Text(
                'i',
                style: context.sqType.bodyM.copyWith(
                  fontSize: 10,
                  height: 1,
                  fontWeight: FontWeight.w800,
                  color: c.accent,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              l.helpKicker.toUpperCase(),
              style: context.sqType.kicker.copyWith(color: c.accent),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(t.title.toUpperCase(), style: context.sqType.displayM.copyWith(fontSize: 38)),
        const SizedBox(height: 12),
        Text(t.body, style: context.sqType.bodyM.copyWith(fontSize: 15, height: 22 / 15)),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
          decoration: BoxDecoration(
            color: c.bgSurface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: c.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.helpExample.toUpperCase(),
                style: context.sqType.kicker.copyWith(color: c.textSecondary),
              ),
              const SizedBox(height: 8),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(t.from, style: context.sqType.displayM.copyWith(fontSize: 30)),
                    const SizedBox(width: 14),
                    Text(
                      '→',
                      style: context.sqType.displayM.copyWith(fontSize: 26, color: c.textMuted),
                    ),
                    const SizedBox(width: 14),
                    Text(
                      t.to,
                      style: context.sqType.displayM.copyWith(fontSize: 34, color: c.accent),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                t.formula,
                style: context.sqType.bodyM.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: c.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(t.why, style: context.sqType.bodyM.copyWith(fontSize: 13, color: c.textSecondary)),
        const SizedBox(height: 24),
        SqButton(
          key: const Key('help-ok'),
          label: l.helpOk,
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}
