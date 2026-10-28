# Informe de fidelidad Figma → app (Fase 2)

Comparación lado a lado a 390×844 y 360×780 (goldens en `test/screens/goldens/`, `python3 sbs.py`).
Regenerar: `SQWAT_SHOTS=1 flutter test test/screens --update-goldens`.

| Pantalla | Estado | Diferencias que quedan |
|---|---|---|
| F03-14/15/17 Planificador (2.1) | Fiel | Menú añade "Cambiar rutina" y "Marcar descanso" (no en Figma). F03-17 dice "Está en tu semana (L, M)" en vez de "plan Fuerza 8 semanas" (los planes son de una fase posterior). Hojas en el navegador raíz (tapan la barra, como Figma). |
| F03-12/13 Rutina avanzada y resumen (2.2) | Fiel | El panel se abre con el chevron (uno a la vez). Pastilla central = peso fijado; tocar fija/quita. "Quitar ejercicio" dentro del panel. Rango fija reps objetivo = máximo. Superserie "con siguiente" = grupo compartido. Mapa muscular = series×% por músculo. "VOLUMEN EST." se recorta a 390 como en Figma. |
| F08-01/03 Logros (2.3) | Fiel | Catálogo de **40**: 9 de Figma + CLUB 100 + 4 aprobados + **26 extras** propios (mismo estilo). F08-01 muestra el contador real ("x de 40") en vez de "18 de 40". COMPARTIR = "Próximamente" (sin share_plus). El modal también se abre al tocar una insignia desbloqueada; varios desbloqueos hacen cola. |
| F08-02 Racha (2.4) | Fiel | Golden sin barra de estado (offset 44). Rejilla de 5 semanas. Comodín mensual automático. |
| F06-01…05 Progreso (corrección 0.2.0+3) | Fiel | **Causa del fallo:** F06-01 solo pintaba el panel si había al menos una sesión terminada; si no, mostraba el estado vacío y, desde la 2.5, la tarjeta "Medidas corporales" debajo (lo único con acceso). Además F06-02…05 nunca fueron pantallas: récords, calendario e historial eran listas al final de F06-01 y no aparecían sin datos. Ahora F06-01 siempre muestra el panel (en cero si no hay datos) con 4 accesos: Récords (F06-03, o F06-02 si no hay PR), Calendario (F06-04, con flechas de mes y leyenda), Historial (F06-05 → resumen de sesión F05) y Medidas corporales (F07-01/02/03). Los accesos no están en Figma (el marco de F06-01 corta tras "Volumen por día"); siguen el estilo de la tarjeta de Medidas. Rutas `/progreso/prs`, `/calendario`, `/historial` según 05_navegacion_flujos.md, dentro de la pestaña (barra visible, como en Figma). En el calendario, "Descanso" = días del plan marcados como descanso. PR con peso corporal se muestra como "PC × reps". |
| F07-01/02 Peso y medidas (2.5) | Fiel | Entrada desde la tarjeta "Medidas corporales" en Progreso (Figma no muestra el acceso). Línea = media móvil 7 días; puntos tenues = pesajes reales (extra). Un registro por día. Deslizar para borrar con DESHACER. Hojas de registro con stepper (sin pantalla Figma). |
| F07-03 Fotos, F10-04 Sin espacio (2.6) | Fiel | FAB "+" no está en Figma. Borde de selección para comparar. F10-04 muestra "LLENO" en vez de 98 % (no hay API de espacio libre sin plugin). Fotos solo en el teléfono. |
| F16-04 + F09-04 Notificaciones (2.7) | Fiel | Una sola pantalla (presets, 6 tipos, silencio y hora del recordatorio). Se sigue el pie "4 de 6" en Normales. F16-02/03 y F17-04/05 son UI del sistema: mismos textos y botones, Android decide el diseño. "PR logrado" y "Recuperación" se guardan pero no avisan. Sin "USAR COMODÍN". |
| F09-03 Copia, F10-05 Restaurando (2.8) | Fiel | Copia automática semanal a la carpeta privada (SAF exige elegir destino cada vez). Fotos dentro del .sqwat. Restaurar reemplaza todo (con confirmación). |
| F09-02 Tema (2.9) | Fiel | Figma no dibuja cada pantalla en claro: se derivan de `semantic.light`. En claro, Volt → Moss. Splash, tarjeta de logro y sello W mantienen colores de marca. |

## Huecos que quedan (para decidir)
- Entrenos abre en "Rutinas" (desde la 1.13), pero 05_navegacion_flujos.md dice que la raíz es F03-06 "Mi semana". No es una regresión de la Fase 2; se deja así hasta que Miller decida.
- Avisos exactos: en Android 14 el permiso de alarma exacta viene apagado → el recordatorio puede llegar unos minutos tarde. Si no abres la app en 7 días, dejan de programarse.
- En horas de silencio el recordatorio se mueve a las 07:00; la racha se omite; el descanso no respeta el silencio.
- ColorOS/MIUI pueden ocultar el progreso o el color de la notificación del descanso.
- Tema claro: algunas tarjetas de marca (racha en Volt) quedan con texto claro sobre Volt; legible pero no revisado en Figma.
