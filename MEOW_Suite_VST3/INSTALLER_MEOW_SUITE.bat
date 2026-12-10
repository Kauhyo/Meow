@echo off
setlocal
title Installation - SUITE MEOW VST3 (7 Plugins)
echo ============================================================
echo   Installation de la SUITE MEOW - 7 Plugins VST3 (64-bit)
echo   - MEOW EQ
echo   - MEOW COMP
echo   - MEOW SPECTRUM
echo   - MEOW LIMITER
echo   - MEOW CLIPPER
echo   - MEOW DE-ESSER
echo   - MEOW GATE
echo ============================================================
echo.

if not exist "%~dp0VST3\MeowEq.vst3\Contents\x86_64-win\MeowEq.vst3" (
    echo [ERREUR] Le dossier "VST3" est introuvable a cote de ce script !
    echo Verifie que tu as bien copie ou extrait TOUT le dossier MEOW_Suite_VST3
    echo avant de lancer INSTALLER_MEOW_SUITE.bat.
    echo.
    pause
    exit /b 1
)

net session >nul 2>&1
if errorlevel 1 (
    echo Demande des droits Administrateur pour installer dans Program Files...
    set "MEOW_BAT=%~f0"
    powershell -NoProfile -Command "Start-Process -FilePath $env:MEOW_BAT -Verb RunAs -ErrorAction Stop" >nul 2>&1
    if not errorlevel 1 exit /b 0
    echo.
    echo [ERREUR] Ce script doit etre lance en tant qu administrateur !
    echo Fais un CLIC DROIT sur INSTALLER_MEOW_SUITE.bat puis "Executer en tant qu administrateur".
    echo.
    pause
    exit /b 1
)

echo [1/2] Installation des prerequis Microsoft Visual C++ Runtime x64...
if exist "%~dp0Prerequis\vc_redist.x64.exe" (
    "%~dp0Prerequis\vc_redist.x64.exe" /install /quiet /norestart
    if errorlevel 3011 (
        echo       [INFO] Fin VC++ Runtime - poursuite de l installation...
    ) else if errorlevel 3010 (
        echo       [OK] Visual C++ Runtime installe - redemarrage PC conseille si besoin.
    ) else if errorlevel 1639 (
        echo       [INFO] Fin VC++ Runtime - poursuite de l installation...
    ) else if errorlevel 1638 (
        echo       [OK] Version plus recente de Visual C++ Runtime deja installee.
    ) else if errorlevel 1 (
        echo       [INFO] Visual C++ Runtime deja present - poursuite de l installation...
    ) else (
        echo       [OK] Visual C++ Runtime installe avec succes.
    )
) else (
    echo       [INFO] Prerequis\vc_redist.x64.exe absent - etape ignoree.
)
echo.

set "VST3_DST=C:\Program Files\Common Files\VST3"
if not exist "%VST3_DST%" mkdir "%VST3_DST%"

echo [2/2] Copie des 7 plugins dans %VST3_DST%...
echo.

echo   1/7 - MEOW EQ...
if exist "%VST3_DST%\MeowEq.vst3" rmdir "%VST3_DST%\MeowEq.vst3" 2>nul
if exist "%VST3_DST%\MeowEq.vst3" rmdir /s /q "%VST3_DST%\MeowEq.vst3" 2>nul
xcopy "%~dp0VST3\MeowEq.vst3" "%VST3_DST%\MeowEq.vst3" /E /I /Y /Q >nul
if errorlevel 1 echo         [ATTENTION] Erreur copie MeowEq.vst3 - ferme ton DAW et relance !

echo   2/7 - MEOW COMP...
if exist "%VST3_DST%\MeowComp.vst3" rmdir "%VST3_DST%\MeowComp.vst3" 2>nul
if exist "%VST3_DST%\MeowComp.vst3" rmdir /s /q "%VST3_DST%\MeowComp.vst3" 2>nul
xcopy "%~dp0VST3\MeowComp.vst3" "%VST3_DST%\MeowComp.vst3" /E /I /Y /Q >nul
if errorlevel 1 echo         [ATTENTION] Erreur copie MeowComp.vst3 - ferme ton DAW et relance !

echo   3/7 - MEOW SPECTRUM...
if exist "%VST3_DST%\MeowSpectrum.vst3" rmdir "%VST3_DST%\MeowSpectrum.vst3" 2>nul
if exist "%VST3_DST%\MeowSpectrum.vst3" rmdir /s /q "%VST3_DST%\MeowSpectrum.vst3" 2>nul
xcopy "%~dp0VST3\MeowSpectrum.vst3" "%VST3_DST%\MeowSpectrum.vst3" /E /I /Y /Q >nul
if errorlevel 1 echo         [ATTENTION] Erreur copie MeowSpectrum.vst3 - ferme ton DAW et relance !

echo   4/7 - MEOW LIMITER...
if exist "%VST3_DST%\MeowLimiter.vst3" rmdir "%VST3_DST%\MeowLimiter.vst3" 2>nul
if exist "%VST3_DST%\MeowLimiter.vst3" rmdir /s /q "%VST3_DST%\MeowLimiter.vst3" 2>nul
xcopy "%~dp0VST3\MeowLimiter.vst3" "%VST3_DST%\MeowLimiter.vst3" /E /I /Y /Q >nul
if errorlevel 1 echo         [ATTENTION] Erreur copie MeowLimiter.vst3 - ferme ton DAW et relance !

echo   5/7 - MEOW CLIPPER...
if exist "%VST3_DST%\MeowClipper.vst3" rmdir "%VST3_DST%\MeowClipper.vst3" 2>nul
if exist "%VST3_DST%\MeowClipper.vst3" rmdir /s /q "%VST3_DST%\MeowClipper.vst3" 2>nul
xcopy "%~dp0VST3\MeowClipper.vst3" "%VST3_DST%\MeowClipper.vst3" /E /I /Y /Q >nul
if errorlevel 1 echo         [ATTENTION] Erreur copie MeowClipper.vst3 - ferme ton DAW et relance !

echo   6/7 - MEOW DE-ESSER...
if exist "%VST3_DST%\MeowDeEsser.vst3" rmdir "%VST3_DST%\MeowDeEsser.vst3" 2>nul
if exist "%VST3_DST%\MeowDeEsser.vst3" rmdir /s /q "%VST3_DST%\MeowDeEsser.vst3" 2>nul
xcopy "%~dp0VST3\MeowDeEsser.vst3" "%VST3_DST%\MeowDeEsser.vst3" /E /I /Y /Q >nul
if errorlevel 1 echo         [ATTENTION] Erreur copie MeowDeEsser.vst3 - ferme ton DAW et relance !

echo   7/7 - MEOW GATE...
if exist "%VST3_DST%\MeowGate.vst3" rmdir "%VST3_DST%\MeowGate.vst3" 2>nul
if exist "%VST3_DST%\MeowGate.vst3" rmdir /s /q "%VST3_DST%\MeowGate.vst3" 2>nul
xcopy "%~dp0VST3\MeowGate.vst3" "%VST3_DST%\MeowGate.vst3" /E /I /Y /Q >nul
if errorlevel 1 echo         [ATTENTION] Erreur copie MeowGate.vst3 - ferme ton DAW et relance !

echo.
echo ============================================================
echo   Verification dans %VST3_DST% :
echo ============================================================
set "ALL_OK=1"
if exist "%VST3_DST%\MeowEq.vst3\Contents\x86_64-win\MeowEq.vst3" (
    echo   [OK]     MEOW EQ       - MeowEq.vst3
) else (
    echo   [ERREUR] MEOW EQ manquant !
    set "ALL_OK=0"
)
if exist "%VST3_DST%\MeowComp.vst3\Contents\x86_64-win\MeowComp.vst3" (
    echo   [OK]     MEOW COMP     - MeowComp.vst3
) else (
    echo   [ERREUR] MEOW COMP manquant !
    set "ALL_OK=0"
)
if exist "%VST3_DST%\MeowSpectrum.vst3\Contents\x86_64-win\MeowSpectrum.vst3" (
    echo   [OK]     MEOW SPECTRUM - MeowSpectrum.vst3
) else (
    echo   [ERREUR] MEOW SPECTRUM manquant !
    set "ALL_OK=0"
)
if exist "%VST3_DST%\MeowLimiter.vst3\Contents\x86_64-win\MeowLimiter.vst3" (
    echo   [OK]     MEOW LIMITER  - MeowLimiter.vst3
) else (
    echo   [ERREUR] MEOW LIMITER manquant !
    set "ALL_OK=0"
)
if exist "%VST3_DST%\MeowClipper.vst3\Contents\x86_64-win\MeowClipper.vst3" (
    echo   [OK]     MEOW CLIPPER  - MeowClipper.vst3
) else (
    echo   [ERREUR] MEOW CLIPPER manquant !
    set "ALL_OK=0"
)
if exist "%VST3_DST%\MeowDeEsser.vst3\Contents\x86_64-win\MeowDeEsser.vst3" (
    echo   [OK]     MEOW DE-ESSER - MeowDeEsser.vst3
) else (
    echo   [ERREUR] MEOW DE-ESSER manquant !
    set "ALL_OK=0"
)
if exist "%VST3_DST%\MeowGate.vst3\Contents\x86_64-win\MeowGate.vst3" (
    echo   [OK]     MEOW GATE     - MeowGate.vst3
) else (
    echo   [ERREUR] MEOW GATE manquant !
    set "ALL_OK=0"
)
echo.
if "%ALL_OK%"=="1" (
    echo Installation terminee avec succes !
    echo Ouvre FL Studio ou ton DAW ^> Manage Plugins ^> Find installed plugins.
) else (
    echo Certains plugins n ont pas pu etre installes.
    echo Ferme FL Studio / ton DAW puis relance ce script.
)
echo ============================================================
pause