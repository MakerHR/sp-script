@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title SISTEMA - Reparar arquivos do Windows (DISM + SFC)
fltmc >nul 2>&1
if %errorlevel% neq 0 goto :pedir_admin
goto :inicio

:pedir_admin
echo.
echo  Este script precisa de permissão de Administrador.
echo  Confirme a janela do Windows que vai aparecer...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs -Wait -ErrorAction Stop"
if errorlevel 1 goto :sem_permissao
exit /b

:sem_permissao
echo.
echo  Permissão de administrador não concedida. Nada foi alterado.
pause
exit /b

:inicio
cd /d "%~dp0"
cls
echo ============================================================
echo   SISTEMA - Reparar arquivos do Windows (DISM + SFC)
echo ============================================================
echo.
echo  Repara arquivos corrompidos do Windows (travamentos, telas azuis,
echo  recursos que não abrem). Pode demorar de 10 a 30 minutos.
echo  Não feche esta janela. O DISM precisa de conexão com a Internet.
echo.
echo [1/2] DISM - reparando a imagem do Windows...
DISM /Online /Cleanup-Image /RestoreHealth
echo.
echo [2/2] SFC - verificando e reparando arquivos do sistema...
sfc /scannow
echo.
echo  Concluído. Se o SFC informou que reparou arquivos, reinicie o computador.
echo  Detalhes em: %SystemRoot%\Logs\CBS\CBS.log

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b
