@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title IMPRESSORA - Listar e remover impressoras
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
echo   IMPRESSORA - Listar e remover impressoras
echo ============================================================
echo.
echo  Impressoras instaladas neste computador:
echo.
powershell -NoProfile -Command "Get-Printer | Format-Table Name, DriverName, PortName -AutoSize"
echo.
set "NOME="
set /p "NOME=Digite o NOME EXATO da impressora a remover (Enter para sair): "
if not defined NOME goto :fim
echo.
choice /c SN /n /m "Remover a impressora informada? [S/N] "
if errorlevel 2 goto :fim
echo.
powershell -NoProfile -Command "try { Remove-Printer -Name '%NOME%' -ErrorAction Stop; Write-Host 'Impressora removida com sucesso.' } catch { Write-Host 'Não foi possível remover. Confira o nome digitado.' }"
echo.
echo  Dica: depois de remover, rode o script 01 e adicione a impressora novamente.

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b
