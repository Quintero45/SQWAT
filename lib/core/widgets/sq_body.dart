import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Muñeco anatómico de Fase 6 (F21-07…10): `assets/body/body_front.svg` y
/// `body_back.svg`, con un `<path id>` por músculo (`pectoral_d`, `gemelo_i`…) y un
/// `<circle id="zona_…">` por zona de lesión.
///
/// Aprenderás: el SVG es la fuente de verdad del dibujo; Dart solo cambia colores
/// (texto → texto) y coloca áreas táctiles encima de los puntos. Así diseño y app no
/// se separan.
abstract final class SqBodyAssets {
  static const front = 'assets/body/body_front.svg';
  static const back = 'assets/body/body_back.svg';
  static final Map<String, String> _cache = {};

  static String? cached(bool front) => _cache[front ? SqBodyAssets.front : back];

  static Future<String> load(AssetBundle b, bool front) async {
    final a = front ? SqBodyAssets.front : back;
    return _cache[a] ??= await b.loadString(a);
  }

  static Future<void> preload(AssetBundle b) async {
    await load(b, true);
    await load(b, false);
  }

  /// Músculo de la app → ids base del SVG (sin `_d`/`_i`).
  static const regions = <String, List<String>>{
    'pecho': ['pectoral'],
    'hombros': ['deltoide'],
    'biceps': ['biceps'],
    'triceps': ['triceps'],
    'abdomen': ['abdominal', 'oblicuo'],
    'dorsales': ['dorsales'],
    'trapecio': ['trapecio'],
    'lumbar': ['lumbar'],
    'gluteos': ['gluteo'],
    'cuadriceps': ['cuadriceps'],
    'isquios': ['isquio'],
    'pantorrillas': ['gemelo'],
  };

  /// Zona de lesión de la app → id del círculo del SVG.
  static String zoneId(String zone) => zone == 'lumbar' ? 'zona_espalda_baja' : 'zona_$zone';

  /// Centros de las zonas en coordenadas del SVG (200×420).
  static Map<String, Offset> zones(String svg) => {
    for (final m in RegExp(
      r'<circle id="zona_([a-z_]+)" cx="([\d.]+)" cy="([\d.]+)"',
    ).allMatches(svg))
      (m[1] == 'espalda_baja' ? 'lumbar' : m[1]!): Offset(double.parse(m[2]!), double.parse(m[3]!)),
  };
}

/// Paleta del muñeco: base de músculos y silueta.
@immutable
class SqBodyStyle {
  const SqBodyStyle({required this.muscle, required this.body, required this.outline});
  final String muscle, body, outline;

  /// Recuperación y lesiones (F21-05/09): verde muy oscuro.
  static const dark = SqBodyStyle(muscle: '#24382C', body: '#0C1410', outline: '#3A5444');

  /// Lesiones (F21-09): músculos casi negros para que resalten los puntos.
  static const zones = SqBodyStyle(muscle: '#121D17', body: '#0C1410', outline: '#3A5444');

  /// Músculos trabajados (F21-08): gris neutro, lo trabajado en Volt.
  static const grey = SqBodyStyle(muscle: '#3A403C', body: '#2A2F2C', outline: '#5A625D');

  /// Artes F22 (PNG transparente): solo contorno Bone, músculos sin relleno.
  static const line = SqBodyStyle(muscle: 'none', body: 'none', outline: '#F2F5EF');
}

/// Recolorea el SVG. [fills]: músculo de la app → color `#RRGGBB`.
/// [extra]: id base del SVG → color (p. ej. antebrazo). [zones]: null = sin puntos.
String recolorBody(
  String svg, {
  Map<String, String> fills = const {},
  Map<String, String> extra = const {},
  SqBodyStyle style = SqBodyStyle.dark,
  Set<String>? zones,
  Set<String> selected = const {},
}) {
  final byId = <String, String>{...extra};
  for (final e in fills.entries) {
    for (final id in SqBodyAssets.regions[e.key] ?? const <String>[]) {
      byId[id] = e.value;
    }
  }
  var s = svg.replaceAll(
    'fill="#0C1410" stroke="#3A5444"',
    'fill="${style.body}" stroke="${style.outline}"',
  );
  s = s.replaceAllMapped(
    RegExp(r'(<path id="([a-z]+)_[di]"[^>]*?) fill="#[0-9A-Fa-f]{6}"'),
    (m) => '${m[1]} fill="${byId[m[2]] ?? style.muscle}"',
  );
  s = s.replaceAllMapped(RegExp(r'<circle id="zona_([a-z_]+)"([^>]*?)/>'), (m) {
    final zone = m[1] == 'espalda_baja' ? 'lumbar' : m[1]!;
    if (zones == null || !zones.contains(zone)) return '';
    if (!selected.contains(zone)) return m[0]!;
    final cx = RegExp(r'cx="([\d.]+)"').firstMatch(m[2]!)![1];
    final cy = RegExp(r'cy="([\d.]+)"').firstMatch(m[2]!)![1];
    return '<circle cx="$cx" cy="$cy" r="15" fill="#C6FF3D" opacity=".28"/>'
        '<circle id="zona_${m[1]}" cx="$cx" cy="$cy" r="8" fill="#C6FF3D" stroke="#C6FF3D" '
        'stroke-width="1.8"/>';
  });
  return s;
}

/// Un lado del muñeco a [width] de ancho (alto = 2,1 × ancho).
class SqBody extends StatelessWidget {
  const SqBody({
    super.key,
    required this.front,
    required this.width,
    this.fills = const {},
    this.extra = const {},
    this.style = SqBodyStyle.dark,
    this.zones,
    this.selected = const {},
    this.onZone,
    this.zoneLabel,
  });

  final bool front;
  final double width;
  final Map<String, String> fills;
  final Map<String, String> extra;
  final SqBodyStyle style;

  /// Zonas visibles (null = sin puntos).
  final Set<String>? zones;
  final Set<String> selected;
  final ValueChanged<String>? onZone;
  final String Function(String zone)? zoneLabel;

  static const aspect = 420 / 200;

  @override
  Widget build(BuildContext context) {
    final h = width * aspect;
    return SizedBox(
      width: width,
      height: h,
      child: FutureBuilder<String>(
        future: SqBodyAssets.load(DefaultAssetBundle.of(context), front),
        initialData: SqBodyAssets.cached(front),
        builder: (_, s) {
          if (!s.hasData) return const SizedBox();
          final svg = s.data!;
          final pic = SvgPicture.string(
            recolorBody(
              svg,
              fills: fills,
              extra: extra,
              style: style,
              zones: zones,
              selected: selected,
            ),
            width: width,
            height: h,
          );
          if (onZone == null || zones == null) return ExcludeSemantics(child: pic);
          final k = width / 200;
          // Área táctil mínima 48 dp alrededor de cada punto (F21-09).
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(child: ExcludeSemantics(child: pic)),
              for (final MapEntry(key: z, value: o) in SqBodyAssets.zones(svg).entries)
                if (zones!.contains(z))
                  Positioned(
                    left: o.dx * k - 24,
                    top: o.dy * k - 24,
                    width: 48,
                    height: 48,
                    child: Semantics(
                      button: true,
                      selected: selected.contains(z),
                      label: zoneLabel?.call(z) ?? z,
                      child: GestureDetector(
                        key: Key('zone-$z'),
                        behavior: HitTestBehavior.opaque,
                        onTap: () => onZone!(z),
                      ),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
