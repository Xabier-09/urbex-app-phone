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

El seguimiento requiere que las migraciones [`20261225233000_social_following.sql`](supabase/migrations/20261225233000_social_following.sql), [`20261226114850_grant_follow_select_for_upsert.sql`](supabase/migrations/20261226114850_grant_follow_select_for_upsert.sql) y [`20261226130500_follow_rpc_auth_user.sql`](supabase/migrations/20261226130500_follow_rpc_auth_user.sql) estén aplicadas en el mismo proyecto configurado con `SUPABASE_URL`. La última realiza las altas y bajas mediante una función que obtiene la identidad autenticada en el servidor; la tabla mantiene RLS activa y no tiene política de lectura. GitHub Actions compila la app, pero no ejecuta migraciones.

## Comprobaciones

```powershell
flutter analyze
flutter test
```

Para publicar una nueva versión de Android, consulta [RELEASES.md](RELEASES.md).
