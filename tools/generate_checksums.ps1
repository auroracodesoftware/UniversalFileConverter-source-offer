Param(
    [string]$OutputRoot = ".",
    [string]$OutputFile = "manifests/SHA256SUMS.txt"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$root = (Resolve-Path $OutputRoot).Path
$outPath = Join-Path $root $OutputFile
$outDir = Split-Path -Parent $outPath
if (-not (Test-Path $outDir)) {
    New-Item -ItemType Directory -Force -Path $outDir | Out-Null
}

$targets = @(
    "external-required/ffmpeg-kit/downloads",
    "external-required/androidlibraw/downloads",
    "external-required/libreoffice/downloads",
    "sources/ffmpeg",
    "sources/lame-3.100"
)

$lines = New-Object System.Collections.Generic.List[string]
$lines.Add("# SHA256 checksums")
$lines.Add("# Generated: $(Get-Date -Format o)")
$lines.Add("")

foreach ($rel in $targets) {
    $path = Join-Path $root $rel
    if (-not (Test-Path $path)) { continue }
    $files = Get-ChildItem -Path $path -Recurse -File -ErrorAction SilentlyContinue |
        Sort-Object FullName
    foreach ($f in $files) {
        $hash = (Get-FileHash -Algorithm SHA256 -Path $f.FullName).Hash.ToLowerInvariant()
        $relative = $f.FullName.Substring($root.Length).TrimStart([char]92, [char]47) -replace '\\','/'
        $lines.Add("$hash  $relative")
    }
}

Set-Content -Path $outPath -Value $lines -Encoding UTF8
Write-Host "Wrote checksums to: $outPath"


