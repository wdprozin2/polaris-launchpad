param(
    [Parameter(Mandatory)][string]$Jogo,
    [Parameter(Mandatory)][string]$Motor,
    [string]$Perfil = (Join-Path $env:LOCALAPPDATA 'xen-polaris-16g'),
    [switch]$Verificar
)
$ErrorActionPreference = 'Stop'
$Jogo = (Get-Item -LiteralPath $Jogo).FullName
$Motor = (Get-Item -LiteralPath $Motor).FullName
$exe = Join-Path $Motor 'RAZDA4A_XEN.exe'
$title = Join-Path $Jogo 'game_scarlett_master.exe'
foreach ($file in @($exe, $title)) {
    if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Arquivo ausente: $file" }
}
$expected = '9eaf045d004cd7d6a8382aaff0c6ea23a29fec4ef8bfacd726b54f5bc26fafd0'
if ((Get-FileHash -LiteralPath (Join-Path $Jogo 'Bink2Scarlett.dll')).Hash -ne $expected) {
    throw 'Bink2Scarlett.dll difere da versao testada. Confira a biblioteca da sua instalacao original.'
}
$settings = @{}
foreach ($line in Get-Content -LiteralPath (Join-Path $PSScriptRoot 'perfil.env')) {
    if ($line -notmatch '^(VICTORY_[A-Z0-9_]+)=([^=]+)$') { throw "Entrada invalida: $line" }
    $settings[$Matches[1]] = $Matches[2]
}
if ($Verificar) { Write-Output "Bink conferida. Saida $($settings.VICTORY_OUTPUT)."; return }
$Perfil = [IO.Path]::GetFullPath($Perfil)
$settings.VICTORY_GAME_DIR = $Jogo
$settings.VICTORY_FIDELITYFX_DIR = Join-Path $Motor 'fidelityfx'
$settings.VICTORY_CACHE_DIR = Join-Path $Perfil 'cache'
$settings.VICTORY_DATA_DIR = Join-Path $Perfil 'data'
$launch = New-Object Diagnostics.ProcessStartInfo
$launch.FileName = $exe
$launch.WorkingDirectory = $Motor
$launch.UseShellExecute = $false
$launch.Arguments = 'run --console series-s "' + $title + '" --execute'
foreach ($key in @($launch.EnvironmentVariables.Keys)) {
    if ($key -like 'VICTORY_*') { $launch.EnvironmentVariables.Remove($key) }
}
foreach ($key in $settings.Keys) { $launch.EnvironmentVariables[$key] = $settings[$key] }
[void][IO.Directory]::CreateDirectory($settings.VICTORY_DATA_DIR)
[void][IO.Directory]::CreateDirectory($settings.VICTORY_CACHE_DIR)
$game = [Diagnostics.Process]::Start($launch)
$game.WaitForExit()
exit $game.ExitCode
