import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/utils/clock.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../stats/data/stats_repository.dart';
import '../../stats/domain/stats.dart';
import '../../workout/domain/progression.dart';
import '../data/progress_lists.dart';

const _months = [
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
];
const _monthsLong = [
  'ENERO',
  'FEBRERO',
  'MARZO',
  'ABRIL',
  'MAYO',
  'JUNIO',
  'JULIO',
  'AGOSTO',
  'SEPTIEMBRE',
  'OCTUBRE',
  'NOVIEMBRE',
  'DICIEMBRE',
];
const _days = ['LUN', 'MAR', 'MIÉ', 'JUE', 'VIE', 'SÁB', 'DOM'];

bool _sameDay(DateTime a, DateTime b) => dayOf(a) == dayOf(b);

/// Récords (F06-03) y su estado vacío (F06-02).
class PrsPage extends ConsumerWidget {
  const PrsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final now = ref.watch(clockProvider)();
    final prs = ref.watch(prListProvider).value;
    final body = prs == null
        ? const <Widget>[]
        : prs.isEmpty
        ? [
            SqPageHeader(kicker: l.prsEmptyKicker, title: l.prsEmptyTitle),
            const SizedBox(height: 40),
            SqEmptyState(
              key: const Key('prs-empty'),
              art: SqArt.emptyPrs,
              title: l.prsEmptyHeadline,
              body: l.prsEmptyBody,
              actionLabel: l.startSet,
              actionIcon: SqIcons.reproducir,
              onAction: () => context.go(Routes.workouts),
            ),
          ]
        : [
            SqPageHeader(kicker: l.prsActive(prs.length), title: l.prsTitle),
            const SizedBox(height: 16),
            for (final (i, p) in prs.indexed) ...[
              SqStagger(
                index: i,
                child: _PrCard(
                  key: Key('pr-${p.exerciseId}'),
                  item: p,
                  highlight: i == 0,
                  isNew: now.difference(p.at).inDays < 7,
                  date: _sameDay(p.at, now)
                      ? l.todayLower
                      : '${p.at.day} ${_months[p.at.month - 1].toLowerCase()}',
                  onTap: () => context.push(Routes.exercise(p.exerciseId)),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ];
    return Scaffold(
      backgroundColor: c.bgBase,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 24, SqSpace.screen, 24),
          children: body,
        ),
      ),
    );
  }
}

class _PrCard extends StatelessWidget {
  const _PrCard({
    required this.item,
    required this.highlight,
    required this.isNew,
    required this.date,
    required this.onTap,
    super.key,
  });

  final PrItem item;
  final bool highlight;
  final bool isNew;
  final String date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final fg = highlight ? c.textOnAccent : c.textPrimary;
    final sub = highlight ? c.textOnAccent.withValues(alpha: .7) : c.textSecondary;
    final kg = item.kg == 0 ? l.bodyweightShort : '${fmtKg(item.kg)} KG';
    return Material(
      color: highlight ? c.accent : c.bgElevated,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          unawaited(SqFeedback.tap());
          onTap();
        },
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: highlight ? null : Border.all(color: c.borderSubtle),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: SqIcon(SqIcons.trofeo, size: 16, color: highlight ? fg : c.accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.sqType.caps.copyWith(color: sub),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$kg × ${item.reps}',
                      style: context.sqType.title.copyWith(fontSize: 21, color: fg),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(date, style: context.sqType.bodyM.copyWith(fontSize: 11, color: sub)),
                  if (highlight && isNew) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      color: c.textOnAccent,
                      child: Text(
                        l.prNew,
                        style: context.sqType.caps.copyWith(fontSize: 9, color: c.accent),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Calendario de entrenos (F06-04): mes con flechas, leyenda y dos cifras.
class CalendarPage extends ConsumerStatefulWidget {
  const CalendarPage({super.key});

  @override
  ConsumerState<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends ConsumerState<CalendarPage> {
  int _offset = 0; // meses respecto al actual

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final now = ref.watch(clockProvider)();
    final stats = ref.watch(statsProvider).value;
    final rest = ref.watch(restWeekdaysProvider).value ?? const <int>{};
    final month = DateTime(now.year, now.month + _offset);
    final prevMonth = DateTime(month.year, month.month - 1);
    final next = DateTime(month.year, month.month + 1);
    final sessions = stats?.sessions ?? const <SessionStat>[];
    final trained = {for (final s in sessions) dayOf(s.startedAt)};
    int count(DateTime a, DateTime b) =>
        sessions.where((s) => !s.startedAt.isBefore(a) && s.startedAt.isBefore(b)).length;
    final inMonth = count(month, next);
    final inPrev = count(prevMonth, month);
    final days = DateTime(month.year, month.month + 1, 0).day;
    final lead = month.weekday - 1;
    final today = dayOf(now);

    Widget arrow(String icon, Key key, int delta, {bool flip = false}) => Semantics(
      button: true,
      child: GestureDetector(
        key: key,
        onTap: () {
          unawaited(SqFeedback.tap());
          setState(() => _offset += delta);
        },
        child: Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: c.bgElevated, shape: BoxShape.circle),
          child: Transform.flip(
            flipX: flip,
            child: SqIcon(icon, size: 16, color: c.textPrimary),
          ),
        ),
      ),
    );

    Widget legend(Color col, String t, {Color? border}) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: col,
            borderRadius: BorderRadius.circular(2),
            border: border == null ? null : Border.all(color: border),
          ),
        ),
        const SizedBox(width: 5),
        Text(t, style: context.sqType.bodyM.copyWith(fontSize: 11, color: c.textSecondary)),
      ],
    );

    return Scaffold(
      backgroundColor: c.bgBase,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 24, SqSpace.screen, 24),
          children: [
            SqPageHeader(
              kicker: '${_monthsLong[month.month - 1]} ${month.year}',
              title: l.calendarTitle,
              titleSize: 44,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  arrow(SqIcons.atras, const Key('cal-prev'), -1),
                  const SizedBox(width: 8),
                  arrow(SqIcons.atras, const Key('cal-next'), 1, flip: true),
                ],
              ),
            ),
            const SizedBox(height: 18),
            AnimatedSwitcher(
              duration: SqMotion.tab,
              child: GridView.count(
                key: ValueKey(month),
                crossAxisCount: 7,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 7,
                crossAxisSpacing: 7,
                children: [
                  for (final d in const ['L', 'M', 'X', 'J', 'V', 'S', 'D'])
                    Center(
                      child: Text(d, style: context.sqType.caps.copyWith(color: c.textMuted)),
                    ),
                  for (var i = 0; i < lead; i++) const SizedBox.shrink(),
                  for (var d = 1; d <= days; d++)
                    Builder(
                      builder: (context) {
                        final day = DateTime(month.year, month.month, d);
                        final on = trained.contains(day);
                        final isRest = !on && !day.isAfter(today) && rest.contains(day.weekday);
                        final isToday = day == today;
                        return Container(
                          key: on ? Key('cal-on-$d') : null,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: on
                                ? c.accent
                                : isRest
                                ? c.bgBrand
                                : c.bgElevated,
                            borderRadius: BorderRadius.circular(8),
                            border: isToday ? Border.all(color: c.textPrimary, width: 2) : null,
                          ),
                          child: Text(
                            '$d',
                            style: context.sqType.label.copyWith(
                              fontWeight: FontWeight.w800,
                              color: on
                                  ? c.textOnAccent
                                  : isRest
                                  ? c.success
                                  : c.textMuted,
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 16,
              children: [
                legend(c.accent, l.calendarTrained),
                legend(c.bgBrand, l.calendarRest),
                legend(c.bgElevated, l.calendarNone, border: c.borderSubtle),
              ],
            ),
            const SizedBox(height: 22),
            Row(
              spacing: 12,
              children: [
                Expanded(
                  child: SqStatCard(
                    label: l.calendarSessionsIn(_months[month.month - 1]),
                    value: '$inMonth',
                    numeric: inMonth.toDouble(),
                    trend: l.calendarVsPrev(
                      inMonth - inPrev >= 0 ? '+${inMonth - inPrev}' : '${inMonth - inPrev}',
                      _months[prevMonth.month - 1].toLowerCase(),
                    ),
                  ),
                ),
                Expanded(
                  child: SqStatCard(
                    label: l.currentStreak,
                    value: '${stats?.streak ?? 0}',
                    numeric: (stats?.streak ?? 0).toDouble(),
                    unit: l.daysUnit,
                    accent: true,
                    trend: l.streakRecord(stats?.bestStreak ?? 0),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Historial de sesiones (F06-05). Tocar una abre su resumen.
class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final now = ref.watch(clockProvider)();
    final items = ref.watch(historyProvider).value ?? const <HistoryItem>[];
    return Scaffold(
      backgroundColor: c.bgBase,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 24, SqSpace.screen, 24),
          children: [
            SqPageHeader(kicker: l.historyCount(items.length), title: l.historyTitle),
            const SizedBox(height: 16),
            if (items.isEmpty)
              SqEmptyState(
                art: SqArt.emptyPrs,
                title: l.noProgressTitle,
                body: l.noProgressBody,
                actionLabel: l.startWorkout,
                onAction: () => context.go(Routes.workouts),
              ),
            for (final (i, s) in items.indexed) ...[
              SqStagger(
                index: i,
                child: _HistoryCard(
                  key: Key('hist-${s.id}'),
                  item: s,
                  day: _sameDay(s.startedAt, now)
                      ? l.todayUpper
                      : '${_days[s.startedAt.weekday - 1]} ${s.startedAt.day}',
                  onTap: () => context.push(Routes.summary(s.id)),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.item, required this.day, required this.onTap, super.key});
  final HistoryItem item;
  final String day;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final t = (item.volumeKg / 1000).toStringAsFixed(1);
    final meta = '${item.duration.inMinutes} min · $t t · ${l.historySets(item.sets)}';
    return Material(
      color: c.bgElevated,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          unawaited(SqFeedback.tap());
          onTap();
        },
        child: Container(
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: c.accent, width: 3)),
          ),
          padding: const EdgeInsets.fromLTRB(12, 10, 10, 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(day, style: context.sqType.caps.copyWith(color: c.accent)),
                        const Spacer(),
                        if (item.hasPr) const SqTag('PR'),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      (item.name ?? l.freeWorkout).toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.sqType.title.copyWith(fontSize: 21),
                    ),
                    Text(
                      meta,
                      style: context.sqType.bodyM.copyWith(fontSize: 11, color: c.textSecondary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SqIcon(SqIcons.chevron, size: 18, color: c.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}
