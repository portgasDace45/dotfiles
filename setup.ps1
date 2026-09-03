# Windows dev environment setup
# Run in PowerShell 7 (non-admin)

$pkgs = @(
  'Microsoft.PowerShell', 'Git.Git', 'Microsoft.VisualStudioCode',
  'Microsoft.WindowsTerminal', 'Starship.Starship', 'Schniz.fnm',
  'astral-sh.uv', 'Python.Python.3.13',
  'BurntSushi.ripgrep.MSVC', 'sharkdp.fd', 'sharkdp.bat',
  'eza-community.eza', 'junegunn.fzf', 'jqlang.jq',
  'DEVCOM.JetBrainsMonoNerdFont'
)

foreach ($p in $pkgs) { winget install --id $p --accept-source-agreements }

# Starship config
New-Item -ItemType Directory -Force $HOME\.config | Out-Null
Copy-Item "$PSScriptRoot\starship.toml" $HOME\.config\starship.toml -Force

# PowerShell profile
New-Item -ItemType Directory -Force (Split-Path $PROFILE) | Out-Null
Copy-Item "$PSScriptRoot\Microsoft.PowerShell_profile.ps1" $PROFILE -Force

# Node
fnm install --lts
fnm default lts-latest

Write-Host "`nDone. Restart the terminal, then set Windows Terminal font to"
Write-Host "'JetBrainsMono Nerd Font Mono' 12 and default profile to PowerShell 7."