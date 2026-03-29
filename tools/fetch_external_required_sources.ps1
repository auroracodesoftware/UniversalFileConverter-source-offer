Param(
    [string]$OutputRoot = "Make these available",
    [string]$LibreOfficeRuntimeBundlePath = "",
    [switch]$KeepGitMetadata
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Ensure-Dir {
    Param([string]$Path)
    New-Item -ItemType Directory -Force -Path $Path | Out-Null
}

function Download-IfMissing {
    Param(
        [string]$Url,
        [string]$Destination
    )
    if (Test-Path $Destination) {
        Write-Host "Skip (exists): $Destination"
        return
    }
    Ensure-Dir -Path (Split-Path -Parent $Destination)
    Write-Host "Downloading: $Url"
    Invoke-WebRequest -UseBasicParsing -Uri $Url -OutFile $Destination
}

function Remove-EmbeddedGitMetadata {
    Param([string]$RootPath)

    if (-not (Test-Path $RootPath)) { return }

    Get-ChildItem -Path $RootPath -Recurse -Force -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -eq ".git" -or $_.Name -eq ".github" } |
        ForEach-Object {
            try {
                Write-Host "Removing embedded metadata dir: $($_.FullName)"
                Remove-Item -Recurse -Force $_.FullName
            } catch {
                Write-Warning "Failed to remove $($_.FullName): $($_.Exception.Message)"
            }
        }

    Get-ChildItem -Path $RootPath -Recurse -Force -File -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -eq ".gitmodules" -or $_.Name -eq ".git" } |
        ForEach-Object {
            try {
                Write-Host "Removing embedded metadata file: $($_.FullName)"
                Remove-Item -Force $_.FullName
            } catch {
                Write-Warning "Failed to remove $($_.FullName): $($_.Exception.Message)"
            }
        }
}

$root = (Resolve-Path ".").Path
$out = Join-Path $root $OutputRoot

$ffmpegDl = Join-Path $out "external-required\ffmpeg-kit\downloads"
$rawDl = Join-Path $out "external-required\androidlibraw\downloads"
$libreDl = Join-Path $out "external-required\libreoffice\downloads"
Ensure-Dir -Path $ffmpegDl
Ensure-Dir -Path $rawDl
Ensure-Dir -Path $libreDl

# FFmpegKit artifact bundle from Maven Central.
$ffmpegFiles = @(
    "https://repo1.maven.org/maven2/com/mrljdx/ffmpeg-kit-full/6.1.4/ffmpeg-kit-full-6.1.4.aar",
    "https://repo1.maven.org/maven2/com/mrljdx/ffmpeg-kit-full/6.1.4/ffmpeg-kit-full-6.1.4.pom",
    "https://repo1.maven.org/maven2/com/mrljdx/ffmpeg-kit-full/6.1.4/ffmpeg-kit-full-6.1.4-sources.jar"
)
foreach ($url in $ffmpegFiles) {
    $name = Split-Path $url -Leaf
    Download-IfMissing -Url $url -Destination (Join-Path $ffmpegDl $name)
}

# FFmpegKit source snapshot (tag URL can differ between repos; try both).
$ffmpegTagCandidates = @(
    "https://github.com/mrljdx/ffmpeg-kit/archive/refs/tags/6.1.4.zip",
    "https://github.com/mrljdx/ffmpeg-kit/archive/refs/tags/v6.1.4.zip"
)
$ffmpegTagSaved = $false
foreach ($url in $ffmpegTagCandidates) {
    if ($ffmpegTagSaved) { break }
    $dest = Join-Path $ffmpegDl "ffmpeg-kit-source-6.1.4.zip"
    if (Test-Path $dest) {
        $ffmpegTagSaved = $true
        break
    }
    try {
        Download-IfMissing -Url $url -Destination $dest
        $ffmpegTagSaved = $true
    } catch {
        Write-Warning "FFmpegKit tag URL failed: $url"
    }
}
if (-not $ffmpegTagSaved) {
    Write-Warning "Could not fetch FFmpegKit tag source zip automatically. Download manually per external-required/ffmpeg-kit/README.txt."
}

# AndroidLibRaw source: prefer recursive git checkout to capture submodules.
$androidCheckout = Join-Path $rawDl "AndroidLibRaw-2.0.7-src"
if (-not (Test-Path $androidCheckout)) {
    $git = Get-Command git -ErrorAction SilentlyContinue
    if ($git) {
        try {
            Write-Host "Cloning AndroidLibRaw with submodules..."
            & $git.Source clone --recurse-submodules https://github.com/dburckh/AndroidLibRaw.git $androidCheckout
            Push-Location $androidCheckout
            try {
                & $git.Source checkout 5e6471b96c0fb0528970c1f1412313d470f11491
                & $git.Source submodule update --init --recursive
            } finally {
                Pop-Location
            }
        } catch {
            Write-Warning "Git checkout path failed. Falling back to source archive URL."
        }
    }
}

if (-not (Test-Path $androidCheckout)) {
    Download-IfMissing `
        -Url "https://github.com/dburckh/AndroidLibRaw/archive/refs/tags/2.0.7.zip" `
        -Destination (Join-Path $rawDl "AndroidLibRaw-2.0.7.zip")
}

if ((Test-Path $androidCheckout) -and -not $KeepGitMetadata) {
    Remove-EmbeddedGitMetadata -RootPath $androidCheckout
}

if ($LibreOfficeRuntimeBundlePath -and (Test-Path $LibreOfficeRuntimeBundlePath)) {
    $src = Resolve-Path $LibreOfficeRuntimeBundlePath
    $srcPath = $src.Path
    if ((Get-Item $srcPath).PSIsContainer) {
        $dst = Join-Path $libreDl "libreoffice_runtime"
        Ensure-Dir -Path $dst
        Write-Host "Copying LibreOffice runtime directory: $srcPath"
        Copy-Item -Recurse -Force -Path (Join-Path $srcPath "*") -Destination $dst
    } else {
        $name = Split-Path $srcPath -Leaf
        $dst = Join-Path $libreDl $name
        Write-Host "Copying LibreOffice runtime bundle: $srcPath"
        Copy-Item -Force -Path $srcPath -Destination $dst
    }
} else {
    Write-Host "LibreOffice runtime bundle not provided. If your release distributes it, place it under:"
    Write-Host "  $libreDl"
}

Write-Host ""
Write-Host "Done. Next steps:"
Write-Host "  1) Review build-instructions-and-patches/*"
Write-Host "  2) Run tools/validate_publish_bundle.ps1"
Write-Host "  3) Publish this repository as your public compliance repo"


