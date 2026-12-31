@echo off
rem Installe l'ecran de veille dans le dossier de Windows : il reste alors toujours propose dans la liste.
rem Windows demande une autorisation, pour la copie seulement.
setlocal
set "NOM=Tuyaux 3D.scr"
set "SOURCE=%~dp0%NOM%"
set "CIBLE=%WINDIR%\System32\%NOM%"
set "MOI=%~f0"
if /i "%~1"=="copier" goto copier

if not exist "%SOURCE%" (echo Fichier introuvable a cote de ce programme : %NOM% & pause & exit /b 1)
powershell -NoProfile -Command "try { Start-Process -FilePath $env:MOI -ArgumentList copier -Verb RunAs -Wait -WindowStyle Hidden } catch { exit 1 }"
fc /b "%SOURCE%" "%CIBLE%" >nul 2>&1
if errorlevel 1 (echo L'ecran de veille n'a pas ete copie : autorisation refusee, ou ecran de veille en cours. & pause & exit /b 1)
rem Le choisit et ouvre la fenetre des ecrans de veille de Windows ; il reste a cliquer sur OK.
start "" rundll32.exe desk.cpl,InstallScreenSaver %CIBLE%
exit /b 0

:copier
copy /y "%SOURCE%" "%CIBLE%" >nul
exit /b %errorlevel%

