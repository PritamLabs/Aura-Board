# Building and maintaining Aura Board

Run `python3 aura/build.py` from a Linux checkout. The builder clears generated folders under `aura/work/` and verifies every cached input before reuse. To recover from an interrupted download remove just the named cache file and run again.

## Where to edit

| File | Responsibility |
| --- | --- |
| inputs.lock | SHA-256, local name and HTTPS URL for the original MPP and build tools |
| src/PrismPatch.java | Settings onResume entry and IME lifecycle hooks |
| src/Brand.java | Localized labels, preserving icon resources |
| src/Select.java and build.py | JVM and Android patch catalogs |
| runtime/Studio.smali | Theme selection, preview, presets and motion controls |
| runtime/Prism.smali | Keyboard view discovery, panel detection and press state |
| runtime/Flow.smali and Accent.smali | Motion, power scaling and tactile feedback |
| themes/ | Editable CSS and metadata in preset index order |
| verify.py and Check.java | Bundle checks and launcher resource fixtures |

The RGB runtime is maintained in smali recovered from the earlier project. Keep internal package names and skin IDs stable for stored settings. The build embeds the five themes in a generated copy of Archives.smali. Avoid editing generated files.

The build compiles the new Java patch with compile-only interface declarations in compile.py. It packages only the app/pritam classes and modified upstream classes. The declarations model Morphe API signatures and cannot prove on-device compatibility. D8 produces the Android code. The builder edits upstream DEX and JVM catalogs, strips four public entries and excludes FTP and web clipboard assets. Shared upstream helper classes can still exist. The original Gradle project and docs/upstream-bundle.json track upstream, separate from the fork distribution.

## Update procedure

1. Review the upstream diff before changing the MPP and digest in inputs.lock. Review registry layouts, DEX method descriptors, settings targets and supported APK versions together.
2. Update VERSION, the manifest timestamp, patches-list.json, release notes and test matrix. Update compile-only signatures if Morphe changes its API. Keep registry assertions strict.
3. Run the build in a clean checkout and review the resulting MPP, then complete the Android smoke tests. Verify the checksum against the exact artifact being shared.
4. Enable Actions on the fork if required. A matching v-prefixed version tag prepares a draft for review. Publish only after checking the release contents. No APKs or signing keys belong in git.
