import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../application/onboarding_controller.dart';

/// Placeholder de F01. El onboarding real (objetivo, nivel, días) es la tarea 1.9.
class OnboardingPage extends ConsumerWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    // Al completar, la guarda del router nos lleva sola a Hoy.
    void finish() => ref.read(onboardingControllerProvider.notifier).complete();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(SqSpace.screen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: SqButton(
                  label: l.skip,
                  variant: SqButtonVariant.ghost,
                  size: SqButtonSize.s,
                  expand: false,
                  onPressed: finish,
                ),
              ),
              const Spacer(),
              SvgPicture.asset('assets/brand/sqwat_symbol.svg', height: 96),
              const SizedBox(height: SqSpace.xxl),
              Text(l.onboardingTitle, style: context.sqType.displayL),
              const SizedBox(height: SqSpace.m),
              Text(l.welcomeTagline, style: context.sqType.bodyL.copyWith(color: c.textSecondary)),
              const Spacer(),
              SqButton(label: l.onboardingFinish, onPressed: finish),
            ],
          ),
        ),
      ),
    );
  }
}
