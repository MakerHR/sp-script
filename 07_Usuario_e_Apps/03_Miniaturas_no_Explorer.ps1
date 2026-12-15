#requires -Version 5.1
# Fotos aparecem todas como ícone mesmo com o cache reconstruído
# Configura o Explorer do usuário para permitir miniaturas e avisa se alguma política as bloqueia.
# Teste: Reabra a pasta em Ícones grandes e confira um JPG conhecido.
$ErrorActionPreference='Stop'

$k='HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
New-ItemProperty -Path $k -Name IconsOnly -PropertyType DWord -Value 0 -Force | Out-Null
$valor=(Get-ItemProperty -LiteralPath $k -Name IconsOnly).IconsOnly
if ($valor -ne 0) { throw 'Configuração não confirmada.' }
foreach ($pol in 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer','HKLM:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer') {
    $bloq=(Get-ItemProperty -LiteralPath $pol -Name DisableThumbnails -ErrorAction SilentlyContinue).DisableThumbnails
    if ($bloq -eq 1) { Write-Warning "Política DisableThumbnails ativa em $pol. Ela se sobrepõe a esta configuração." }
}
Write-Host 'Miniaturas habilitadas para o usuário. Feche e reabra a pasta em Ícones grandes. Confira políticas ou codec se só um formato continuar sem prévia.'
