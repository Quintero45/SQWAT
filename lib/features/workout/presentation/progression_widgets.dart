import 'package:flutter/material.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../application/workout_controller.dart';
import '../domain/progression.dart';

/// F17-11 · Tarjeta Volt "SUBE A 82,5 KG" con Aceptar / Ignorar.
class ProgressOfferCard extends StatelessWidget {
  const ProgressOfferCard({
    required this.offer,
    required this.onAccept,
    required this.onIgnore,
    super.key,
  });

  final ProgressOffer offer;
  final VoidCallback onAccept;
  final VoidCallback onIgnore;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final down = offer.reason == SuggestReason.deload;
    final ink = c.textOnAccent;
    Widget btn(String key, String label, {required bool filled, required VoidCallback onTap}) =>
        SqPressable(
          key: Key(key),
          onTap: onTap,
          child: Container(
            height: 34,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: filled ? c.bgBase : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: filled ? c.bgBase : ink, width: 2),
            ),
            child: Text(
              label,
              style: context.sqType.button.copyWith(
                fontSize: 13,
                color: filled ? c.textPrimary : ink,
              ),
            ),
          ),
        );
    return SqEnter(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Container(
          key: const Key('progression-card'),
          color: c.accent,
          padding: const EdgeInsets.fromLTRB(16, 16, 10, 18),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SqIcon(SqIcons.progreso, size: 18, color: ink),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(l.progTag, style: context.sqType.kicker.copyWith(color: ink)),
                      ),
                      btn('prog-accept', l.progAccept, filled: true, onTap: onAccept),
                      const SizedBox(width: 6),
                      btn('prog-ignore', l.progIgnore, filled: false, onTap: onIgnore),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    (down ? l.progDown(fmtKg(offer.toKg)) : l.progUp(fmtKg(offer.toKg))),
                    style: context.sqType.displayL.copyWith(fontSize: 30, height: 1, color: ink),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    down
                        ? l.progFailed
                        : l.progDid(offer.lastSets, offer.lastReps, fmtKg(offer.fromKg)),
                    style: context.sqType.bodyM.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: ink,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
