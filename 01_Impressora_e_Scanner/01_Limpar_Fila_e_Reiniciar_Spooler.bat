@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title IMPRESSORA - Limpar fila e reiniciar o spooler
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
echo   IMPRESSORA - Limpar fila e reiniciar o spooler
echo ============================================================
echo.
echo  Resolve: impressão travada, documento preso na fila, impressora que
echo  não responde e o aviso "Spooler de impressão não está em execução".
echo.
echo [1/4] Parando o serviço de spooler...
net stop spooler /y
echo.
echo [2/4] Apagando documentos presos na fila...
del /q /f "%SystemRoot%\System32\spool\PRINTERS\*" >nul 2>&1
echo       Fila limpa.
echo.
echo [3/4] Garantindo que o spooler inicie junto com o Windows...
sc config spooler start= auto >nul
echo.
echo [4/4] Iniciando o serviço de spooler...
net start spooler
echo.
echo  Pronto. Tente imprimir novamente.

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b
