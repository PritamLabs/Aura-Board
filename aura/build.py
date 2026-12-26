"""Assemble the Aura Board distribution from the hash-locked upstream release."""

import concurrent.futures, hashlib, os, re, shutil, subprocess
from pathlib import Path as P
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
from compile import compile_addons
from themes import prepare

home = P(__file__).resolve().parent
os.chdir(home)
P("work").mkdir(exist_ok=True)
os.chdir("work")
P("lib").mkdir(exist_ok=True)


def download(row):
    digest, name, url = row.split()
    f = P(name)
    if not f.exists():
        subprocess.run(
            [
                "curl",
                "-fsSL",
                "--retry",
                "3",
                "--proto",
                "=https",
                "--proto-redir",
                "=https",
                url,
                "-o",
                name + ".part",
            ],
            check=True,
        )
        P(name + ".part").replace(f)
    if hashlib.sha256(f.read_bytes()).hexdigest() != digest:
        raise ValueError("Bad input hash, delete and retry: " + name)


with concurrent.futures.ThreadPoolExecutor(4) as pool:
    list(pool.map(download, P("../inputs.lock").read_text().splitlines()))
for folder in ("api", "cls", "dex", "main", "core", "runtime", "tools", "lights"):
    if P(folder).exists():
        shutil.rmtree(folder)
    P(folder).mkdir()


def java(*args):
    subprocess.run(["java", "-cp", "lib/*:tools", *args], check=True)


def assemble(folder, dest):
    P(dest).unlink(missing_ok=True)
    java("org.jf.smali.Main", "a", "-a", "26", "-j", "1", folder, "-o", dest)
    assert P(dest).is_file(), folder


base = ZipFile("base.mpp")
for name, folder in [
    ("classes.dex", "main"),
    ("extensions/gboard-patches.rve", "core"),
]:
    P(folder + ".dex").write_bytes(base.read(name))
    java("org.jf.baksmali.Main", "d", "-j", "3", folder + ".dex", "-o", folder)

root = P("main/dev/jason/gboardpatches/patches/gboard")
reg = root / "registry/GboardPatchRegistryKt.smali"
cat = root / "registry/GboardPublishedPatchCatalog.smali"
r = reg.read_text().replace('"GboardWu"', r'"Aura Board"')
a = r.index("    new-instance v0, ", r.index(".method static constructor"))
b = r.index("    return-void", a)
blocks = list(
    re.finditer(
        r"    new-instance v0, [^\n]+GboardPatchRegistryKt\$\d+;.*?sput-object v0, [^\n]+;->(gboard\w+Patch):[^\n]+",
        r[a:b],
        re.S,
    )
)
assert len(blocks) == 47, len(blocks)
init = "    const/4 v4, 0x1\n"
drop = {
    "gboard" + n + "Patch"
    for n in ["DeveloperOptions", "LanFtpServer", "WebClipboard", "SignatureBypass"]
}
omit = []
for block in blocks:
    if block[1] not in drop:
        init += block[0] + "\n"
    else:
        name = block[0].split(", ")[1].split(";")[0][1:]
        omit.append(name + ".class")
        P("main", name + ".smali").unlink(missing_ok=True)
P("omit").write_text("\n".join(omit))
r = r[:a] + init + r[b:]
for key in drop:
    get = "getG" + key[1:]
    r = re.sub(r"(?m)^\.field private static final " + key + r":.*\n", "", r)
    r = re.sub(
        r"(?ms)^\.method [^\n]*? (?:"
        + get
        + r"|"
        + key
        + r"\$lambda)[^\n]*\n.*?^\.end method\n",
        "",
        r,
    )
r = re.sub(r"(?ms)^\.annotation runtime Lkotlin/Metadata;.*?^\.end annotation\n", "", r)
P("main", reg.relative_to("main")).write_text(r)
s = cat.read_text()
names = [
    n for n in re.findall(r"->(getGboard\w+Patch)\(\)", s) if "g" + n[4:] not in drop
]
assert len(names) == 43
P("keep").write_text("\n".join(names))
init = f"    const/16 v0, {len(names)}\n    new-array v0, v0, [Lapp/morphe/patcher/patch/ResourcePatch;\n"
for i, get in enumerate(names):
    init += f"    const/16 v1, {i}\n    invoke-static {{}}, Ldev/jason/gboardpatches/patches/gboard/registry/GboardPatchRegistryKt;->{get}()Lapp/morphe/patcher/patch/ResourcePatch;\n    move-result-object v2\n    aput-object v2, v0, v1\n"
s = (
    s[: s.index("    const/16 v0, 0x2f")]
    + init
    + s[s.rindex("    aput-object v2, v0, v1") + len("    aput-object v2, v0, v1") :]
)
P("main", cat.relative_to("main")).write_text(s)
for f in P("core").rglob("*.smali"):
    if not f.name.endswith(
        (
            "SettingsFeature.smali",
            "SettingsTextCatalog.smali",
            "SettingsActivity.smali",
            "RestorePreviewFeature.smali",
            "RestoreConfirmFeature.smali",
            "RestoreResultFeature.smali",
        )
    ):
        continue
    s = f.read_text()
    lines = s.splitlines(True)
    for i, l in enumerate(lines):
        if (
            l.strip().startswith("const-string")
            and "Gboard" in l
            and "://" not in l
            and "github.com" not in l
        ):
            lines[i] = re.sub(
                r"(?<![a-zA-Z0-9_])Gboard(?:Wu| Patches)?(?![a-zA-Z0-9_])",
                lambda x: r"Aura Board",
                l,
            )
    if "".join(lines) != s:
        P("runtime", f.name).write_text("".join(lines))
f = root / "features/packagerename/GboardPackageRenameResourcePatchKt.smali"
s = f.read_text()
for anchor, call in [
    (
        "    .line 103\n    invoke-virtual {v0}, Ljava/io/File;->isFile()Z",
        "{v0, p1}, Lapp/pritam/brand/Brand;->values(Ljava/io/File;Ljava/lang/String;)V",
    ),
    (
        "    .line 117\n    new-instance p1, Ljava/io/StringWriter;",
        "{v3, p1}, Lapp/pritam/brand/Brand;->labels(Lorg/w3c/dom/Document;Ljava/lang/String;)V",
    ),
]:
    assert s.count(anchor) == 1
    s = s.replace(anchor, "    invoke-static " + call + "\n\n" + anchor)
f.write_text(s)
compile_addons()
java("Select")
java("Rename")
assemble("main", "filtered.dex")
assemble("runtime", "settings.dex")

prepare()
assemble("lights", "lights.dex")
for output, source, addon in [
    ("patches.dex", "filtered.dex", "dex/classes.dex"),
    ("extension.dex", "core.dex", "settings.dex"),
]:
    P(output).unlink(missing_ok=True)
    java("Join", output, source, addon)

version = P("../VERSION").read_text().strip()
out = P("Aura-Board-" + version + ".mpp")
files = {str(i.relative_to("cls")): i.read_bytes() for i in P("cls").rglob("*.class")}
files["extensions/prism.rve"] = P("lights.dex").read_bytes()
files["extensions/gboard-patches.rve"] = P("extension.dex").read_bytes()
files["classes.dex"] = P("patches.dex").read_bytes()
files["META-INF/MANIFEST.MF"] = (
    "\r\n".join(
        [
            "Manifest-Version: 1.0",
            "Name: Aura Board",
            "Description: RGB keyboard patches based on Gboard Patches 5.2.0.",
            "Version: " + version,
            "Timestamp: 1798297200000",
            "Source: https://github.com/PritamLabs/Aura-Board",
            "Author: PritamLabs and Jason Wu (upstream)",
            "Contact: https://github.com/PritamLabs/Aura-Board/issues",
            "Website: https://github.com/PritamLabs/Aura-Board",
            "License: GPLv3",
            "Patcher-Version: 2.6.0",
            "",
            "",
        ]
    )
).encode()
with ZipFile(out, "w") as target:
    for name in sorted(set(base.namelist()) | set(files)):
        if (
            name.startswith(
                ("lan-ftp-res/", "web-clipboard-assets/", "web-clipboard-res/")
            )
            or name in omit
        ):
            continue
        target.writestr(
            ZipInfo(name, (2026, 12, 26, 15, 0, 0)),
            files[name] if name in files else base.read(name),
            compress_type=ZIP_DEFLATED,
        )
subprocess.run(["python3", "../verify.py", str(out)], check=True)
checksum = hashlib.sha256(out.read_bytes()).hexdigest() + "  " + str(out) + "\n"
P("SHA256SUMS").write_text(checksum)
print(checksum)
