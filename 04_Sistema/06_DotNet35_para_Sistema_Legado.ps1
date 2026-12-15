#requires -Version 5.1
#requires -RunAsAdministrator
# ERP ou emissor antigo solicita .NET Framework 3.5
# Habilita NetFx3 onde disponível, usando Windows Update ou o sources/sxs da mídia compatível.
# Teste: Abra novamente o programa que solicitou o componente.
$ErrorActionPreference='Stop'

$f=Get-WindowsOptionalFeature -Online -FeatureName NetFx3
if ($f.State -eq 'Enabled') { Write-Host 'NetFx3 já habilitado. Confira o erro específico do aplicativo.'; return }
$modo=Read-Host '1 = mídia local compatível; 2 = permitir fonte configurada/Windows Update; Enter sai'
if ($modo -eq '1') {
    $src=Get-Item -LiteralPath ((Read-Host 'Caminho de sources\sxs da mídia correspondente').Trim().Trim('"'))
    if (!$src.PSIsContainer) { throw 'Escolha a pasta sources\sxs.' }
    $r=Enable-WindowsOptionalFeature -Online -FeatureName NetFx3 -All -Source $src.FullName -LimitAccess -NoRestart
} elseif ($modo -eq '2') {
    $r=Enable-WindowsOptionalFeature -Online -FeatureName NetFx3 -All -NoRestart
} else { return }
Get-WindowsOptionalFeature -Online -FeatureName NetFx3 | Format-Table FeatureName,State
if ($r.RestartNeeded) { Write-Host 'Reinício necessário para concluir.' }
