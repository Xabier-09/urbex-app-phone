# Urbex App Android

Aplicación Flutter desarrollada exclusivamente para Android. El código de la app está en `lib/`, la configuración nativa en `android/` y las migraciones de Supabase en `supabase/`.

## Requisitos

- Flutter stable
- Android SDK y un dispositivo o emulador Android

## Desarrollo

Instala las dependencias:

```powershell
flutter pub get
```

Ejecuta la app indicando la configuración de Supabase:

```powershell
flutter run --dart-define=SUPABASE_URL=YOUR_SUPABASE_URL --dart-define=SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
```

## Supabase

El seguimiento requiere que [`20261225233000_social_following.sql`](supabase/migrations/20261225233000_social_following.sql) esté aplicado en el mismo proyecto Supabase configurado con `SUPABASE_URL`. GitHub Actions compila la app, pero no ejecuta migraciones. Si todavía no la has aplicado, ejecútala desde el SQL Editor del panel de Supabase.

## Comprobaciones

```powershell
flutter analyze
flutter test
```

Para publicar una nueva versión de Android, consulta [RELEASES.md](RELEASES.md).
