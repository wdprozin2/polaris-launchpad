param(
    [string]$GameDir = (Join-Path $PSScriptRoot 'game'),
    [string]$EngineDir = (Join-Path $PSScriptRoot 'engine'),
    [string]$ProfileDir = (Join-Path $PSScriptRoot 'userdata'),
    [switch]$Check,
    [switch]$Browse
)
function Select-ExecutableFolder($folder, $filename) {
    if (Test-Path -LiteralPath (Join-Path $folder $filename) -PathType Leaf) { return $folder }
    Add-Type -AssemblyName System.Windows.Forms
    $dialog = New-Object System.Windows.Forms.OpenFileDialog
    try {
        $dialog.Title = "Select $filename"
        $dialog.Filter = "$filename|$filename"
        if ($dialog.ShowDialog() -ne 'OK') { exit 0 }
        return [IO.Path]::GetDirectoryName($dialog.FileName)
    } finally { $dialog.Dispose() }
}
if ($Browse) {
    $EngineDir = Select-ExecutableFolder $EngineDir 'RAZDA4A_XEN.exe'
    $GameDir = Select-ExecutableFolder $GameDir 'game_scarlett_master.exe'
}
$ErrorActionPreference = 'Stop'
$GameDir = (Get-Item -LiteralPath $GameDir).FullName
$EngineDir = (Get-Item -LiteralPath $EngineDir).FullName
$exe = Join-Path $EngineDir 'RAZDA4A_XEN.exe'
$title = Join-Path $GameDir 'game_scarlett_master.exe'
foreach ($file in @($exe, $title)) {
    if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Missing file: $file" }
}
$expected = '9eaf045d004cd7d6a8382aaff0c6ea23a29fec4ef8bfacd726b54f5bc26fafd0'
$sha = [Security.Cryptography.SHA256]::Create()
try {
    $bytes = [IO.File]::ReadAllBytes((Join-Path $GameDir 'Bink2Scarlett.dll'))
    $hash = [BitConverter]::ToString($sha.ComputeHash($bytes)).Replace('-', '')
} finally { $sha.Dispose() }
if ($hash -ne $expected) {
    throw 'Bink2Scarlett.dll differs from the tested build. Check the original library from your installation.'
}
$settings = @{}
foreach ($line in Get-Content -LiteralPath (Join-Path $PSScriptRoot 'profile.env')) {
    if ($line -notmatch '^(VICTORY_[A-Z0-9_]+)=([^=]+)$') { throw "Invalid profile entry: $line" }
    $settings[$Matches[1]] = $Matches[2]
}
if ($Check) { Write-Output "Bink verified. Output $($settings.VICTORY_OUTPUT)."; return }
$ProfileDir = [IO.Path]::GetFullPath($ProfileDir)
$settings.VICTORY_GAME_DIR = $GameDir
$settings.VICTORY_FIDELITYFX_DIR = Join-Path $EngineDir 'fidelityfx'
$settings.VICTORY_CACHE_DIR = Join-Path $ProfileDir 'cache'
$settings.VICTORY_DATA_DIR = Join-Path $ProfileDir 'data'
$launch = New-Object Diagnostics.ProcessStartInfo
$launch.FileName = $exe
$launch.WorkingDirectory = $EngineDir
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
