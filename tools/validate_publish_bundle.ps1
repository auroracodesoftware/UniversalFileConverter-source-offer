Param(
    [string]$OutputRoot = "."
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Fail {
    Param([string]$Message)
    Write-Host "[FAIL] $Message" -ForegroundColor Red
    $script:HasFailures = $true
}

function Pass {
    Param([string]$Message)
    Write-Host "[OK]   $Message" -ForegroundColor Green
}

$script:HasFailures = $false
$root = (Resolve-Path $OutputRoot).Path

$requiredPaths = @(
    "README.md",
    "COMPLIANCE_MATRIX.md",
    "PUBLISH_CHECKLIST.md",
    "manifests/lgpl_source_offer.txt",
    "manifests/lgpl_download_manifest.txt",
    "manifests/lgpl_library_mapping.txt",
    "manifests/SHA256SUMS.txt",
    "notices/third_party_attributions.txt",
    "build-instructions-and-patches/PATCHES_APPLIED.txt",
    "build-instructions-and-patches/ffmpeg-kit/BUILD_INFO.txt",
    "build-instructions-and-patches/androidlibraw/BUILD_INFO.txt",
    "external-required/ffmpeg-kit/downloads",
    "external-required/androidlibraw/downloads",
    "licenses/ffmpeg",
    "licenses/lame",
    "sources/lame-3.100",
    "tools/fetch_external_required_sources.ps1",
    "tools/sanitize_embedded_git_metadata.ps1",
    "tools/generate_checksums.ps1"
)

Write-Host "Checking required files/directories..."
foreach ($rel in $requiredPaths) {
    $full = Join-Path $root $rel
    if (Test-Path $full) {
        Pass $rel
    } else {
        Fail "Missing: $rel"
    }
}

Write-Host ""
Write-Host "Checking required download folders are non-empty..."
$mustHaveFiles = @(
    "external-required/ffmpeg-kit/downloads",
    "external-required/androidlibraw/downloads"
)
foreach ($rel in $mustHaveFiles) {
    $dir = Join-Path $root $rel
    if (-not (Test-Path $dir)) {
        Fail "Missing directory: $rel"
        continue
    }
    $count = (Get-ChildItem -Path $dir -Recurse -File -ErrorAction SilentlyContinue | Measure-Object).Count
    if ($count -gt 0) {
        Pass "$rel has $count file(s)"
    } else {
        Fail "$rel is empty"
    }
}

Write-Host ""
Write-Host "Checking source-offer placeholder..."
$sourceOffer = Join-Path $root "manifests/lgpl_source_offer.txt"
if (Test-Path $sourceOffer) {
    $txt = Get-Content -Raw $sourceOffer
    if ($txt -match "<SET_THIS_TO_YOUR_PUBLIC_COMPLIANCE_URL>") {
        Fail "Replace placeholder URL in manifests/lgpl_source_offer.txt"
    } else {
        Pass "Source-offer URL placeholder is replaced"
    }
}

Write-Host ""
Write-Host "Checking embedded git metadata..."
$embeddedGit = @(
    Get-ChildItem -Path $root -Recurse -Force -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -eq ".git" }
)
if ($embeddedGit.Count -gt 0) {
    foreach ($d in $embeddedGit) {
        Fail "Embedded .git directory found: $($d.FullName)"
    }
} else {
    Pass "No embedded .git directories found"
}

$embeddedGitmodules = @(
    Get-ChildItem -Path $root -Recurse -Force -File -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -eq ".gitmodules" }
)
if ($embeddedGitmodules.Count -gt 0) {
    foreach ($f in $embeddedGitmodules) {
        Fail "Embedded .gitmodules file found: $($f.FullName)"
    }
} else {
    Pass "No embedded .gitmodules files found"
}

$embeddedGitFiles = @(
    Get-ChildItem -Path $root -Recurse -Force -File -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -eq ".git" }
)
if ($embeddedGitFiles.Count -gt 0) {
    foreach ($f in $embeddedGitFiles) {
        Fail "Embedded .git file found: $($f.FullName)"
    }
} else {
    Pass "No embedded .git files found"
}

Write-Host ""
Write-Host "Checking optional LibreOffice payload consistency..."
$libreDir = Join-Path $root "external-required/libreoffice/downloads"
$libreBuildInfo = Join-Path $root "build-instructions-and-patches/libreoffice/BUILD_INFO.txt"
if (Test-Path $libreDir) {
    $libreCount = (Get-ChildItem -Path $libreDir -Recurse -File -ErrorAction SilentlyContinue | Measure-Object).Count
    if ($libreCount -gt 0) {
        Pass "LibreOffice runtime payload present ($libreCount file(s)); ensure BUILD_INFO is filled"
        if (Test-Path $libreBuildInfo) {
            $bi = Get-Content -Raw $libreBuildInfo
            if ($bi -match "Fill this file") {
                Fail "LibreOffice payload exists but BUILD_INFO appears to be template text"
            }
        } else {
            Fail "LibreOffice payload exists but BUILD_INFO.txt is missing"
        }
    } else {
        Pass "LibreOffice runtime payload not present (allowed if not distributed)"
    }
}

Write-Host ""
if ($script:HasFailures) {
    Write-Host "Validation completed with failures." -ForegroundColor Red
    exit 1
}

Write-Host "Validation passed." -ForegroundColor Green
exit 0



