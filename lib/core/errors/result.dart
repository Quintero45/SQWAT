/// Resultado tipado de una operación que puede fallar (F10).
///
/// Aprenderás: con una `sealed class` el compilador obliga a tratar los dos
/// casos en un `switch`, así ningún error se "olvida".
library;

sealed class Result<T> {
  const Result();

  /// Ejecuta [run] y convierte cualquier excepción en [Err].
  static Future<Result<T>> guard<T>(Future<T> Function() run) async {
    try {
      return Ok(await run());
    } on Object catch (e, s) {
      return Err(AppFailure.from(e), s);
    }
  }

  T? get valueOrNull => switch (this) {
    Ok(:final value) => value,
    Err() => null,
  };
}

final class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

final class Err<T> extends Result<T> {
  const Err(this.failure, [this.stackTrace]);
  final AppFailure failure;
  final StackTrace? stackTrace;
}

/// Tipos de fallo que la UI sabe explicar.
enum FailureKind { storage, notFound, unknown }

class AppFailure {
  const AppFailure(this.kind, this.cause);
  final FailureKind kind;
  final Object cause;

  factory AppFailure.from(Object e) {
    final s = e.toString();
    if (s.contains('SqliteException') || s.contains('DriftWrappedException')) {
      return AppFailure(FailureKind.storage, e);
    }
    if (e is StateError) return AppFailure(FailureKind.notFound, e);
    return AppFailure(FailureKind.unknown, e);
  }

  @override
  String toString() => 'AppFailure($kind, $cause)';
}
