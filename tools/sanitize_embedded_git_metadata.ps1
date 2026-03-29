Param(
    [string]$OutputRoot = "."
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$root = (Resolve-Path $OutputRoot).Path

$targets = @(
    (Join-Path $root "external-required/androidlibraw/downloads"),
    (Join-Path $root "external-required/ffmpeg-kit/downloads"),
    (Join-Path $root "external-required/libreoffice/downloads")
)

foreach ($t in $targets) {
    if (-not (Test-Path $t)) { continue }

    Get-ChildItem -Path $t -Recurse -Force -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -eq ".git" -or $_.Name -eq ".github" } |
        ForEach-Object {
            Write-Host "Removing directory: $($_.FullName)"
            Remove-Item -Recurse -Force $_.FullName
        }

    Get-ChildItem -Path $t -Recurse -Force -File -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -eq ".gitmodules" -or $_.Name -eq ".git" } |
        ForEach-Object {
            Write-Host "Removing file: $($_.FullName)"
            Remove-Item -Force $_.FullName
        }
}

Write-Host "Done. Re-run tools/validate_publish_bundle.ps1."

