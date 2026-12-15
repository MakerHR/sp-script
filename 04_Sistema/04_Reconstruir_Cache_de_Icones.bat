@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title SISTEMA - Reconstruir cache de ícones e miniaturas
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
echo   SISTEMA - Reconstruir cache de ícones e miniaturas
echo ============================================================
echo.
echo  Resolve: ícones em branco ou trocados, miniaturas que não aparecem.
echo  A barra de tarefas e a área de trabalho vão piscar por alguns segundos.
echo.
pause
echo.
echo [1/3] Fechando o Explorer...
taskkill /f /im explorer.exe >nul 2>&1
echo [2/3] Apagando os caches de ícones e miniaturas...
del /a /f /q "%LOCALAPPDATA%\IconCache.db" >nul 2>&1
del /a /f /q "%LOCALAPPDATA%\Microsoft\Windows\Explorer\iconcache*" >nul 2>&1
del /a /f /q "%LOCALAPPDATA%\Microsoft\Windows\Explorer\thumbcache*" >nul 2>&1
echo [3/3] Reabrindo o Explorer...
timeout /t 3 /nobreak >nul
tasklist /fi "imagename eq explorer.exe" | find /i "explorer.exe" >nul
if errorlevel 1 start "" explorer.exe
ie4uinit.exe -show >nul 2>&1
echo.
echo  Concluído. Se ainda houver ícones errados, reinicie o computador.

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b
