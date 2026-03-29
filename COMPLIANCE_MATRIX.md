# Compliance Matrix (Closed-Source + Commercial)

This matrix summarizes how FileConverter can remain closed-source/commercial while complying with third-party license terms.

## Copyleft Components

| Component | License | Closed-Source Commercial Use | Required Compliance Actions |
|---|---|---|---|
| FFmpegKit / FFmpeg (`com.mrljdx:ffmpeg-kit-full:6.1.4`) | LGPL family (as distributed) | Allowed | Publish corresponding source/build/patch information and required license texts; keep public source-offer URL live. |
| AndroidLibRaw (`com.github.dburckh:AndroidLibRaw:2.0.7`) | LGPL-2.1 | Allowed | Publish corresponding source (including submodules), build notes, patch disclosures (if any), and LGPL text. |
| LAME (`libmp3lame.so`, built from `sources/lame-3.100`) | LGPL-2.0-or-later | Allowed | Publish exact source used to build shipped binaries, local patches (if any), and required license text. |
| LibreOffice runtime bundle (when distributed) | MPL-2.0 / LGPLv3+ (as distributed) | Allowed | If bundled, publish source/build/patch materials for that exact runtime bundle and include required notices/license texts. |

## Attribution-Only OSS Components

Typical Apache/MIT/BSD/public-domain dependencies are compatible with closed-source commercial distribution when attribution and license text obligations are met.

Operational requirement: keep `notices/third_party_attributions.txt` aligned with shipped artifacts.

## Special/Non-OSS Terms

- UnRAR: comply with RARLAB UnRAR license restrictions and include the license text.
- Google Mobile Ads SDK / UMP: comply with applicable Google terms (not OSS licenses).

## App-Level Policy Requirements

- Do not ship GPL/AGPL variants unless intentionally complying with GPL/AGPL obligations.
- Preserve LGPL-required user rights in legal terms (including reverse-engineering carve-outs required for LGPL debugging/modification scenarios).
- Keep a stable public source-offer URL for distributed LGPL-covered binaries.
- Keep release-specific compliance material available over time (tags/releases or equivalent archival strategy).

## Primary References

- GNU LGPL v3: https://www.gnu.org/licenses/lgpl-3.0.html
- GNU LGPL v2.1: https://www.gnu.org/licenses/old-licenses/lgpl-2.1.html
- MPL 2.0 FAQ: https://www.mozilla.org/MPL/2.0/FAQ/
- LibreOffice licenses: https://www.libreoffice.org/about-us/licenses/

Not legal advice.
