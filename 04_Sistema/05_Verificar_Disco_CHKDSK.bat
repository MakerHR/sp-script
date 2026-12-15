@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title SISTEMA - Verificar o disco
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
echo   SISTEMA - Verificar o disco
echo ============================================================
echo.
echo    [1] Ver a saúde dos discos e escanear o C: agora (somente leitura)
echo    [2] Agendar reparo do C: para a próxima inicialização
echo    [0] Cancelar
echo.
choice /c 120 /n /m "Opção: "
if errorlevel 3 goto :fim
if errorlevel 2 goto :agendar
echo.
echo  Saúde física dos discos:
echo.
powershell -NoProfile -Command "Get-PhysicalDisk | Format-Table FriendlyName, MediaType, HealthStatus, OperationalStatus -AutoSize"
echo  Verificando o sistema de arquivos de %SystemDrive% ...
echo.
chkdsk %SystemDrive%
goto :fim
:agendar
fsutil dirty set %SystemDrive% >nul
echo.
echo  Reparo agendado. Na próxima inicialização o Windows verificará o disco
echo  antes de carregar. Pode demorar bastante: não desligue o computador.
echo.
choice /c SN /n /m "Reiniciar agora? [S/N] "
if errorlevel 2 goto :fim
shutdown /r /t 10 /c "Reinício para verificar o disco"
echo.
echo  O computador reiniciará em 10 segundos. Para cancelar: shutdown /a

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b
