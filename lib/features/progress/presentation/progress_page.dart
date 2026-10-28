import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/utils/clock.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../onboarding/data/profile_repository.dart';
import '../../stats/data/stats_repository.dart';
import '../../workout/domain/progression.dart';

final _rangeProvider = NotifierProvider<_Range, StatsRange>(_Range.new);

class _Range extends Notifier<StatsRange> {
  @override
  StatsRange build() => StatsRange.month;
  void set(StatsRange r) => state = r;
}

typedef _Chart = ({String name, List<({DateTime at, double kg})> series});

final _chartProvider = FutureProvider.autoDispose<_Chart?>((ref) async {
  ref.watch(statsProvider); // se recalcula al guardar series
  final range = ref.watch(_rangeProvider);
  final repo = ref.watch(statsRepositoryProvider);
  final top = await repo.topExercise();
  if (top == null) return null;
  final series = await repo.bestSetSeries(top.id, rangeStart(range, repo.now()));
  return (name: top.name, series: series);
});

DateTime rangeStart(StatsRange r, DateTime now) => switch (r) {
  StatsRange.week => now.subtract(const Duration(days: 7)),
  StatsRange.month => now.subtract(const Duration(days: 84)),
  StatsRange.year => now.subtract(const Duration(days: 365)),
};

/// Progreso (Figma "08 Progreso" F06).
class ProgressPage extends ConsumerWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final range = ref.watch(_rangeProvider);
    final stats = ref.watch(statsProvider).value;
    final chart = ref.watch(_chartProvider).value;
    final perWeek = ref.watch(profileProvider).value?.daysPerWeek ?? 4;
    final now = ref.watch(clockProvider)();
    final from = rangeStart(range, now);
    final span = now.difference(from);
    final sessions = stats?.sessionsIn(from, now) ?? 0;
    final prev = stats?.sessionsIn(from.subtract(span), from) ?? 0;
    final planned = (perWeek * span.inDays / 7).round().clamp(1, 9999);
    final consistency = (sessions / planned * 100).clamp(0, 100).round();
    final kicker = switch (range) {
      StatsRange.week => l.last7Days,
      StatsRange.month => l.last12Weeks,
      StatsRange.year => l.last12Months,
    };

    final header = SqPageHeader(kicker: kicker, title: l.progressTitle);
    if (ref.watch(statsProvider).hasError) {
      return Scaffold(
        backgroundColor: c.bgBase,
        body: SafeArea(
          child: Center(
            child: SqErrorView(
              onRetry: () => ref.invalidate(statsProvider),
              onHome: () => context.go(Routes.today),
            ),
          ),
        ),
      );
    }
    final pts = chart?.series ?? const [];
    final best = pts.isEmpty ? 0.0 : pts.map((p) => p.kg).reduce((a, b) => a > b ? a : b);
    final delta = pts.length < 2 ? null : pts.last.kg - pts.first.kg;
    final today = now.weekday - 1;
    return Scaffold(
      backgroundColor: c.bgBase,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 24, SqSpace.screen, 24),
          children: [
            for (final (i, w) in <Widget>[
              header,
              const SizedBox(height: 14),
              SqSegmented<StatsRange>(
                options: StatsRange.values,
                selected: range,
                labelOf: (r) => switch (r) {
                  StatsRange.week => l.week,
                  StatsRange.month => l.month,
                  StatsRange.year => l.year,
                },
                onChanged: ref.read(_rangeProvider.notifier).set,
              ),
              const SizedBox(height: 16),
              SqCard(
                radius: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.bestSetOf((chart?.name ?? '—').toUpperCase()),
                      style: context.sqType.caps.copyWith(color: c.textSecondary),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SqCountUp(
                          value: best,
                          text: fmtKg(best),
                          style: context.sqType.displayXl.copyWith(fontSize: 52, height: 1),
                        ),
                        const SizedBox(width: 4),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            'kg',
                            style: context.sqType.label.copyWith(color: c.textSecondary),
                          ),
                        ),
                        const SizedBox(width: 12),
                        if (delta != null && delta > 0)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: SqTag('+${fmtKg(delta)} KG'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SqLineChart(
                      values: pts.isEmpty ? const [0, 0] : [for (final p in pts) p.kg],
                      labels: pts.length < 2 ? const [] : [_mon(pts.first.at), l.todayShort],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                spacing: 16,
                children: [
                  Expanded(
                    child: SqStatCard(
                      label: l.sessionsLabel,
                      value: '$sessions',
                      numeric: sessions.toDouble(),
                      trend: l.vsPrevious(
                        sessions - prev >= 0 ? '+${sessions - prev}' : '${sessions - prev}',
                      ),
                    ),
                  ),
                  Expanded(
                    child: SqStatCard(
                      label: l.consistency,
                      value: '$consistency',
                      numeric: consistency.toDouble(),
                      unit: '%',
                      accent: true,
                      trend: l.bestStreakN(stats?.bestStreak ?? 0),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SqCard(
                radius: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.volumePerDay,
                      style: context.sqType.caps.copyWith(color: c.textSecondary),
                    ),
                    const SizedBox(height: 10),
                    SqBarChart(
                      values: stats?.dailyVolume ?? List.filled(7, 0),
                      selected: today,
                      labels: const ['L', 'M', 'X', 'J', 'V', 'S', 'D'],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ProgressEntryTile(
                key: const Key('entry-prs'),
                icon: SqIcons.trofeo,
                title: l.progressPrsTile,
                hint: l.progressPrsHint(stats?.bestLifts.length ?? 0),
                onTap: () => context.go(Routes.prs),
              ),
              const SizedBox(height: 8),
              ProgressEntryTile(
                key: const Key('entry-calendar'),
                icon: SqIcons.calendario,
                title: l.progressCalendarTile,
                hint: l.progressCalendarHint(
                  stats?.sessionsIn(
                        DateTime(now.year, now.month),
                        now.add(const Duration(days: 1)),
                      ) ??
                      0,
                ),
                onTap: () => context.go(Routes.calendar),
              ),
              const SizedBox(height: 8),
              ProgressEntryTile(
                key: const Key('entry-history'),
                icon: SqIcons.repetir,
                title: l.progressHistoryTile,
                hint: l.progressHistoryHint(stats?.sessions.length ?? 0),
                onTap: () => context.go(Routes.history),
              ),
              const SizedBox(height: 8),
              const BodyEntryCard(),
            ].indexed)
              SqStagger(index: i, child: w),
          ],
        ),
      ),
    );
  }

  static String _mon(DateTime d) => const [
    'ENE',
    'FEB',
    'MAR',
    'ABR',
    'MAY',
    'JUN',
    'JUL',
    'AGO',
    'SEP',
    'OCT',
    'NOV',
    'DIC',
  ][d.month - 1];
}

/// Acceso a F07 (peso, medidas, fotos) desde Progreso.
class BodyEntryCard extends StatelessWidget {
  const BodyEntryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    return SqCard(
      key: const Key('body-entry'),
      onTap: () => context.go(Routes.body()),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: c.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: SqIcon(SqIcons.bascula, color: c.accent),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.bodyEntry, style: context.sqType.title.copyWith(fontSize: 18)),
                Text(l.bodyEntryHint, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
              ],
            ),
          ),
          SqIcon(SqIcons.chevron, color: c.textMuted),
        ],
      ),
    );
  }
}

/// Fila de acceso a una pantalla de Progreso (F06-03/04/05).
class ProgressEntryTile extends StatelessWidget {
  const ProgressEntryTile({
    required this.icon,
    required this.title,
    required this.hint,
    required this.onTap,
    super.key,
  });

  final String icon;
  final String title;
  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return SqCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: c.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: SqIcon(icon, color: c.accent),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.sqType.title.copyWith(fontSize: 18)),
                Text(hint, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
              ],
            ),
          ),
          SqIcon(SqIcons.chevron, color: c.textMuted),
        ],
      ),
    );
  }
}
