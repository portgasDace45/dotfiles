# ---------- prompt ----------
Invoke-Expression (&starship init powershell)

# ---------- node ----------
fnm env --use-on-cd | Out-String | Invoke-Expression

# ---------- history search ----------
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -EditMode Emacs
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward

# ---------- aliases ----------
Remove-Item Alias:ls -Force -ErrorAction SilentlyContinue
function ls { eza --group-directories-first @args }
function ll { eza -lh --git --group-directories-first @args }
function la { eza -lah --git --group-directories-first @args }
function tree { eza --tree --level=2 @args }
function dc { docker compose @args }
Set-Alias g git

$env:EDITOR = "code"