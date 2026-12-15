#requires -Version 5.1
# Sumiu a opção de pasta compactada em Enviar para
# Recria o destino .ZFSendToTarget na pasta Enviar para deste usuário.
# Teste: Use Mostrar mais opções > Enviar para em um arquivo de teste.
$ErrorActionPreference='Stop'

$dir=[Environment]::GetFolderPath([Environment+SpecialFolder]::SendTo)
if (!$dir -or -not [IO.Directory]::Exists($dir)) { throw 'Pasta Enviar para não localizada.' }
$esperado='CLSID\{888DCA60-FC0A-11CF-8F0F-00C04FD7D062}'
$k0=Get-Item -LiteralPath 'Registry::HKEY_CLASSES_ROOT\.ZFSendToTarget' -ErrorAction SilentlyContinue
$atual=if ($k0) { $k0.GetValue('') } else { $null }
if ($atual -ne $esperado) {
    Write-Warning "A associação da extensão .ZFSendToTarget está ausente ou diferente do padrão conhecido (atual: '$atual')."
    if ((Read-Host 'Corrigir a associação para este usuário? [S/N]') -eq 'S') {
        $k=[Microsoft.Win32.Registry]::CurrentUser.CreateSubKey('Software\Classes\.ZFSendToTarget')
        try { $k.SetValue('',$esperado) } finally { $k.Close() }
        Write-Host 'Associação corrigida.'
    }
}
$alvos=@(Get-ChildItem -LiteralPath $dir -File -Force -Filter '*.ZFSendToTarget')
if ($alvos.Count) { $alvos | Format-Table Name; Write-Host 'O destino já existe. Confira a integração ZIP do Explorer.'; return }
$file=Join-Path $dir 'Pasta compactada.ZFSendToTarget'
$stream=[IO.File]::Open($file,'CreateNew','Write','None')
$stream.Dispose()
Write-Host "Destino criado: $file. Teste com um arquivo pequeno."
