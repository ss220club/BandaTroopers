"""Import missing original PR119 states, preserving every existing frame and timing.

Usage: python import_sprites.py --source-root <pinned checkout> --root <target>
Requires Pillow. No image resampling, recolouring or substitute states.
"""
import argparse
import hashlib
import json
import math
import re
from pathlib import Path

from PIL import Image, PngImagePlugin

SOURCE_COMMIT = "23ed791ab2c8c33218c1fcd49872b1b02c3e2a40"
FILES = [
    "icons/mob/humans/onmob/head_1.dmi",
    "icons/mob/humans/onmob/suit_1.dmi",
    "icons/obj/items/clothing/cm_hats.dmi",
    "icons/obj/items/clothing/cm_suits.dmi",
    "icons/obj/items/clothing/suits.dmi",
    "icons/obj/items/weapons/guns/guns_by_faction/upp.dmi",
    "icons/obj/items/weapons/guns/ammo_by_faction/upp.dmi",
    "icons/obj/items/weapons/guns/attachments/stock.dmi",
    "icons/mob/humans/onmob/items_lefthand_1.dmi",
    "icons/mob/humans/onmob/items_righthand_1.dmi",
    "icons/mob/humans/onmob/back.dmi",
    "icons/mob/humans/onmob/suit_slot.dmi",
    "icons/mob/humans/onmob/clothing/suit_storage/guns_by_type/assault_rifles.dmi",
    "icons/obj/items/weapons/guns/lineart.dmi",
]


def read_dmi(path):
    with Image.open(path) as raw:
        text = raw.info["Description"]
        image = raw.convert("RGBA")
    width = int(re.search(r"\bwidth = (\d+)", text).group(1))
    height = int(re.search(r"\bheight = (\d+)", text).group(1))
    parts = re.split(r'(?m)^state = ', text.replace("\r\n", "\n"))
    header = parts[0]
    states = {}
    offset = 0
    columns = image.width // width
    for block in parts[1:]:
        block = block.split("# END DMI")[0].rstrip() + "\n"
        name = re.match(r'"(.*)"', block).group(1)
        count = int(re.search(r"dirs = (\d+)", block).group(1)) * int(
            re.search(r"frames = (\d+)", block).group(1)
        )
        frames = []
        for index in range(offset, offset + count):
            x, y = index % columns * width, index // columns * height
            frames.append(image.crop((x, y, x + width, y + height)))
        states[name] = ("state = " + block, frames)
        offset += count
    return header, width, height, columns, states


def fingerprint(state):
    block, frames = state
    return hashlib.sha256(block.encode() + b"".join(f.tobytes() for f in frames)).hexdigest()


def merge(source_root, target_root):
    manifest_path = target_root / "modular/sorokyne_assets/source_manifest.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8")) if manifest_path.exists() else {
        "source": "https://github.com/RU-CMSS13/cmss13-pve/pull/119", "commit": SOURCE_COMMIT, "files": {}
    }
    assert manifest["commit"] == SOURCE_COMMIT
    for relative in FILES:
        source = read_dmi(source_root / relative)
        header, width, height, columns, states = read_dmi(target_root / relative)
        assert (width, height) == source[1:3], relative
        original = {name: fingerprint(state) for name, state in states.items()}
        added = {}
        ak_sheet = relative not in FILES[:5]
        for name, state in source[4].items():
            # Source sheets include visual section labels, not usable object states.
            if ak_sheet:
                if "ak4047" not in name:
                    continue
                if name in states and fingerprint(states[name]) == fingerprint(state):
                    continue
            elif name in states or name in ("SOF", "SORO/ARMY"):
                continue
            states[name] = state
            added[name] = fingerprint(state)
        if not added:
            continue
        count = sum(len(state[1]) for state in states.values())
        result = Image.new("RGBA", (columns * width, math.ceil(count / columns) * height))
        metadata = header
        index = 0
        for block, frames in states.values():
            metadata += block
            for frame in frames:
                result.paste(frame, (index % columns * width, index // columns * height))
                index += 1
        metadata += "# END DMI\n"
        info = PngImagePlugin.PngInfo()
        info.add_text("Description", metadata, zip=True)
        result.save(target_root / relative, format="PNG", pnginfo=info)
        actual = read_dmi(target_root / relative)[4]
        assert all(fingerprint(actual[name]) == digest for name, digest in original.items() if name not in added), relative
        assert all(fingerprint(actual[name]) == digest for name, digest in added.items()), relative
        manifest["files"].setdefault(relative, {}).update(added)
        print(relative, ":", ", ".join(added))
    return manifest


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source-root", type=Path, required=True)
    parser.add_argument("--root", type=Path, required=True)
    options = parser.parse_args()
    result = merge(options.source_root, options.root)
    (options.root / "modular/sorokyne_assets/source_manifest.json").write_text(
        json.dumps(result, indent=2) + "\n", encoding="utf-8"
    )
