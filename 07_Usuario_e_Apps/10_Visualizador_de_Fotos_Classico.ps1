#requires -Version 5.1
# O Windows 11 não oferece mais o Visualizador de Fotos do Windows (o clássico do Windows 7)
# Registra o visualizador para o usuário atual, para escolhê-lo em "Abrir com". Permite desfazer.
# Teste: Botão direito em uma imagem > Abrir com > Escolher outro aplicativo > Visualizador de Fotos do Windows.
$ErrorActionPreference='Stop'

$dll=Join-Path $env:ProgramFiles 'Windows Photo Viewer\PhotoViewer.dll'
if (-not (Test-Path -LiteralPath $dll -PathType Leaf)) { throw "Não encontrei $dll. Esta edição do Windows não inclui o visualizador." }

$app='Software\Classes\Applications\photoviewer.dll'
$hkcu=[Microsoft.Win32.Registry]::CurrentUser

function Gravar($subchave,$nome,$valor,$tipo) {
    $k=$hkcu.CreateSubKey($subchave)
    try { $k.SetValue($nome,$valor,[Microsoft.Win32.RegistryValueKind]$tipo) } finally { $k.Close() }
}

$k0=$hkcu.OpenSubKey($app)
$registrado=($null -ne $k0)
if ($k0) { $k0.Close() }
Write-Host ('Visualizador de Fotos do Windows: ' + $(if ($registrado) { 'registrado para este usuário' } else { 'não registrado' }))
$op=Read-Host '1 = registrar; 2 = remover o registro; 3 = testar com uma imagem; Enter sai'

if ($op -eq '1') {
    $abrir='%SystemRoot%\System32\rundll32.exe "%ProgramFiles%\Windows Photo Viewer\PhotoViewer.dll", ImageView_Fullscreen %1'
    $imprimir='%SystemRoot%\System32\rundll32.exe "%ProgramFiles%\Windows Photo Viewer\PhotoViewer.dll", ImageView_PrintTo /pt "%1" "%2" "%3" "%4"'
    Gravar $app 'FriendlyAppName' 'Visualizador de Fotos do Windows' 'String'
    Gravar "$app\shell\open" 'MuiVerb' '@photoviewer.dll,-3043' 'String'
    Gravar "$app\shell\open\command" '' $abrir 'ExpandString'
    Gravar "$app\shell\open\DropTarget" 'Clsid' '{FFE2A43C-56B9-4bf5-9A79-CC6D4285608A}' 'String'
    Gravar "$app\shell\print\command" '' $imprimir 'ExpandString'
    Gravar "$app\shell\print\DropTarget" 'Clsid' '{60fd46de-f830-4894-a628-6fa81bc0190d}' 'String'
    foreach ($e in '.bmp','.dib','.gif','.jfif','.jpe','.jpeg','.jpg','.jxr','.png','.tif','.tiff','.wdp') {
        Gravar "$app\SupportedTypes" $e '' 'String'
    }
    $k=$hkcu.OpenSubKey("$app\shell\open\command")
    $cmd=$k.GetValue('','',[Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
    $k.Close()
    if ($cmd -ne $abrir) { throw 'Registro não confirmado.' }
    Write-Host 'Visualizador registrado para este usuário.'
    Write-Host 'Para usá-lo: botão direito em uma imagem > Abrir com > Escolher outro aplicativo.'
    Write-Host 'Se não aparecer na lista, role até o fim e clique em Mais aplicativos. Escolha "Sempre" para torná-lo o padrão.'
    Write-Host 'Faça isso uma vez para cada tipo de imagem (JPG, PNG...). Se nada aparecer, saia e entre de novo no Windows.'
}
elseif ($op -eq '2') {
    if (-not $registrado) { Write-Host 'Nada para remover.'; return }
    if ((Read-Host 'Remover o registro do Visualizador de Fotos para este usuário? Tipos de imagem associados a ele voltarão a pedir um aplicativo. [S/N]') -ne 'S') { return }
    $hkcu.DeleteSubKeyTree($app,$false)
    Write-Host 'Registro removido.'
}
elseif ($op -eq '3') {
    $img=([string](Read-Host 'Caminho completo de uma imagem (JPG, PNG...)')).Trim().Trim('"')
    if (-not (Test-Path -LiteralPath $img -PathType Leaf)) { throw 'Arquivo não encontrado.' }
    Start-Process -FilePath (Join-Path $env:SystemRoot 'System32\rundll32.exe') -ArgumentList ('"{0}", ImageView_Fullscreen "{1}"' -f $dll,$img)
}
else { return }
