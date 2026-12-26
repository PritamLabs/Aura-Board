# Aura Board 💜

![Release](https://img.shields.io/badge/1.0.1-B996FF?labelColor=141321)
![Gboard](https://img.shields.io/badge/Gboard-18.8.3-83CAFF?labelColor=141321)
![License](https://img.shields.io/badge/license-GPLv3-B996FF?labelColor=141321)
[![Join Aura Board on Telegram](https://img.shields.io/badge/Telegram-Aura%20Board-B996FF?labelColor=141321&logo=telegram&logoColor=white)](https://t.me/aura_board)

**A quieter RGB keyboard for Android.** Choose a matte theme, watch the spacebar move with your typing, and adjust touch feedback in Aura Studio.

Aura Board is an independent [PritamLabs](https://github.com/PritamLabs) fork of [Jason Wu’s Gboard Patches](https://github.com/jasonwu1994/Gboard-patches). It builds a Morphe patch bundle for a user-supplied Gboard APK. Google and Morphe do not maintain this fork.

[Build instructions](#build) · [44 patches](patches-list.json) · [Test checklist](docs/TESTING.md) · [Release notes](docs/RELEASE.md) · [Security](SECURITY.md)

**[Download Aura Board 1.0.1](https://github.com/PritamLabs/Aura-Board/releases/download/v1.0.1/Aura-Board-1.0.1.mpp)** · [SHA256SUMS](https://github.com/PritamLabs/Aura-Board/releases/download/v1.0.1/SHA256SUMS)

Join [@aura_board on Telegram](https://t.me/aura_board) for release announcements and project updates.

## Try Aura Studio

1. Keep a working backup keyboard enabled. Use an unmodified **Gboard 18.8.3.1022711984-release-arm64-v8a** APK, package `com.google.android.inputmethod.latin`.
2. Verify the MPP against the SHA256SUMS from the same build. Import the local MPP in Morphe Manager and select only the Aura Board source.
3. Select **Aura Board RGB Lights**, **Custom Theme** and **Package Rename**. Leave the display name at **Aura Board** and use a distinct package ID for a side-by-side install. The stock launcher icon stays in place.
4. Patch, install and enable Aura Board. Open **Settings → Patches → RGB**. Tap a theme to apply its skin and lighting. Use **Apply** after manual adjustments.

| Theme | Palette |
| --- | --- |
| Violet Nova 💜 | Violet and electric blue |
| Rainbow Wave | Moving spectrum |
| Polar Silk | Cool blue |
| Mint Orbit | Mint and aqua |
| Solar Flare | Warm amber |

**Motion** controls adaptive speed, idle breathing, the spacebar sweep, signature, battery dimming and haptics. Try **Test haptics** first. If you feel two pulses per tap, turn off one of the two vibration controls in Gboard or Aura Studio.

System emoji rendering and Android navigation remain unchanged. The RGB layer skips detected emoji panels. Upstream’s optional **Show All Emoji** can reveal unsupported characters as empty boxes. Its settings page may fetch Noto previews.

## Build

On Linux with JDK 21, Python 3.10+ and curl, run from the repository root:

```sh
python3 aura/build.py
(cd aura/work && sha256sum -c SHA256SUMS)
```

The output is `aura/work/Aura-Board-1.0.1.mpp`. Android patching, installation and hardware feedback still need device testing.

The [Aura build](aura/README.md) compiles the fork additions against a hash-locked upstream 5.2.0 MPP. The original Gradle modules remain the upstream development baseline. Running Gradle alone will omit Aura features. The build requires internet for the first download and does not require a GitHub Packages token.

## Credits

Maintained by **Pritam Shil (PritamLabs)**. Thanks to Jason Wu and the upstream contributors, Morphe, smali and the Android tools project. See [LICENSE](LICENSE), [NOTICE](NOTICE) and [upstream history](CHANGELOG.md). No Gboard APK, replacement launcher artwork or Apple emoji font is distributed here.
