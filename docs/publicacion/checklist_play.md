# Checklist de Google Play (SQWAT 0.5.0+6)

Estado: **preparado, sin publicar**. No se ha creado ninguna llave de subida ni cuenta; la app sigue firmándose con la llave debug. Cada casilla con "Miller" requiere una decisión suya.

## 1. Cuenta y app
- [ ] (Miller) Cuenta de desarrollador de Google Play (pago único de 25 USD, verificación de identidad).
- [ ] (Miller) Crear la app en Play Console: nombre "SQWAT", idioma predeterminado español (es-419 o es-ES), app gratuita.
- [ ] (Miller) Si la cuenta es personal y nueva: prueba cerrada con al menos 12 testers durante 14 días antes de producción (requisito vigente de Google para cuentas personales nuevas; revisar en la consola).

## 2. Firma (ver `guia_llave_firma.md`)
- [ ] (Miller) Decidir cuándo crear la llave de subida (upload key). **No se ha creado.**
- [ ] Activar Play App Signing (Google guarda la llave de la app; tú solo la de subida).
- [x] `android/key.properties`, `*.jks` y `*.keystore` ya están en `.gitignore`.
- [x] `build.gradle.kts` usa la llave release solo si existe `key.properties`; si no, la debug.

## 3. Compilación
- [ ] Generar **AAB** (Play no acepta APK nuevos): `flutter build appbundle --release`.
- [x] `applicationId` = `com.miller.sqwat` (definitivo: no se puede cambiar después de publicar).
- [x] versionName 0.5.0, versionCode 6 (cada subida necesita un versionCode mayor).
- [ ] Revisar `targetSdk` contra el mínimo que exige Play en la fecha de subida (Flutter lo fija en `flutter.targetSdkVersion`).
- [x] Sin red: la app no pide `INTERNET` en release.

## 4. Ficha de la tienda (ver `ficha_play_es.md`)
- [x] Nombre (≤ 30), descripción corta (≤ 80) y completa (≤ 4000) en español.
- [x] Capturas de teléfono 1080×1920 en `capturas/` (8 imágenes; Play pide 2–8).
- [ ] (Miller) Icono 512×512 PNG y gráfico destacado 1024×500 (se pueden exportar del Figma de marca).
- [ ] (Miller) Categoría: Salud y bienestar. Etiquetas: gimnasio, fuerza.
- [ ] (Miller) Correo de contacto público.

## 5. Contenido de la app (Play Console → Política)
- [ ] Política de privacidad: publicar `politica_privacidad.md` en una URL pública (p. ej. GitHub Pages o Google Sites) y pegar la URL.
- [ ] Seguridad de los datos: **no se recopilan ni comparten datos**; todo se guarda en el teléfono. Marcar "Los datos no salen del dispositivo". Cifrado en tránsito: no aplica (no hay red).
- [ ] Clasificación de contenido (cuestionario IARC): sin violencia, sin compras, sin chat → PEGI 3 / Para todos.
- [ ] Público objetivo: mayores de 18 (o 13+); **no** dirigida a niños.
- [ ] Anuncios: No.
- [ ] Apps de salud: declarar que es una app de fitness que **no** es un dispositivo médico (el aviso de lesiones ya dice "orientativo, no sustituye a un profesional").
- [ ] Permisos sensibles:
  - `SCHEDULE_EXACT_ALARM`: justificar (fin del descanso entre series a la hora exacta) o quitarlo y usar alarmas inexactas.
  - `FOREGROUND_SERVICE_SPECIAL_USE`: Play pide declarar el uso (cuenta atrás del descanso visible en bloqueo). Preparar un vídeo corto del descanso en la pantalla de bloqueo.
  - `POST_NOTIFICATIONS`: se pide en el onboarding (paso de avisos), con opción de saltar.

## 6. Pruebas antes de subir
- [ ] Instalar el AAB vía prueba interna y repetir el checklist de Miller de `aprendizaje_fase5.md`.
- [ ] Revisar el informe previo al lanzamiento (Pre-launch report) de Play.
