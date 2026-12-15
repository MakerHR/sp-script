@echo off
setlocal DisableDelayedExpansion
chcp 65001 >nul
title APPS - Registrar Fotos ou Calculadora
set "AQUI=%~dp0"
fltmc >nul 2>&1
if errorlevel 1 goto :executar
echo.
echo  ATENÇÃO: você está executando como Administrador.
echo  Este script corrige o PERFIL DO USUÁRIO atual. Se o Administrador for
echo  outra conta, ele agirá no perfil errado. Prefira abrir SEM "Executar
echo  como administrador".
echo.
choice /c SN /n /m "Continuar mesmo assim? [S/N] "
if errorlevel 2 exit /b
:executar
cls
echo ============================================================
echo   APPS - Registrar Fotos ou Calculadora
echo ============================================================
echo.
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%AQUI%06_Registrar_Fotos_ou_Calculadora.ps1"
echo.
echo ------------------------------------------------------------
pause
exit /b
