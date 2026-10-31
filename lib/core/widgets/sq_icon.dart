import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sqwat/core/brand/sqwat_mark.dart';

import '../../app/theme/sqwat_theme.dart';

/// Nombres de los iconos recortados de Figma (`tool/slice_figma.py` → assets/icons).
///
/// Aprenderás: guardar el nombre en una constante evita erratas ("trofeo" vs
/// "trofeos") que solo fallarían en tiempo de ejecución.
abstract final class SqIcons {
  static const agua = 'agua';
  static const ajustes = 'ajustes';
  static const alerta = 'alerta';
  static const archivo = 'archivo';
  static const atras = 'atras';
  static const bascula = 'bascula';
  static const buscar = 'buscar';
  static const calendario = 'calendario';
  static const candado = 'candado';
  static const cerrar = 'cerrar';
  static const check = 'check';
  static const chevron = 'chevron';
  static const compartir = 'compartir';
  static const corazon = 'corazon';
  static const descanso = 'descanso';
  static const descargar = 'descargar';
  static const energia = 'energia';
  static const info = 'info';
  static const inicio = 'inicio';
  static const intercambiar = 'intercambiar';
  static const luna = 'luna';
  static const mancuerna = 'mancuerna';
  static const mano = 'mano';
  static const mas = 'mas';
  static const menos = 'menos';
  static const notificacion = 'notificacion';
  static const nutricion = 'nutricion';
  static const pausa = 'pausa';
  static const perfil = 'perfil';
  static const pesaRusa = 'pesa-rusa';
  static const progreso = 'progreso';
  static const racha = 'racha';
  static const rayo = 'rayo';
  static const repetir = 'repetir';
  static const reproducir = 'reproducir';
  static const sol = 'sol';
  static const subir = 'subir';
  static const temporizador = 'temporizador';
  static const trofeo = 'trofeo';
  static const wifi = 'wifi';
}

/// Icono de línea de 24 px de la hoja 11 de Figma, recoloreado con [color].
class SqIcon extends StatelessWidget {
  const SqIcon(this.name, {super.key, this.size = 24, this.color, this.semanticLabel});

  final String name;
  final double size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = color ?? IconTheme.of(context).color ?? context.sq.textPrimary;
    return SvgPicture.asset(
      'assets/icons/$name.svg',
      width: size,
      height: size,
      semanticsLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
      colorFilter: ColorFilter.mode(c, BlendMode.srcIn),
    );
  }
}

/// Gráficos recortados de las pantallas de Figma (assets/figma).
abstract final class SqArt {
  static const welcomeHero = 'welcome_hero';
  static const logoMark = 'logo_mark';
  static const dragHandle = 'drag_handle';
  static const emptyWorkouts = 'ill_empty_workouts';
  static const emptyPrs = 'ill_empty_prs';
  static const error = 'ill_error';
  static const restDay = 'ill_rest_day';
  static const notifications = 'ill_notifications';
  static const storage = 'ill_storage';
  static const bodyBase = 'body_base';

  /// Mapa muscular resaltado por ejercicio (F05-08/13/17) o null si no hay arte.
  static String? bodyFor(String exerciseId) => switch (exerciseId) {
    'squat_back' || 'bench_press' || 'deadlift' => 'body_$exerciseId',
    _ => null,
  };

  /// Ilustración de la demo (F05-06/11/15) o null.
  static String? demoFor(String exerciseId) => switch (exerciseId) {
    'squat_back' || 'bench_press' || 'deadlift' => 'demo_$exerciseId',
    _ => null,
  };
}

/// Dibuja un gráfico de [SqArt]. Con [color] se recolorea (solo para el logo).
class SqArtwork extends StatelessWidget {
  const SqArtwork(this.name, {super.key, this.width, this.height, this.color, this.fit});

  final String name;
  final double? width;
  final double? height;
  final Color? color;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/figma/$name.svg',
    width: width,
    height: height,
    fit: fit ?? BoxFit.contain,
    excludeFromSemantics: true,
    colorFilter: color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn),
  );
}

/// El símbolo "W" de SQWAT (marca de agua de las tarjetas).
class SqMark extends StatelessWidget {
  const SqMark({required this.width, required this.color, super.key});

  final double width;
  final Color color;

  @override
  Widget build(BuildContext context) => SqwatMark(width: width, color: color);
}
