import base64, hashlib, io, json, re, subprocess, sys, zlib
from pathlib import Path
from zipfile import ZipFile

if not __debug__:
    raise RuntimeError("Assertions required")
package = Path(sys.argv[1])
with ZipFile(package) as bundle:
    assert bundle.testzip() is None
    assert len(bundle.namelist()) == len(set(bundle.namelist()))
    manifest = bundle.read("META-INF/MANIFEST.MF").decode()
    assert "Name: Aura Board\r\n" in manifest
    assert "Version: " + Path("../VERSION").read_text().strip() + "\r\n" in manifest
    for path in bundle.namelist():
        assert not path.startswith(
            ("prem-emoji/", "lan-ftp-res/", "web-clipboard-", "app/morphe/")
        )
        if not path.endswith((".rve", ".dex", ".class")):
            continue
        data = bundle.read(path)
        assert not any(
            x in data
            for x in (
                b"prem_nova",
                b"ios_panel_v20",
                b"Prem Keyboard",
                b"EmojiDeck;",
                b"ios18.ttf",
            )
        ), path
        if path.endswith(".class"):
            continue
        assert data[:4] == b"dex\n" and int.from_bytes(data[32:36], "little") == len(
            data
        )
        assert int.from_bytes(data[8:12], "little") == zlib.adler32(data[12:])
        assert data[12:32] == hashlib.sha1(data[32:]).digest()
    rgb = bundle.read("extensions/prism.rve")
    for needle in (
        b"Aura Studio",
        b"Flow;",
        b"Test haptics",
        b"Violet Nova",
        b"performHapticFeedback",
    ):
        assert needle in rgb
    for needle in (
        b"getCurrentInputConnection",
        b"Ljava/net/",
        b"Ljavax/net/",
        b"getPrimaryClip",
        b"getTextBeforeCursor",
    ):
        assert needle not in rgb, needle
    skins = re.findall(rb"UEsDB[A-Za-z0-9+/=]{500,}", rgb)
    assert len(skins) == 5
    for skin in skins:
        with ZipFile(io.BytesIO(base64.b64decode(skin))) as z:
            assert z.testzip() is None and json.loads(z.read("metadata.json"))[
                "name"
            ].startswith("Aura Board")
    dex = bundle.read("classes.dex")
    assert b"getPrismLightsPatch" in dex and b"getGboardShowAllEmojiPatch" in dex
    for name in ("DeveloperOptions", "LanFtpServer", "WebClipboard", "SignatureBypass"):
        assert ("getGboard" + name + "Patch").encode() not in dex
    assert len(Path("keep").read_text().splitlines()) == 43
subprocess.run(
    ["java", "-Xverify:all", "-ea", "-cp", str(package), "../Check.java"], check=True
)
print(
    "Verified DEX headers, archive, branding, stock icons, patch selection and 5 skins."
)
catalog = json.loads(Path("../../patches-list.json").read_text())
assert catalog["version"] == Path("../VERSION").read_text().strip()
assert len({p["name"] for p in catalog["patches"]}) == len(catalog["patches"]) == 44
for item in catalog["patches"]:
    assert item["name"].encode() in dex, item["name"]
for name in ("Prism", "Studio", "Accent", "Flow", "TestTap", "Theme", "Pulses"):
    assert ("Ldev/pritam/prism/" + name + ";").encode() in rgb
print("All 44 catalog names and core Aura runtime classes found.")
