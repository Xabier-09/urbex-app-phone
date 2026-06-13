# Configuración de Obtainium para Urbex App

Esta guía te ayuda a usar Obtainium para instalar Urbex App directamente desde GitHub.

## ¿Qué es Obtainium?

Obtainium es una aplicación de Android que permite instalar y actualizar otras aplicaciones directamente desde sus fuentes originales (GitHub, GitLab, etc.) sin necesidad de Google Play Store.

## Configuración completada ✅

### 1. obtainium.json
Se ha creado un archivo `obtainium.json` en la raíz del proyecto con:
- ID de aplicación: `com.example.urbex_app_android`
- Nombre: Urbex App
- URL de fuente: https://github.com/Xabier-09/urbex-app-phone
- Configuración automática para seguir releases

### 2. GitHub Actions
Se ha configurado un workflow que:
- Se ejecuta automáticamente cuando haces push de un tag (ej: `v1.0.0`)
- Compila la app en modo release
- Genera APK y AAB
- Publica los archivos en GitHub Releases

### 3. Versionado de Releases

Para crear un nuevo release compatible con Obtainium:

#### Paso 1: Actualiza la versión en `pubspec.yaml`
```yaml
version: 1.0.1+2  # formato: X.Y.Z+buildNumber
```

#### Paso 2: Crea un tag con la versión
```bash
git tag v1.0.1
git push origin v1.0.1
```

El workflow automáticamente:
1. Compilará la app
2. Creará un release en GitHub
3. Subirá el APK

#### Paso 3: Espera a que termine la compilación
Puedes ver el progreso en: https://github.com/Xabier-09/urbex-app-phone/actions

### 4. Instalar en Obtainium

En la app Obtainium:
1. Abre el menú
2. Selecciona "Add App"
3. Elige "GitHub"
4. Pega: `Xabier-09/urbex-app-phone`
5. O escanea este código QR con la config del repositorio

Obtainium buscará automáticamente los APKs en los releases y te notificará cuando haya actualizaciones.

## Requisitos

✅ Repositorio en GitHub (ya configurado)
✅ Actions habilitado en GitHub (por defecto)
✅ Obtainium instalado en tu teléfono

## Notas importantes

- Los tags deben comenzar con `v` (ej: `v1.0.0`)
- El archivo `obtainium.json` es leído automáticamente por Obtainium
- Asegúrate de tener una clave de firma antes de compilaciones en producción
- Los builds de debug se pueden compartir, pero se recomienda usar release builds

## Próximos pasos recomendados

1. Configura una clave de firma en `android/keystore.properties` para builds de producción
2. Actualiza el paquete de la app en `android/app/build.gradle.kts`:
   ```
   applicationId = "com.tudominio.urbexapp"
   ```
3. Personaliza el ícono y color en `obtainium.json`
4. Prueba en GitHub Actions creando tu primer release

## Recursos

- [Obtainium - GitHub](https://github.com/ImranR98/Obtainium)
- [Guía de versionado Android](https://developer.android.com/studio/publish/versioning)
- [GitHub Actions - Flutter](https://github.com/subosito/flutter-action)
