# Definir la ruta de configuración
$configDir = "$env:LOCALAPPDATA\DeltaNvim"

# 1. Use XDG_CONFIG_HOME or default to ~/.config
$baseConfig = if ($env:XDG_CONFIG_HOME) { $env:XDG_CONFIG_HOME } else { "$HOME/.config" }
$configDir = Join-Path $baseConfig "DeltaNvim"

# 2. Create the directory
if (-not (Test-Path $configDir)) {
    New-Item -ItemType Directory -Path $configDir -Force | Out-Null
}

# 3. Copy files using cross-platform paths
Copy-Item -Path "./init.lua" -Destination $configDir -Force
Copy-Item -Path "./lua" -Destination $configDir -Recurse -Force
Copy-Item -Path "./bin" -Destination $configDir -Recurse -Force

# 4. Make a Linux launcher script executable (replaces dnvim.bat)
$dnvimPath = Join-Path $configDir "bin/dnvim"
@"
#!/usr/bin/env bash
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
