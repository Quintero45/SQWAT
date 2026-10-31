import 'package:flutter/material.dart';

import '../../../core/feedback/sq_feedback.dart';
import '../../../core/widgets/sq_body.dart';

/// Silueta del mapa corporal (geometría exacta de `body()` en el gen.py de F18):
/// cabeza, torso, brazos y piernas como rectángulos redondeados y un punto por
/// zona. Coordenadas en unidades de Figma (origen = centro superior).
class BodyGeometry {
  static const parts = <(double, double, double, double, double)>[
    (-7, 32, 14, 10, 3), (-30, 42, 60, 86, 16), (-26, 124, 52, 34, 12), //
    (-44, 46, 13, 52, 6), (31, 46, 13, 52, 6), (-47, 100, 11, 46, 5), (36, 100, 11, 46, 5),
    (-24, 156, 20, 78, 8), (4, 156, 20, 78, 8), (-23, 236, 17, 66, 7), (6, 236, 17, 66, 7),
  ];

  /// Zona → centro. En la vista frontal el lado derecho del usuario queda a la
  /// izquierda de la pantalla (como un espejo, igual que en Figma: `_d` = +x).
  static const zones = <String, Offset>{
    'cuello': Offset(0, 37),
    'hombro_i': Offset(-36, 50),
    'hombro_d': Offset(36, 50),
    'codo_i': Offset(-40, 99),
    'codo_d': Offset(40, 99),
    'muneca_i': Offset(-42, 146),
    'muneca_d': Offset(42, 146),
    'cadera_i': Offset(-18, 148),
    'cadera_d': Offset(18, 148),
    'rodilla_i': Offset(-14, 234),
    'rodilla_d': Offset(14, 234),
    'tobillo_i': Offset(-14, 298),
    'tobillo_d': Offset(14, 298),
    'lumbar': Offset(0, 118),
  };

  static const height = 304.0;
  static const width = 96.0;

  /// Zonas visibles en cada vista: la espalda baja solo detrás.
  static Iterable<String> visible({required bool back}) =>
      zones.keys.where((z) => back || z != 'lumbar');
}

/// Mapa corporal tocable (F21-09): muñeco anatómico de Fase 6 con un punto por
/// zona. [selected] = zonas marcadas (Volt con halo). Cada punto tiene un área
/// táctil de 48 dp. Mantiene la API anterior para no tocar a quien lo usa.
class BodyMap extends StatelessWidget {
  const BodyMap({
    required this.selected,
    super.key,
    this.back = false,
    this.scale = 1,
    this.onTap,
    this.focus,
    this.zoneLabel,
  });

  final Set<String> selected;
  final bool back;
  final double scale;
  final ValueChanged<String>? onTap;
  final String? focus;
  final String Function(String zone)? zoneLabel;

  /// Ancho dibujado a escala 1 (alto [BodyGeometry.height]).
  static const width = BodyGeometry.height / SqBody.aspect;

  @override
  Widget build(BuildContext context) => SqBody(
    front: !back,
    width: width * scale,
    style: SqBodyStyle.zones,
    zones: BodyGeometry.zones.keys.toSet(),
    selected: selected,
    zoneLabel: zoneLabel,
    onZone: onTap == null
        ? null
        : (z) {
            SqFeedback.tap();
            onTap!(z);
          },
  );
}
