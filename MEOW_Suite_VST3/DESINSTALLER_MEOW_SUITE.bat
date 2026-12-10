@echo off
setlocal
title Desinstallation - SUITE MEOW VST3
echo ============================================================
echo   Desinstallation de la SUITE MEOW - 7 Plugins VST3
echo ============================================================
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo Demande des droits Administrateur...
    set "MEOW_BAT=%~f0"
    powershell -NoProfile -Command "Start-Process -FilePath $env:MEOW_BAT -Verb RunAs -ErrorAction Stop" >nul 2>&1
    if not errorlevel 1 exit /b 0
    echo.
    echo [ERREUR] Ce script doit etre lance en tant qu administrateur !
    echo Fais un CLIC DROIT sur DESINSTALLER_MEOW_SUITE.bat puis "Executer en tant qu administrateur".
    echo.
    pause
    exit /b 1
)

set "VST3_DST=C:\Program Files\Common Files\VST3"
echo Suppression des plugins MEOW dans %VST3_DST%...
echo.

if exist "%VST3_DST%\MeowEq.vst3" rmdir "%VST3_DST%\MeowEq.vst3" 2>nul
if exist "%VST3_DST%\MeowEq.vst3" rmdir /s /q "%VST3_DST%\MeowEq.vst3" 2>nul
if exist "%VST3_DST%\MeowComp.vst3" rmdir "%VST3_DST%\MeowComp.vst3" 2>nul
if exist "%VST3_DST%\MeowComp.vst3" rmdir /s /q "%VST3_DST%\MeowComp.vst3" 2>nul
if exist "%VST3_DST%\MeowSpectrum.vst3" rmdir "%VST3_DST%\MeowSpectrum.vst3" 2>nul
if exist "%VST3_DST%\MeowSpectrum.vst3" rmdir /s /q "%VST3_DST%\MeowSpectrum.vst3" 2>nul
if exist "%VST3_DST%\MeowLimiter.vst3" rmdir "%VST3_DST%\MeowLimiter.vst3" 2>nul
if exist "%VST3_DST%\MeowLimiter.vst3" rmdir /s /q "%VST3_DST%\MeowLimiter.vst3" 2>nul
if exist "%VST3_DST%\MeowClipper.vst3" rmdir "%VST3_DST%\MeowClipper.vst3" 2>nul
if exist "%VST3_DST%\MeowClipper.vst3" rmdir /s /q "%VST3_DST%\MeowClipper.vst3" 2>nul
if exist "%VST3_DST%\MeowDeEsser.vst3" rmdir "%VST3_DST%\MeowDeEsser.vst3" 2>nul
if exist "%VST3_DST%\MeowDeEsser.vst3" rmdir /s /q "%VST3_DST%\MeowDeEsser.vst3" 2>nul
if exist "%VST3_DST%\MeowGate.vst3" rmdir "%VST3_DST%\MeowGate.vst3" 2>nul
if exist "%VST3_DST%\MeowGate.vst3" rmdir /s /q "%VST3_DST%\MeowGate.vst3" 2>nul

if not exist "%VST3_DST%\MeowEq.vst3" (echo   [SUPPRIME] MeowEq.vst3) else (echo   [ERREUR] MeowEq.vst3 encore present - ferme ton DAW)
if not exist "%VST3_DST%\MeowComp.vst3" (echo   [SUPPRIME] MeowComp.vst3) else (echo   [ERREUR] MeowComp.vst3 encore present - ferme ton DAW)
if not exist "%VST3_DST%\MeowSpectrum.vst3" (echo   [SUPPRIME] MeowSpectrum.vst3) else (echo   [ERREUR] MeowSpectrum.vst3 encore present - ferme ton DAW)
if not exist "%VST3_DST%\MeowLimiter.vst3" (echo   [SUPPRIME] MeowLimiter.vst3) else (echo   [ERREUR] MeowLimiter.vst3 encore present - ferme ton DAW)
if not exist "%VST3_DST%\MeowClipper.vst3" (echo   [SUPPRIME] MeowClipper.vst3) else (echo   [ERREUR] MeowClipper.vst3 encore present - ferme ton DAW)
if not exist "%VST3_DST%\MeowDeEsser.vst3" (echo   [SUPPRIME] MeowDeEsser.vst3) else (echo   [ERREUR] MeowDeEsser.vst3 encore present - ferme ton DAW)
if not exist "%VST3_DST%\MeowGate.vst3" (echo   [SUPPRIME] MeowGate.vst3) else (echo   [ERREUR] MeowGate.vst3 encore present - ferme ton DAW)
echo.
echo Desinstallation terminee.
echo ============================================================
pause