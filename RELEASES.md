# Versionado y releases

La version publica de la app vive en `pubspec.yaml`:

```yaml
version: 1.0.1+2
```

Flutter usa esa linea para Android:

- `1.0.1` pasa a ser `versionName`.
- `2` pasa a ser `versionCode`.

Obtainium detecta las actualizaciones desde GitHub Releases. Cada release debe tener un tag `vX.Y.Z` que coincida con la version de `pubspec.yaml`.

## Crear una nueva release

Desde la raiz del proyecto:

```powershell
.\scripts\release.ps1
```

Por defecto hace un bump de patch. Ejemplo: `1.0.1+2` pasa a `1.0.2+3`.

El script:

1. Actualiza `pubspec.yaml`.
2. Ejecuta `flutter pub get`.
3. Compila `flutter build apk --release`.
4. Crea un commit `chore: release vX.Y.Z`.
5. Crea el tag anotado `vX.Y.Z`.
6. Hace push del commit y del tag.

Al subir el tag, GitHub Actions compila el APK/AAB y crea una Release con los archivos:

- `urbex-app-vX.Y.Z.apk`
- `urbex-app-vX.Y.Z.aab`

## Otros bumps

```powershell
.\scripts\release.ps1 -Bump minor
.\scripts\release.ps1 -Bump major
```

## Preparar sin subir

```powershell
.\scripts\release.ps1 -SkipPush
```

Luego puedes subirlo manualmente:

```powershell
git push origin HEAD
git push origin vX.Y.Z
```

## Usar solo GitHub Actions para compilar

Si esta terminal no encuentra Flutter, puedes saltarte la compilacion local y dejar que GitHub Actions cree el APK:

```powershell
.\scripts\release.ps1 -SkipBuild
```

## Forzar un versionCode minimo

Android no permite instalar una APK encima de otra si el nuevo `versionCode` es menor o igual que el instalado. Si Obtainium muestra un error como `versionCode 9 -> 4`, crea la siguiente release con un build mayor:

```powershell
.\scripts\release.ps1 -SkipBuild -MinBuildNumber 10
```

## Firma de APKs en GitHub Actions

Las releases por tag requieren una keystore fija en GitHub Secrets. Si cada APK se firma con una clave distinta, Android mostrara errores como `conflict` al intentar actualizar la app instalada.

Configura estos secretos en GitHub:

- `ANDROID_KEYSTORE_BASE64`: contenido base64 del archivo `.jks`.
- `KEYSTORE_PASSWORD`: password de la keystore.
- `KEY_ALIAS`: alias de la clave.
- `KEY_PASSWORD`: password de la clave.

Para generar el valor base64 en PowerShell:

```powershell
[Convert]::ToBase64String([IO.File]::ReadAllBytes("C:\ruta\a\release.jks"))
```

Tambien puedes configurar los secretos con el script del repo, si tienes GitHub CLI instalado y autenticado:

```powershell
gh auth login
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\configure-signing-secrets.ps1 -KeystorePath "C:\ruta\a\release.jks" -KeyAlias "tu_alias"
```

Si quieres que esa misma keystore se use tambien en builds locales:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\configure-signing-secrets.ps1 -KeystorePath "C:\ruta\a\release.jks" -KeyAlias "tu_alias" -WriteLocalKeyProperties
```

Si no tienes la keystore con la que se firmo la app ya instalada, Android no permite actualizarla. En ese caso toca desinstalar la app antigua una vez e instalar la nueva. Despues de eso, las siguientes actualizaciones funcionaran mientras uses siempre la misma keystore.

## Solo si quieres exigir arbol limpio

```powershell
.\scripts\release.ps1 -RequireClean
```

Sin `-RequireClean`, el script incluye tus cambios pendientes en el commit de release. Ese es el flujo pensado para VS Code: terminar cambios, ejecutar el script, y dejar que GitHub Actions publique la Release.
