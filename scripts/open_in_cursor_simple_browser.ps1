# Purpose: Open a URL in the editor Simple Browser (Cursor registers vscode.simple-browser like VS Code).
# Author: Kevin Lefebvre
# Last Updated: 2026-04-14

param(
    [Parameter(Mandatory = $false)]
    [string] $PageUrl = "http://127.0.0.1:5500/youtube_cropper.html"
)

$ErrorActionPreference = "Continue"

$encoded = [uri]::EscapeDataString($PageUrl)

# Try Cursor scheme first, then VS Code scheme (both route to this app when Cursor owns the handler).
$uris = @(
    "cursor://vscode.simple-browser/show?url=$encoded",
    "vscode://vscode.simple-browser/show?url=$encoded"
)

foreach ($u in $uris) {
    try {
        Start-Process $u
        Write-Host "Launched Simple Browser (protocol handler)."
        exit 0
    } catch {
        Write-Host "Protocol launch failed: $($_.Exception.Message)"
    }
}

Write-Host ""
Write-Host "Could not open the Simple Browser via protocol."
Write-Host "Use Command Palette: 'Simple Browser: Show', then paste:"
Write-Host "  $PageUrl"
Write-Host ""
exit 1
