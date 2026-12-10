param(
    [Parameter(Mandatory = $true)][string]$Plugins,
    [switch]$Resave
)

# Verrou inter-processus : garantit qu'un seul MSBuild tourne a la fois
# (plusieurs MSBuild en parallele => error C1090 / saturation mspdbsrv.exe).
$mutex = New-Object System.Threading.Mutex($false, "MeowMsBuildLock")
Write-Host "=== Attente du verrou de build MEOW ($Plugins) ===" -ForegroundColor Yellow
try {
    $null = $mutex.WaitOne()
} catch [System.Threading.AbandonedMutexException] {
    # Un build precedent a ete tue : on recupere proprement le verrou
}

$code = 1
try {
    Write-Host "=== Verrou acquis : build de $Plugins ===" -ForegroundColor Cyan
    $script = Join-Path $PSScriptRoot "build-meow.ps1"
    if ($Resave) {
        & powershell -ExecutionPolicy Bypass -File $script -Plugins $Plugins -Resave
    } else {
        & powershell -ExecutionPolicy Bypass -File $script -Plugins $Plugins
    }
    $code = $LASTEXITCODE
} finally {
    $mutex.ReleaseMutex()
    $mutex.Dispose()
}
exit $code
