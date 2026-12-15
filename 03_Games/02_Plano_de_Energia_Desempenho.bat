@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title GAMES - Plano de energia de alto desempenho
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
echo   GAMES - Plano de energia de alto desempenho
echo ============================================================
echo.
echo  Escolha o plano de energia:
echo.
echo    [1] Alto desempenho
echo    [2] Desempenho máximo (Ultimate) - melhor para desktops
echo    [3] Equilibrado (padrão do Windows)
echo    [0] Cancelar
echo.
echo  Em notebooks, os planos de desempenho aumentam o consumo de bateria.
echo.
choice /c 1230 /n /m "Opção: "
if errorlevel 4 goto :fim
if errorlevel 3 goto :equilibrado
if errorlevel 2 goto :ultimate
call :ativar 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
goto :mostrar
:ultimate
call :ativar e9a42b02-d5df-448d-aa00-03f14749eb61
goto :mostrar
:equilibrado
call :ativar 381b4222-f694-41f0-9685-ff5bb260df2e
:mostrar
echo.
echo  Plano de energia ativo agora:
powercfg /getactivescheme

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

:ativar
rem %1 = GUID do plano. Se o plano não existir neste PC, cria uma cópia dele.
powercfg /setactive %1 >nul 2>&1
if not errorlevel 1 goto :eof
echo  O plano não existe neste PC. Criando...
powershell -NoProfile -Command "$o = (powercfg -duplicatescheme %1 | Out-String); if ($o -match '([0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12})') { powercfg /setactive $Matches[1] }"
goto :eof
