@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title SISTEMA - Criar ponto de restauração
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
echo   SISTEMA - Criar ponto de restauração
echo ============================================================
echo.
echo  Cria um ponto de restauração do Windows. Se algo der errado depois de
echo  usar qualquer script do Pack, você pode voltar o sistema a este ponto.
echo.
echo  Observação: por padrão o Windows cria no máximo 1 ponto a cada 24 horas.
echo.
echo  Criando ponto de restauração...
powershell -NoProfile -Command "try { Checkpoint-Computer -Description 'Pack de Reparos - antes das alteracoes' -RestorePointType MODIFY_SETTINGS -ErrorAction Stop -WarningAction Stop; Write-Host 'Ponto de restauração criado com sucesso.' } catch { Write-Host ('Não foi possível criar: ' + $_.Exception.Message); exit 1 }"
if errorlevel 1 goto :sem_protecao
goto :fim
:sem_protecao
echo.
echo  Possíveis causas: Proteção do Sistema desativada ou já existe um ponto
echo  criado nas últimas 24 horas. Vou abrir a janela de Proteção do Sistema:
echo  selecione o disco C:, clique em "Configurar" e "Ativar proteção do sistema".
start "" SystemPropertiesProtection.exe

:fim
echo.
echo ------------------------------------------------------------
pause
exit /b
