from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
import base64, io, json, shutil


def prepare():
    shutil.copytree("../runtime", "lights", dirs_exist_ok=True)
    template = Path("lights/Archives.smali")
    src = template.read_text()
    names = ["Rainbow Wave", "Polar Silk", "Solar Flare", "Mint Orbit", "Violet Nova"]
    for index, name in enumerate(names):
        (folder,) = Path("../themes").glob(str(index) + "-*")
        meta = json.loads((folder / "metadata.json").read_text())
        assert meta["name"] == "Aura Board · " + name
        assert meta["id"] == "prem_matte21_" + str(
            index
        )  # preserve existing selections
        buf = io.BytesIO()
        with ZipFile(buf, "w") as z:
            for file in ("metadata.json", "style.css", "border.css"):
                z.writestr(
                    ZipInfo(file),
                    (folder / file).read_bytes(),
                    compress_type=ZIP_DEFLATED,
                )
        token = "@skin" + str(index) + "@"
        assert src.count(token) == 1
        src = src.replace(token, base64.b64encode(buf.getvalue()).decode())
    template.write_text(src)
