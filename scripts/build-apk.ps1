# Compila l'APK release (signada amb la clau de les de debug d'abans, XoriguerAPKs/plantilla/llancament.py) amb el JDK i l'SDK de ~/android-tools (no cal tenir-los al PATH).
$ErrorActionPreference = 'Stop'
$tools = Join-Path $HOME 'android-tools'
# Capacitor 8 demana JDK 21: el de ~/android-tools (el JAVA_HOME del sistema és 17)
$env:JAVA_HOME = Join-Path $tools 'jdk'
if (-not $env:ANDROID_HOME) { $env:ANDROID_HOME = Join-Path $tools 'sdk' }
$env:ANDROID_SDK_ROOT = $env:ANDROID_HOME

$android = Join-Path $PSScriptRoot '..\android'
# Gradle llegeix l'SDK de local.properties (barres invertides escapades)
"sdk.dir=$($env:ANDROID_HOME -replace '\\','\\')" | Set-Content -Encoding ascii (Join-Path $android 'local.properties')

# release: no debuggable, sense depuracio del WebView, copia de seguretat nomes xifrada; mateixa clau (s'instal·la per sobre)
$out = Join-Path $PSScriptRoot '..\Xoriguer.apk'
python -I (Join-Path $PSScriptRoot '..\..\XoriguerAPKs\plantilla\llancament.py') (Resolve-Path $android).Path --compila $out
if ($LASTEXITCODE -ne 0) { throw "llancament.py ha fallat ($LASTEXITCODE)" }
Write-Host "APK: $((Resolve-Path $out).Path)"
