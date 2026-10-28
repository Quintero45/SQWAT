import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/theme/sqwat_theme.dart';
import 'package:sqwat/core/errors/result.dart';
import 'package:sqwat/core/widgets/sq_error_view.dart';
import 'package:sqwat/l10n/gen/app_localizations.dart';

void main() {
  test('guard convierte excepciones en Err', () async {
    final ok = await Result.guard(() async => 3);
    expect(ok.valueOrNull, 3);
    final err = await Result.guard<int>(() async => throw StateError('x'));
    expect(err, isA<Err<int>>());
    expect((err as Err<int>).failure.kind, FailureKind.notFound);
  });

  testWidgets('SqErrorView muestra REINTENTAR', (t) async {
    var n = 0;
    await t.pumpWidget(
      MaterialApp(
        theme: SqwatTheme.dark,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: SqErrorView(onRetry: () => n++)),
      ),
    );
    await t.tap(find.text('REINTENTAR'));
    expect(n, 1);
  });
}
