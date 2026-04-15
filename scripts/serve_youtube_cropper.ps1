# Purpose: Ensure local HTTP server for youtube_cropper.html and open it in Cursor Simple Browser.
# Author: Kevin Lefebvre
# Last Updated: 2026-04-14

$ErrorActionPreference = "Stop"
$here = $PSScriptRoot
$ensure = Join-Path $here "ensure_bookmapwatch_server.ps1"

# Run ensure in a child process so its `exit` does not stop this script before Simple Browser opens.
$proc = Start-Process -FilePath "powershell.exe" -ArgumentList @(
    "-NoProfile",
    "-ExecutionPolicy", "Bypass",
    "-File", $ensure
) -Wait -PassThru -WindowStyle Hidden

if ($proc.ExitCode -ne 0) {
    exit $proc.ExitCode
}

& (Join-Path $here "open_in_cursor_simple_browser.ps1")
exit $LASTEXITCODE
