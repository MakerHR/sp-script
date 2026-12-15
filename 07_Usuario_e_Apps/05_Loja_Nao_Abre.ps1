#requires -Version 5.1
# Microsoft Store fecha ou fica em branco ao abrir
# Executa a redefinição nativa de cache da Loja no perfil afetado.
# Teste: Abra uma página de aplicativo e tente obter uma atualização.
$ErrorActionPreference='Stop'

$exe=Join-Path $env:SystemRoot 'System32\wsreset.exe'
if (-not (Test-Path -LiteralPath $exe)) { throw 'WSReset ausente nesta instalação.' }
$p=Start-Process -FilePath $exe -PassThru
Write-Host "WSReset iniciado (PID $($p.Id)). Aguarde a janela fechar e teste o catálogo da Loja."
