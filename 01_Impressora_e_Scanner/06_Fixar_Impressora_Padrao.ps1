#requires -Version 5.1
# A impressora padrão muda sozinha entre a térmica e a A4
# Desativa o gerenciamento automático para o usuário e define a fila que ele escolher.
# Teste: Feche e abra o aplicativo do cliente e confira a impressora sugerida.
$ErrorActionPreference='Stop'

$filas=@(Get-CimInstance Win32_Printer)
if (!$filas.Count) { throw 'Nenhuma fila instalada.' }
for ($i=0;$i -lt $filas.Count;$i++) { Write-Host ($i+1) $filas[$i].Name }
[int]$n=0
if (-not [int]::TryParse((Read-Host 'Número da fila padrão (Enter sai)'),[ref]$n) -or $n -lt 1 -or $n -gt $filas.Count) { return }
$alvo=$filas[$n-1]
$key='HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Windows'
$old=Get-ItemProperty -LiteralPath $key -Name LegacyDefaultPrinterMode -ErrorAction SilentlyContinue
New-ItemProperty -Path $key -Name LegacyDefaultPrinterMode -Value 1 -PropertyType DWord -Force | Out-Null
try {
    $r=Invoke-CimMethod -InputObject $alvo -MethodName SetDefaultPrinter
    if ($r.ReturnValue -ne 0) { throw "Código $($r.ReturnValue)." }
    $atual=@(Get-CimInstance Win32_Printer -Filter 'Default=True')
    if ($alvo.Name -notin $atual.Name) { throw 'O Windows ainda não confirmou o padrão solicitado.' }
    Write-Host "Padrão confirmado: $($alvo.Name)"
} catch {
    if ($old) { Set-ItemProperty -LiteralPath $key -Name LegacyDefaultPrinterMode -Value $old.LegacyDefaultPrinterMode }
    else { Remove-ItemProperty -LiteralPath $key -Name LegacyDefaultPrinterMode }
    throw
}
