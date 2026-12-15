@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title GAMES - Limpar cache de shaders e DirectX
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
echo   GAMES - Limpar cache de shaders e DirectX
echo ============================================================
echo.
echo  Resolve: travadas (stutter), texturas bugadas, tela preta e crashes
echo  depois de atualizar o driver de vídeo ou o jogo.
echo.
echo  FECHE OS JOGOS antes de continuar. Na próxima vez que abrir o jogo,
echo  ele pode demorar um pouco mais para carregar enquanto refaz o cache.
echo.
pause
echo.
call :limpar "%LOCALAPPDATA%\D3DSCache"
call :limpar "%LOCALAPPDATA%\NVIDIA\DXCache"
call :limpar "%LOCALAPPDATA%\NVIDIA\GLCache"
call :limpar "%ProgramData%\NVIDIA Corporation\NV_Cache"
call :limpar "%LOCALAPPDATA%\AMD\DxCache"
call :limpar "%LOCALAPPDATA%\AMD\DxcCache"
call :limpar "%LOCALAPPDATA%\AMD\GLCache"
call :limpar "%LOCALAPPDATA%\Intel\ShaderCache"
echo.
echo  Concluído. Caches que não existiam neste PC foram ignorados.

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
