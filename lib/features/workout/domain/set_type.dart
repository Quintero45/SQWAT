/// Tipo de serie (F17-02). El código se guarda tal cual en `set_logs.set_type`.
///
/// Aprenderás: un `enum` con campos sustituye a los "strings mágicos" repartidos
/// por la app; el compilador te avisa si olvidas un caso en un `switch`.
enum SetType {
  normal('normal', null),
  warmup('warmup', 'C'),
  failure('failure', 'F'),
  drop('drop', 'D');

  const SetType(this.code, this.letter);

  /// Valor en la BD.
  final String code;

  /// Letra del distintivo (C/F/D). La serie normal muestra su número.
  final String? letter;

  /// El calentamiento NO cuenta para volumen ni récords.
  bool get countsForStats => this != warmup;

  static SetType fromCode(String? c) => values.firstWhere((t) => t.code == c, orElse: () => normal);
}
