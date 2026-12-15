#requires -Version 5.1
# Fila compartilhada ficou órfã após a troca do servidor de impressão
# Conecta o usuário à fila UNC indicada e verifica o vínculo local.
# Teste: Imprima pelo novo vínculo e retire o antigo somente após conferir a página.
$ErrorActionPreference='Stop'

Get-Printer | Format-Table Name,DriverName
$unc=([string](Read-Host 'Nova fila conhecida, por exemplo \\SERVIDOR\ETIQUETAS (Enter sai)')).Trim()
if (!$unc) { return }
if ($unc -notmatch '^\\\\[^\\/]+\\[^\\/]+$') { throw 'Informe servidor e fila, separados por barra invertida.' }
Write-Host 'A conexão será criada para o usuário que está executando este script.'
Add-Printer -ConnectionName $unc
$nova=@(Get-Printer | Where-Object Name -eq $unc)
if (!$nova.Count) { Write-Warning 'Solicitação enviada, vínculo ainda não confirmado.' } else { $nova | Format-Table Name,DriverName }
