#requires -Version 5.1
# Copiar e colar parou dentro da sessão de Área de Trabalho Remota
# Reinicia rdpclip apenas na sessão RDP em uso.
# Teste: Copie texto simples nos dois sentidos entre o computador local e a sessão.
$ErrorActionPreference='Stop'

if ($env:SESSIONNAME -notlike 'RDP-*') { throw 'Abra dentro da sessão RDP afetada, pela conta conectada.' }
$idSessao=(Get-Process -Id $PID).SessionId
Get-Process rdpclip -ErrorAction SilentlyContinue | Where-Object SessionId -eq $idSessao | Stop-Process
$bin=Join-Path $env:SystemRoot 'System32\rdpclip.exe'
$p=Start-Process -FilePath $bin -PassThru
Start-Sleep -Milliseconds 700
if ($p.HasExited) { Write-Warning 'O processo encerrou. Confira o redirecionamento de clipboard do cliente e a política da sessão.' }
else { Write-Host 'rdpclip iniciado. Teste copiar e colar texto simples nos dois sentidos.' }
