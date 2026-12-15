@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title SISTEMA - Reparar o Windows Update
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
echo   SISTEMA - Reparar o Windows Update
echo ============================================================
echo.
echo  Resolve: Windows Update travado em 0 por cento, erro ao baixar ou instalar
echo  atualizações, "Falha ao instalar" repetidamente.
echo.
echo [1/4] Parando os serviços de atualização...
for %%S in (wuauserv cryptSvc bits msiserver) do net stop %%S /y >nul 2>&1
echo.
echo [2/4] Renomeando as pastas de cache (o Windows recria sozinho)...
if exist "%SystemRoot%\SoftwareDistribution.old" rd /s /q "%SystemRoot%\SoftwareDistribution.old"
if exist "%SystemRoot%\System32\catroot2.old" rd /s /q "%SystemRoot%\System32\catroot2.old"
ren "%SystemRoot%\SoftwareDistribution" SoftwareDistribution.old
ren "%SystemRoot%\System32\catroot2" catroot2.old
echo.
echo [3/4] Restaurando o tipo de inicialização padrão dos serviços...
sc config wuauserv start= demand >nul
sc config bits start= demand >nul
sc config cryptsvc start= auto >nul
sc config msiserver start= demand >nul
echo.
echo [4/4] Iniciando os serviços...
for %%S in (cryptSvc bits wuauserv) do net start %%S >nul 2>&1
echo.
echo  Concluído. Vou abrir o Windows Update: clique em "Verificar atualizações".
echo  Se ainda falhar, rode também o script 01_Reparar_Arquivos_SFC_DISM.
start "" ms-settings:windowsupdate

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b
