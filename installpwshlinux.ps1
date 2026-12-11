# Definir la ruta de configuración
$configDir = "$HOME/.config"

# Crear el directorio de configuración
if (-not (Test-Path $configDir)) {
    New-Item -ItemType Directory -Path $configDir -Force | Out-Null
}

# Copiar archivos necesarios
Copy-Item -Path "./init.lua" -Destination $configDir
Copy-Item -Path "./lua" -Destination $configDir -Recurse
Copy-Item -Path "./bin" -Destination $configDir -Recurse

# Hacer que el script dnvim.bat sea ejecutable (no es necesario en Windows, pero lo marcamos como ejecutable)
$dnvimPath = Join-Path $configDir "bin/dnvim"
@"

NVIM_APPNAME="DeltaNvim" exec nvim "`$@"
"@ | Set-Content -Path $dnvimPath -NoNewline
chmod +x $dnvimPath

# 5. Persist PATH in PowerShell's $PROFILE (Linux ignores Windows Registry 'User' scope)
$binPath = Join-Path $configDir "bin"
if (-not (Test-Path $PROFILE)) {
    New-Item -ItemType File -Path $PROFILE -Force | Out-Null
}

$pathExport = "`$env:PATH += `":$binPath`""
if (-not (Select-String -Path $PROFILE -Pattern ([Regex]::Escape($binPath)) -Quiet)) {
    Add-Content -Path $PROFILE -Value "`n$pathExport"
    Write-Host "DeltaNvim added to `$PROFILE. Run '. `$PROFILE' or restart pwsh."
} else {
    Write-Host "DeltaNvim is already in `$PROFILE."
}
