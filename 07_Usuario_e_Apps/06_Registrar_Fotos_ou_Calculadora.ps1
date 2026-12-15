#requires -Version 5.1
# Fotos ou Calculadora está instalada mas não abre para este usuário
# Registra novamente o manifesto local apenas do aplicativo escolhido.
# Teste: Abra o aplicativo no menu Iniciar e teste uma imagem ou um cálculo.
$ErrorActionPreference='Stop'

if ($PSVersionTable.PSEdition -eq 'Core') { throw 'Os comandos de aplicativos (Appx) são instáveis no PowerShell 7. Execute no Windows PowerShell 5.1 (powershell.exe).' }
$op=Read-Host '1 = Fotos / 2 = Calculadora / Enter sai'
if ($op -eq '1') { $nome='Microsoft.Windows.Photos' }
elseif ($op -eq '2') { $nome='Microsoft.WindowsCalculator' } else { return }
$p=Get-AppxPackage -Name $nome | Sort-Object Version -Descending | Select-Object -First 1
if (!$p -or !$p.InstallLocation) { throw 'Aplicativo ausente neste perfil. Instale-o pela Store ou pelo pacote gerenciado.' }
$arq=Join-Path $p.InstallLocation 'AppxManifest.xml'
if (-not (Test-Path -LiteralPath $arq -PathType Leaf)) { throw 'Manifesto ausente. Reinstale o pacote.' }
if (Get-Process -Name 'Microsoft.Photos','CalculatorApp' -ErrorAction SilentlyContinue | Where-Object SessionId -eq (Get-Process -Id $PID).SessionId) { throw 'Feche Fotos e Calculadora antes de prosseguir.' }
Add-AppxPackage -Register $arq -DisableDevelopmentMode
Get-AppxPackage -Name $nome | Format-Table Name,Version,Status
