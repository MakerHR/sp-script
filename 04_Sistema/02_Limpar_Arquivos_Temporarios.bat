@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title SISTEMA - Limpar arquivos temporários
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
echo   SISTEMA - Limpar arquivos temporários
echo ============================================================
echo.
echo  Libera espaço apagando arquivos temporários. Arquivos em uso por
echo  programas abertos são ignorados (feche seus programas antes).
echo.
call :limpar "%TEMP%"
call :limpar "%SystemRoot%\Temp"
call :limpar "%LOCALAPPDATA%\Microsoft\Windows\INetCache"
call :limpar "%LOCALAPPDATA%\CrashDumps"
call :limpar "%LOCALAPPDATA%\Microsoft\Windows\WER"
call :limpar "%ProgramData%\Microsoft\Windows\WER"
echo.
choice /c SN /n /m "Esvaziar também a Lixeira? [S/N] "
if errorlevel 2 goto :fim
powershell -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue"
echo.
echo  Lixeira esvaziada.

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b

:limpar
if not exist "%~1" goto :eof
echo   Limpando: %~1
del /q /f /s "%~1\*" >nul 2>&1
for /d %%X in ("%~1\*") do rd /s /q "%%X" >nul 2>&1
goto :eof
