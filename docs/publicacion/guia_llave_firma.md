# Guía: llave de firma para publicar (para Miller)

> **Importante:** no se ha creado ninguna llave. Hasta que decidas, todas las compilaciones se firman con la llave **debug** (instalable, pero Play no la acepta). Nada de esto se ha ejecutado.

## Conceptos
- **Llave de la app (app signing key):** con Play App Signing la genera y guarda Google. Es la que ven los usuarios.
- **Llave de subida (upload key):** la creas tú y firma los AAB que subes. Si la pierdes, Google puede restablecerla (con la de la app no se podría).

## Pasos cuando decidas publicar
1. Crear la llave (en tu PC, **fuera** del repositorio):
   ```powershell
   keytool -genkeypair -v -keystore C:\Users\Dell\llaves\sqwat-upload.jks `
     -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
   Elige una contraseña fuerte y guárdala en tu gestor de contraseñas.
2. Crear `android/key.properties` (ya está en `.gitignore`, **no** se sube):
   ```properties
   storeFile=C:/Users/Dell/llaves/sqwat-upload.jks
   storePassword=********
   keyAlias=upload
   keyPassword=********
   ```
3. Compilar: `flutter build appbundle --release` → `build/app/outputs/bundle/release/app-release.aab`.
   `build.gradle.kts` detecta `key.properties` y firma con ella automáticamente.
4. Verificar: `keytool -printcert -jarfile app-release.aab` (debe mostrar tu alias `upload`).
5. En Play Console → Configuración → Integridad de la app: aceptar Play App Signing y subir el AAB.

## Copias de la llave
- Guarda el `.jks` en **dos** sitios privados (p. ej. USB cifrado + gestor de contraseñas con adjuntos). Nunca en git, Drive compartido ni chats.

## Qué pasa con las instalaciones actuales
Las APK actuales están firmadas con la llave debug. La versión de Play tendrá otra firma, así que Android **no** podrá actualizar encima: habrá que exportar la copia de seguridad, desinstalar, instalar desde Play e importar.
