import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/swap_repository.dart';

/// Resultado del sheet: ejercicio elegido y si el cambio es para siempre.
typedef SwapChoice = ({String id, String name, bool always});

/// F17-08 · Cambiar ejercicio (máquina ocupada). 1 toque en una fila cambia.
class SwapSheet extends ConsumerStatefulWidget {
  const SwapSheet({required this.exerciseId, required this.exclude, super.key});

  final String exerciseId;
  final Set<String> exclude;

  @override
  ConsumerState<SwapSheet> createState() => _SwapSheetState();
}

class _SwapSheetState extends ConsumerState<SwapSheet> {
  bool _always = false;
  String _q = '';
  List<SwapOption>? _alts;
  List<SwapOption>? _found;

  @override
  void initState() {
    super.initState();
    unawaited(_loadAlts());
  }

  Future<void> _loadAlts() async {
    final r = await ref
        .read(swapRepositoryProvider)
        .alternatives(widget.exerciseId, exclude: {...widget.exclude, widget.exerciseId});
    if (mounted) setState(() => _alts = r);
  }

  Future<void> _search(String q) async {
    setState(() => _q = q);
    if (q.trim().length < 2) {
      setState(() => _found = null);
      return;
    }
    final r = await ref
        .read(swapRepositoryProvider)
        .search(q, exclude: {...widget.exclude, widget.exerciseId});
    if (mounted && q == _q) setState(() => _found = r);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final list = _found ?? _alts;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.swapTitle, style: context.sqType.title.copyWith(fontSize: 28)),
        const SizedBox(height: 6),
        Text(l.swapSub, style: context.sqType.bodyM.copyWith(color: c.textSecondary, fontSize: 13)),
        const SizedBox(height: 14),
        SqSegmented<bool>(
          key: const Key('swap-scope'),
          options: const [false, true],
          selected: _always,
          labelOf: (v) => v ? l.swapAlways : l.swapToday,
          onChanged: (v) => setState(() => _always = v),
        ),
        const SizedBox(height: 14),
        if (list == null)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              l.swapEmpty,
              textAlign: TextAlign.center,
              style: context.sqType.bodyM.copyWith(color: c.textMuted),
            ),
          )
        else
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.42),
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              children: [
                for (final (i, o) in list.indexed)
                  SqStagger(
                    index: i,
                    child: _OptionRow(
                      option: o,
                      best: _found == null && i == 0,
                      onTap: () => Navigator.pop<SwapChoice>(context, (
                        id: o.id,
                        name: o.name,
                        always: _always,
                      )),
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 6),
        SqSearchField(key: const Key('swap-search'), hint: l.swapSearch, onChanged: _search),
        const SizedBox(height: 16),
        Text(
          l.swapFoot,
          textAlign: TextAlign.center,
          style: context.sqType.bodyM.copyWith(color: c.textMuted, fontSize: 12),
        ),
      ],
    );
  }
}

class _OptionRow extends StatelessWidget {
  const _OptionRow({required this.option, required this.best, required this.onTap});

  final SwapOption option;
  final bool best;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final sub = [
      if (option.muscle.isNotEmpty) l.muscle(option.muscle),
      if (option.equipment != null) l.equip(option.equipment!),
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: c.bgSurface,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          key: Key('swap-${option.id}'),
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: best ? c.accent : c.borderSubtle, width: best ? 1.5 : 1),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: c.bgElevated,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(child: SqIcon(SqIcons.mancuerna, size: 22, color: c.accent)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              option.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.sqType.bodyL.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                          if (best) ...[const SizedBox(width: 8), SqTag(l.swapBest)],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        sub,
                        style: context.sqType.bodyM.copyWith(fontSize: 13, color: c.textSecondary),
                      ),
                    ],
                  ),
                ),
                SqIcon(SqIcons.chevron, size: 20, color: c.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
