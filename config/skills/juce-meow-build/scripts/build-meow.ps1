param(
    [string[]]$Plugins = @("MeowEq", "MeowComp", "MeowSpectrum", "MeowLimiter", "MeowClipper", "MeowDeEsser", "MeowGate"),
    [switch]$Resave,
    [switch]$IncludeStandalone
)

$ErrorActionPreference = "Stop"

$root     = "C:\Users\brazi\Documents\vstmoijuce"
$projucer = "C:\Users\brazi\Documents\JUCE 2\JUCE\Projucer.exe"
$msbuild  = "C:\Program Files\Microsoft Visual Studio\18\Community\MSBuild\Current\Bin\amd64\MSBuild.exe"

$resolvedPlugins = @()
foreach ($p in $Plugins) {
    foreach ($part in ($p -split ",")) {
        $trimmed = $part.Trim()
        if ($trimmed) { $resolvedPlugins += $trimmed }
    }
}

foreach ($name in $resolvedPlugins) {
    $pluginDir = Join-Path $root $name
    $jucerFile = Join-Path $pluginDir "$name.jucer"
    $vsDir     = Join-Path $pluginDir "Builds\VisualStudio2026"

    if (-not (Test-Path $jucerFile)) {
        Write-Error "Fichier .jucer introuvable : $jucerFile"
        exit 1
    }

    if ($Resave -or -not (Test-Path $vsDir)) {
        Write-Host "=== PROJUCER RESAVE : $name ===" -ForegroundColor Cyan
        $proc = Start-Process -FilePath $projucer -ArgumentList "--resave", $jucerFile -Wait -PassThru -NoNewWindow
        if ($proc.ExitCode -ne 0) {
            Write-Error "Projucer a echoue pour $name (code $($proc.ExitCode))"
            exit $proc.ExitCode
        }
    }

    Write-Host "=== BUILD SHARED CODE : $name ===" -ForegroundColor Cyan
    & $msbuild "$vsDir\${name}_SharedCode.vcxproj" /p:Configuration=Release /p:Platform=x64 /m:4 /v:minimal
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    $helperProj = "$vsDir\${name}_VST3ManifestHelper.vcxproj"
    $helperExe  = "$vsDir\Win32\Release\VST3 Manifest Helper\juce_vst3_helper.exe"
    if ((Test-Path $helperProj) -and -not (Test-Path $helperExe)) {
        Write-Host "=== BUILD VST3 MANIFEST HELPER : $name ===" -ForegroundColor Cyan
        & $msbuild $helperProj /p:Configuration=Release /p:Platform=Win32 /m:4 /v:minimal
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }

    Write-Host "=== BUILD VST3 : $name ===" -ForegroundColor Cyan
    & $msbuild "$vsDir\${name}_VST3.vcxproj" /p:Configuration=Release /p:Platform=x64 /m:4 /v:minimal
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    if ($IncludeStandalone) {
        Write-Host "=== BUILD STANDALONE : $name ===" -ForegroundColor Cyan
        & $msbuild "$vsDir\${name}_StandalonePlugin.vcxproj" /p:Configuration=Release /p:Platform=x64 /m:4 /v:minimal
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }

    $vstBin  = "$vsDir\x64\Release\VST3\$name.vst3\Contents\x86_64-win\$name.vst3"
    $modInfo = "$vsDir\x64\Release\VST3\$name.vst3\Contents\Resources\moduleinfo.json"
    if (-not (Test-Path $vstBin) -or -not (Test-Path $modInfo)) {
        Write-Error "Verification VST3 echouee pour $name (binaire ou moduleinfo.json manquant)"
        exit 1
    }
    $fi = Get-Item $vstBin
    Write-Host "[OK] $name.vst3 ($([math]::Round($fi.Length / 1MB, 2)) MB, $($fi.LastWriteTime))" -ForegroundColor Green
}

Write-Host "=== TOUS LES BUILDS MEOW SONT TERMINES AVEC SUCCES ===" -ForegroundColor Green
