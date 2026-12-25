# For authorized use only.
"""Read-only preflight for the PLY source checkout. Does not execute Lua."""

import argparse
import hashlib
from pathlib import Path
import sys
import time

REQUIRED_MODULES = (
    "AntiAFK", "AreaTP", "AutoBuyBait", "AutoBuyRod", "AutoCast",
    "AutoConfig", "AutoCosmic", "AutoHop", "AutoMinigames", "AutoPotion",
    "AutoQuest", "AutoQuestShady", "AutoReel", "AutoSell", "AutoShake",
    "AutoStorage", "Autos", "Config", "DisableOxygen", "ESP", "Exclusive",
    "InstantBobber", "MiscFeatures", "MiscFishing", "PerfectCatch",
    "Shop", "TeleportArea", "TeleportNPC", "TeleportZone", "Utils",
    "WalkSpeed",
)
REQUIRED_CORE = (
    "Main.client.lua", "Integration.lua", "UILibrary.lua", "ReferenceGUI.lua",
)
REQUIRED_FILES = REQUIRED_CORE + tuple(
    f"Modules/{name}.lua" for name in REQUIRED_MODULES
)


def inspect_source(root):
    """Check the expected source inventory and fingerprint its raw bytes."""
    errors = []
    digest = hashlib.sha256()
    valid = 0
    try:
        root_entries = {p.name for p in root.iterdir()}
        modules_dir = root / "Modules"
        if "Modules" not in root_entries or modules_dir.is_symlink():
            module_entries = set()
        else:
            module_entries = {p.name for p in modules_dir.iterdir()}
    except OSError as exc:
        return 0, None, [f"Cannot inspect source directory: {exc}"]

    for rel in REQUIRED_FILES:
        path = root / rel
        is_module = rel.startswith("Modules/")
        entries = module_entries if is_module else root_entries
        try:
            if path.name not in entries:
                raise ValueError("missing or incorrect filename")
            if path.is_symlink() or not path.is_file():
                raise ValueError("expected a regular source file")
            data = path.read_bytes()
            if not data.strip():
                raise ValueError("empty source file")
            if b"\x00" in data:
                raise ValueError("unexpected binary data")
            data.decode("utf-8")
        except (OSError, ValueError) as exc:
            errors.append(f"{rel}: {exc}")
            continue

        digest.update(rel.encode("utf-8") + b"\x00")
        digest.update(hashlib.sha256(data).digest())
        valid += 1

    expected = {f"{name}.lua" for name in REQUIRED_MODULES}
    for name in sorted(module_entries - expected):
        if name.lower().endswith(".lua"):
            errors.append(f"Modules/{name}: unexpected Lua module")

    return valid, digest.hexdigest() if not errors else None, errors


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--source", type=Path, default=Path(__file__).resolve().parent,
        help="Path to the checked-out PLY source (defaults to this script's directory).",
    )
    args = parser.parse_args()
    start = time.perf_counter()
    valid, fingerprint, errors = inspect_source(args.source.resolve())
    elapsed = (time.perf_counter() - start) * 1000
    print(f"[PLY] Source preflight: {valid}/{len(REQUIRED_FILES)} files ({elapsed:.1f} ms)")
    if errors:
        for error in errors:
            print(f"[PLY] ERROR: {error}", file=sys.stderr)
        return 1
    print(f"[PLY] {len(REQUIRED_MODULES)} modules and {len(REQUIRED_CORE)} core files present.")
    print(f"[PLY] Source SHA-256: {fingerprint}")
    print("[PLY] Source preflight passed. Lua was not executed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
