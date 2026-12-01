param(
    [Parameter(Mandatory)][string]$Jogo,
    [Parameter(Mandatory)][string]$Motor,
    [string]$Perfil = (Join-Path $env:LOCALAPPDATA 'xen-polaris-16g'),
    [switch]$Verificar
)
# Compatibility entry point for shortcuts created before the portable release.
& (Join-Path $PSScriptRoot 'Launch.ps1') -GameDir $Jogo -EngineDir $Motor -ProfileDir $Perfil -Check:$Verificar
exit $LASTEXITCODE
