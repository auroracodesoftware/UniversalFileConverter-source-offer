# FileConverter Open-Source Compliance Repository

This public repository contains the source-offer materials and third-party notices for FileConverter releases.

## Closed-Source Commercial Distribution

FileConverter can be distributed as proprietary/commercial software if license obligations for shipped third-party components are met.

For copyleft components used by this app (LGPL and, when bundled, LibreOffice MPL/LGPL):
- Publish corresponding source code for the exact distributed version.
- Publish build/configuration instructions sufficient to reproduce the distributed binaries.
- Publish local patches/diffs for modified covered components.
- Include required license texts and attribution notices.
- Do not impose legal terms that prohibit reverse engineering for debugging modifications to LGPL-covered libraries.
- Where LGPLv3/GPLv3 installation-information obligations apply, provide required installation information.

Operational rule: do not ship GPL/AGPL variants unless you intend to comply with GPL/AGPL terms.

## Canonical Compliance Files

- `manifests/lgpl_source_offer.txt`
- `manifests/lgpl_download_manifest.txt`
- `manifests/lgpl_library_mapping.txt`
- `manifests/open_source_component_inventory.txt`
- `notices/third_party_attributions.txt`
- `COMPLIANCE_MATRIX.md`
- `PUBLISH_CHECKLIST.md`

## Current Source-Offer URL

This repository URL is used as the public source-offer location:

- `https://github.com/auroracodesoftware/UniversalFileConverter-source-offer`

App build property:

- `-PLGPL_SOURCE_OFFER_URL=https://github.com/auroracodesoftware/UniversalFileConverter-source-offer`

## Repository Layout

- `manifests/`: release manifests and source-offer mapping
- `notices/`: third-party attributions
- `licenses/`: required license texts
- `sources/`: source payloads mirrored directly in this repository
- `external-required/`: additional mirrored payloads required for release compliance
- `build-instructions-and-patches/`: build reproducibility notes and patch disclosures
- `tools/`: helper scripts for mirroring, sanitation, checksums, and validation

## Release Workflow

1. Update manifests and notices to match exact shipped dependency versions.
2. Mirror required external payloads into `external-required/*/downloads/`.
3. Remove embedded git metadata from mirrored payloads:
   - `powershell -ExecutionPolicy Bypass -File .\tools\sanitize_embedded_git_metadata.ps1 -OutputRoot .`
4. Update build notes and patch disclosures:
   - `build-instructions-and-patches/*/BUILD_INFO.txt`
   - `build-instructions-and-patches/PATCHES_APPLIED.txt`
5. Regenerate checksums:
   - `powershell -ExecutionPolicy Bypass -File .\tools\generate_checksums.ps1 -OutputRoot .`
6. Validate the bundle:
   - `powershell -ExecutionPolicy Bypass -File .\tools\validate_publish_bundle.ps1 -OutputRoot .`
7. Publish updates and keep prior release bundles/tags available.

## Scope

This repository is compliance documentation and source-offer material. It is not a replacement for full legal review.
