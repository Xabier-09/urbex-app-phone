param(
    [ValidateSet("patch", "minor", "major")]
    [string]$Bump = "patch",

    [int]$MinBuildNumber = 0,
    [string]$SupabaseUrl = $env:SUPABASE_URL,
    [string]$SupabaseAnonKey = $env:SUPABASE_ANON_KEY,
    [switch]$SkipBuild,
    [switch]$SkipPush,
    [switch]$RequireClean
)

$ErrorActionPreference = "Stop"

function Fail($Message) {
    Write-Error $Message
    exit 1
}

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $repoRoot

function Read-DotEnvValue($Name) {
    $envPath = Join-Path $repoRoot ".env"
    if (-not (Test-Path $envPath)) {
        return $null
    }

    $line = Get-Content -Path $envPath | Where-Object { $_ -match "^\s*$Name\s*=" } | Select-Object -First 1
    if (-not $line) {
        return $null
    }

    return ($line -replace "^\s*$Name\s*=\s*", "").Trim().Trim('"').Trim("'")
}

function Resolve-FlutterCommand {
    $pathFlutter = Get-Command flutter -ErrorAction SilentlyContinue
    if ($pathFlutter) {
        return $pathFlutter.Source
    }

    $localPropertiesPath = Join-Path $repoRoot "android\local.properties"
    if (Test-Path $localPropertiesPath) {
        $flutterSdkLine = Get-Content -Path $localPropertiesPath | Where-Object { $_ -match "^\s*flutter\.sdk\s*=" } | Select-Object -First 1
        if ($flutterSdkLine) {
            $flutterSdk = ($flutterSdkLine -replace "^\s*flutter\.sdk\s*=\s*", "").Trim()
            $flutterBat = Join-Path $flutterSdk "bin\flutter.bat"
            if (Test-Path $flutterBat) {
                return $flutterBat
            }
        }
    }

    return $null
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Fail "No encuentro 'git' en PATH."
}

$flutterCommand = $null
if (-not $SkipBuild) {
    $flutterCommand = Resolve-FlutterCommand
    if (-not $flutterCommand) {
        Fail "No encuentro 'flutter' en PATH ni en android\local.properties."
    }
}

if ([string]::IsNullOrWhiteSpace($SupabaseUrl)) {
    $SupabaseUrl = Read-DotEnvValue "SUPABASE_URL"
}

if ([string]::IsNullOrWhiteSpace($SupabaseAnonKey)) {
    $SupabaseAnonKey = Read-DotEnvValue "SUPABASE_ANON_KEY"
}

if (-not $SkipBuild -and ([string]::IsNullOrWhiteSpace($SupabaseUrl) -or [string]::IsNullOrWhiteSpace($SupabaseAnonKey))) {
    Fail "Faltan SUPABASE_URL y SUPABASE_ANON_KEY. Define variables de entorno, crea .env o pasalas con -SupabaseUrl y -SupabaseAnonKey."
}

$pubspecPath = Join-Path $repoRoot "pubspec.yaml"
$pubspec = Get-Content -Path $pubspecPath -Raw

if ($pubspec -notmatch "(?m)^version:\s*(\d+)\.(\d+)\.(\d+)\+(\d+)\s*$") {
    Fail "No he podido leer la version en pubspec.yaml. Usa el formato: version: X.Y.Z+N"
}

$major = [int]$Matches[1]
$minor = [int]$Matches[2]
$patch = [int]$Matches[3]
$build = [int]$Matches[4]
$oldVersion = "$major.$minor.$patch+$build"

switch ($Bump) {
    "major" {
        $major += 1
        $minor = 0
        $patch = 0
    }
    "minor" {
        $minor += 1
        $patch = 0
    }
    default {
        $patch += 1
    }
}

$build += 1
if ($MinBuildNumber -gt 0 -and $build -lt $MinBuildNumber) {
    $build = $MinBuildNumber
}
$versionName = "$major.$minor.$patch"
$newVersion = "$versionName+$build"
$tagName = "v$versionName"

if ($RequireClean) {
    $dirty = git status --porcelain
    if ($dirty) {
        Fail "Hay cambios sin commit. Haz commit de tus cambios primero o ejecuta sin -RequireClean para incluirlos en el commit de release."
    }
}

$existingTag = git rev-parse -q --verify "refs/tags/$tagName" 2>$null
if ($existingTag) {
    Fail "El tag $tagName ya existe. Usa otro bump o borra el tag si fue un error."
}

$updatedPubspec = $pubspec -replace "(?m)^version:\s*\d+\.\d+\.\d+\+\d+\s*$", "version: $newVersion"
Set-Content -Path $pubspecPath -Value $updatedPubspec -NoNewline

Write-Host "Version: $oldVersion -> $newVersion"

if (-not $SkipBuild) {
    & $flutterCommand pub get
    & $flutterCommand build apk --release --dart-define="SUPABASE_URL=$SupabaseUrl" --dart-define="SUPABASE_ANON_KEY=$SupabaseAnonKey"
}

git add -A
git commit -m "chore: release $tagName"
git tag -a $tagName -m "Release $tagName"

if (-not $SkipPush) {
    git push origin HEAD
    git push origin $tagName
    Write-Host "Release enviada. GitHub Actions publicara el APK en: https://github.com/Xabier-09/urbex-app-phone/actions"
}
else {
    Write-Host "Release preparada localmente. Ejecuta: git push origin HEAD; git push origin $tagName"
}
