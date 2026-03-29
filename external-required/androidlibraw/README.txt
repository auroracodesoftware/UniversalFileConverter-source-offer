Required External Source Mirror
==============================

Component:
  com.github.dburckh:AndroidLibRaw:2.0.7

Preferred mirror workflow (captures submodules):
1) git clone --recurse-submodules https://github.com/dburckh/AndroidLibRaw.git
2) git -C AndroidLibRaw checkout 5e6471b96c0fb0528970c1f1412313d470f11491
3) git -C AndroidLibRaw submodule update --init --recursive
4) remove embedded git metadata (.git directories, .git files, .gitmodules) before publishing this repository
5) package/publish the resulting source mirror in `external-required/androidlibraw/downloads/`

Archive fallback URLs:
- https://github.com/dburckh/AndroidLibRaw/archive/refs/tags/2.0.7.zip
- https://github.com/dburckh/AndroidLibRaw/archive/refs/tags/2.0.7.tar.gz

Then update:
- build-instructions-and-patches/androidlibraw/BUILD_INFO.txt
- build-instructions-and-patches/PATCHES_APPLIED.txt
