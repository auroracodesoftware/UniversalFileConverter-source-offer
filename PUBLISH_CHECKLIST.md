# Publish Checklist

## Metadata and Manifests

- [ ] `manifests/lgpl_download_manifest.txt` matches exact shipped versions.
- [ ] `manifests/lgpl_library_mapping.txt` matches actual runtime packaging.
- [ ] `manifests/lgpl_source_offer.txt` points to the real public source-offer URL.
- [ ] `manifests/open_source_component_inventory.txt` reflects current shipped components.
- [ ] `notices/third_party_attributions.txt` matches shipped dependencies.

## Required Compliance Payloads

- [ ] `external-required/ffmpeg-kit/downloads/` contains release-matching files.
- [ ] `external-required/androidlibraw/downloads/` contains release-matching source payload (including submodules).
- [ ] `sources/lame-3.100/` is present and patch status is documented.
- [ ] `licenses/` contains required texts for distributed copyleft/special-license components.

## Conditional: LibreOffice Runtime Bundled

- [ ] `external-required/libreoffice/downloads/` contains the exact runtime bundle payload.
- [ ] `build-instructions-and-patches/libreoffice/BUILD_INFO.txt` is fully populated.
- [ ] Required source/build/patch materials and notices for that exact LibreOffice bundle are published.

## Build and Patch Documentation

- [ ] `build-instructions-and-patches/ffmpeg-kit/BUILD_INFO.txt` is current.
- [ ] `build-instructions-and-patches/androidlibraw/BUILD_INFO.txt` is current.
- [ ] `build-instructions-and-patches/PATCHES_APPLIED.txt` is current.

## Policy and Legal-Term Alignment

- [ ] Distribution terms do not remove LGPL-required reverse-engineering rights for debugging library modifications.
- [ ] No conflicting restrictions are imposed on recipients for covered copyleft components.
- [ ] Non-GPL FFmpegKit artifact is shipped (not a GPL variant) unless GPL compliance is intentionally adopted.

## Repository Hygiene

- [ ] No embedded `.git` directories in mirrored payloads.
- [ ] No embedded `.git` files in mirrored payloads.
- [ ] No embedded `.gitmodules` files in mirrored payloads.
- [ ] No broken manifest/notice references.
- [ ] `manifests/SHA256SUMS.txt` is regenerated after payload changes.

## Final Publishing

- [ ] Publish this repository publicly and keep prior release bundles/tags available.
- [ ] Set app build property `-PLGPL_SOURCE_OFFER_URL=<public-url>` to this repository URL.

## Validation Command

`powershell -ExecutionPolicy Bypass -File .\tools\validate_publish_bundle.ps1 -OutputRoot .`

Not legal advice.
