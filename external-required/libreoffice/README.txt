LibreOffice Runtime Source Mirror (when runtime is distributed)
===============================================================

Use this directory for releases that distribute LibreOffice runtime binaries.

Project behavior:
- The app can bundle LibreOffice runtime assets.
- If a release includes runtime binaries, publish corresponding source/build/
  patch materials and required notices for that exact runtime bundle.

Place runtime payloads here:
- external-required/libreoffice/downloads/

Accepted payload shapes:
- Runtime zip containing ABI payloads (for example `arm64-v8a/...`, `armeabi-v7a/...`)
- Unpacked runtime directory with ABI/common content

Then fill:
- build-instructions-and-patches/libreoffice/BUILD_INFO.txt
- build-instructions-and-patches/PATCHES_APPLIED.txt

Useful references:
- https://www.libreoffice.org/download/source/
- https://www.libreoffice.org/about-us/licenses/

If a release does not distribute LibreOffice runtime binaries, this directory may remain empty.
