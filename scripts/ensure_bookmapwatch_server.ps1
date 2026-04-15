# Purpose: Ensure python http.server is listening on 127.0.0.1:5500 for youtube_cropper.html (shared by tasks and serve script).
# Author: Kevin Lefebvre
# Last Updated: 2026-04-14

$ErrorActionPreference = "Continue"
$port = 5500
$workspaceRoot = Split-Path -Parent $PSScriptRoot
$url = "http://127.0.0.1:${port}/youtube_cropper.html"

function Test-ServerUp {
    try {
        $r = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 2 -MaximumRedirection 0
        return $r.StatusCode -eq 200
    } catch {
        return $false
    }
}

if (Test-ServerUp) {
    Write-Host "Serving HTTP on 127.0.0.1 port $port (already running; $url OK)"
    exit 0
}

if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Error "Python was not found on PATH. Install Python 3 and retry."
    exit 1
}

$pyArgs = @("-m", "http.server", "$port", "--bind", "127.0.0.1")
$proc = Start-Process -FilePath "python" -ArgumentList $pyArgs `
    -WorkingDirectory $workspaceRoot -WindowStyle Hidden -PassThru

$up = $false
for ($i = 0; $i -lt 40; $i++) {
    Start-Sleep -Milliseconds 250
    if (Test-ServerUp) {
        $up = $true
        break
    }
    if ($proc.HasExited -eq $true -and $null -ne $proc.ExitCode -and $proc.ExitCode -ne 0) {
        break
    }
}

if (-not $up) {
    Write-Error "Could not start the HTTP server on port $port. Another process may be using it. Try: netstat -ano | findstr :$port"
    exit 1
}

Write-Host "Serving HTTP on 127.0.0.1 port $port (started for $url)"
exit 0
