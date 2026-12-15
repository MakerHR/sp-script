#requires -Version 5.1
# Navegador acusa falha de proxy após sair de uma rede que usava proxy manual
# Exibe a configuração do usuário e permite desligar somente o proxy manual.
# Teste: Reabra o navegador e teste o site que falhava.
$ErrorActionPreference='Stop'

$k='HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings'
$c=Get-ItemProperty -LiteralPath $k
Write-Host "Proxy manual ativo: $($c.ProxyEnable) | Servidor: $($c.ProxyServer) | PAC: $($c.AutoConfigURL)"
if ($c.AutoConfigURL) { Write-Warning "Existe um script de configuração automática (PAC): $($c.AutoConfigURL). Ele também pode causar falha de proxy; remova em Configurações > Rede e Internet > Proxy." }
Write-Host 'Proxy WinHTTP (usado por serviços do sistema):'
netsh winhttp show proxy
if ($c.ProxyEnable -ne 1) { Write-Host 'O proxy manual já está desligado.'; return }
if ((Read-Host 'Desativar o proxy manual desta conta mantendo o endereço salvo? [S/N]') -ne 'S') { return }
Set-ItemProperty -LiteralPath $k -Name ProxyEnable -Value 0
if ((Get-ItemProperty -LiteralPath $k).ProxyEnable -ne 0) { throw 'Alteração não confirmada.' }
Write-Host 'Feche todas as janelas do navegador e teste de novo. Para reativar, abra as configurações de proxy do Windows.'
