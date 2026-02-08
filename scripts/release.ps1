param(
  [Parameter(Mandatory=$true)][string]$Owner,
  [Parameter(Mandatory=$true)][string]$Repo,
  [Parameter(Mandatory=$true)][string]$Tag,
  [Parameter(Mandatory=$true)][string]$Token,
  [string]$UpdaterToken = "",
  [string]$ApkPath = ""
)

$ErrorActionPreference = "Stop"

$headers = @{
  Authorization = "token $Token"
  Accept = "application/vnd.github+json"
  "X-GitHub-Api-Version" = "2022-11-28"
}

if (-not $ApkPath) {
  if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    throw "Flutter not found in PATH. Install Flutter or pass -ApkPath"
  }

  flutter pub get

  if ($UpdaterToken) {
    flutter build apk --release --dart-define=GITHUB_TOKEN=$UpdaterToken
  } else {
    flutter build apk --release
  }

  $defaultPath = "build\app\outputs\flutter-apk\app-release.apk"
  if (-not (Test-Path $defaultPath)) {
    throw "APK not found at $defaultPath"
  }

  $renamed = "build\app\outputs\flutter-apk\urbex-release.apk"
  Copy-Item $defaultPath $renamed -Force
  $ApkPath = $renamed
}

$releaseUrl = "https://api.github.com/repos/$Owner/$Repo/releases"
$body = @{
  tag_name = $Tag
  name = $Tag
  draft = $false
  prerelease = $false
} | ConvertTo-Json

try {
  $release = Invoke-RestMethod -Method Post -Uri $releaseUrl -Headers $headers -Body $body
} catch {
  # If release exists, fetch it by tag
  $existing = Invoke-RestMethod -Method Get -Uri "https://api.github.com/repos/$Owner/$Repo/releases/tags/$Tag" -Headers $headers
  $release = $existing
}

$uploadUrl = $release.upload_url -replace "\{\?name,label\}", "?name=urbex-release.apk"

Invoke-RestMethod -Method Post -Uri $uploadUrl -Headers (@{
  Authorization = "token $Token"
  Accept = "application/vnd.github+json"
  "Content-Type" = "application/vnd.android.package-archive"
}) -InFile $ApkPath

Write-Host "Release ready: $Tag" -ForegroundColor Green
