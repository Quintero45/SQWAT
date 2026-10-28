import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Reloj inyectable: la app usa la hora real; los tests y goldens fijan una fecha
/// para que "hoy", la racha o "hace 5 min" no cambien cada día.
final clockProvider = Provider<DateTime Function()>((_) => DateTime.now);
