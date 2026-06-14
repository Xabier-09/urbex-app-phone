param(
    [Parameter(Mandatory = $true)]
    [string]$KeystorePath,

    [Parameter(Mandatory = $true)]
    [string]$KeyAlias,

    [switch]$WriteLocalKeyProperties
)

$ErrorActionPreference = "Stop"

function Fail($Message) {
    Write-Error $Message
    exit 1
}

function ConvertFrom-SecureStringToPlainText($SecureString) {
    $ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($SecureString)
    try {
        [Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr)
    }
    finally {
        [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr)
    }
}

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $repoRoot

$resolvedKeystore = Resolve-Path $KeystorePath -ErrorAction SilentlyContinue
if (-not $resolvedKeystore) {
    Fail "No existe la keystore: $KeystorePath"
}

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Fail "No encuentro GitHub CLI ('gh'). Instala GitHub CLI, ejecuta 'gh auth login', y vuelve a lanzar este script."
}

$authStatus = gh auth status 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host $authStatus
    Fail "GitHub CLI no esta autenticado. Ejecuta: gh auth login"
}

$storePasswordSecure = Read-Host "Keystore password" -AsSecureString
$keyPasswordSecure = Read-Host "Key password" -AsSecureString

$storePassword = ConvertFrom-SecureStringToPlainText $storePasswordSecure
$keyPassword = ConvertFrom-SecureStringToPlainText $keyPasswordSecure
$keystoreBase64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes($resolvedKeystore.Path))

Write-Host "Subiendo secretos a GitHub..."
$keystoreBase64 | gh secret set ANDROID_KEYSTORE_BASE64
$storePassword | gh secret set KEYSTORE_PASSWORD
$KeyAlias | gh secret set KEY_ALIAS
$keyPassword | gh secret set KEY_PASSWORD

if ($WriteLocalKeyProperties) {
    $localKeyPropertiesPath = Join-Path $repoRoot "android\key.properties"
    $localKeystorePath = $resolvedKeystore.Path.Replace("\", "\\")
    @(
        "storeFile=$localKeystorePath"
        "storePassword=$storePassword"
        "keyAlias=$KeyAlias"
        "keyPassword=$keyPassword"
    ) | Set-Content -Path $localKeyPropertiesPath -Encoding UTF8

    Write-Host "Escrito android\key.properties para builds locales. No lo subas al repo."
}

Write-Host "Secretos configurados. La siguiente release por tag se firmara con esta keystore."
