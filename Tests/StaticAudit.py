#!/usr/bin/env python3
"""Offline audit. Reads the provided export as data; never executes its Lua."""
import collections
import pathlib
import re
import subprocess
import sys
import tempfile
import zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
files = [ROOT / "Main.client.lua", ROOT / "UILibrary.lua", ROOT / "Integration.lua",
         *sorted((ROOT / "Modules").glob("*.lua"))]
main = files[0].read_text()
loader = main.split("local ModulePaths = {", 1)[1].split("}", 1)[0]
names = set(re.findall(r"^\s*(\w+)\s*=", loader, re.M))
inactive = {"AutoMinigames"}
inventory = {p.stem for p in files[3:]}
assert len(inventory) == 29
assert len(names) == 28
assert not {"AutoCosmic", "AutoHop"} & inventory
assert names.isdisjoint(inactive)
assert names | inactive == inventory
assert not any(not f.read_bytes().strip() or b"\0" in f.read_bytes() for f in files)
print(f"Module inventory: {len(inventory)} source files, {len(names)} active registrations, {len(inactive)} archived module")
for f in files:
    for name in re.findall(r'\bgetMod\(\s*"([^"]+)"', f.read_text()):
        assert name in names, f"{f.name}: undeclared local module {name}"
print("Literal local module references: all declared")
bootstrap = ROOT / "Bootstrap.lua"
source = bootstrap.read_text()
manifest = re.findall(r'"(\w+)"', source.split("local names = {", 1)[1].split("}", 1)[0])
assert len(manifest) == len(names) and set(manifest) == names, "Bootstrap module manifest drift"
support = re.findall(r'"([^"]+\.lua)"', source.split("local paths = {", 1)[1].split("}", 1)[0])
expected = {"Integration.lua", "ReferenceGUI.lua", "UILibrary.lua", "Main.client.lua", "Client/ServerDirectoryPanel.lua"}
assert set(support) == expected and len(support) == len(expected)
assert all((ROOT / path).is_file() for path in support)
assert re.search(r'local revision = "[a-f0-9]{40}"', source)
for path in ROOT.rglob("*.lua"):
    content = path.read_text(encoding="utf-8")
    assert content.strip() and not re.search(r"^(?:<<<<<<<|=======|>>>>>>>)|[\x00\ufffd]", content, re.M), path
    if path.parent.name in {"Client", "Server", "Tests"}:
        subprocess.run(["texluac", "-p", str(path)], check=True)
print(f"Bootstrap manifest matches all {len(names)} modules and {len(support)} support scripts; client, server and test files parsed")
subprocess.run(["texluac", "-p", str(bootstrap)], check=True)
print("Bootstrap: standard Lua parser accepted; remote execution not tested")
files.append(ROOT / "ReferenceGUI.lua")
blocked = re.compile(r"https?://|\b(?:loadstring|HttpGet(?:Async)?|HttpPost(?:Async)?|http_request|queue_on_teleport|setclipboard)\b|\bsyn\.request\b|\brequest\s*\(|:(?:Kick|Shutdown)\s*\(", re.I)
direct = normalized = 0
for f in files:
    src = f.read_text()
    assert not blocked.search(src), str(f)
    run = subprocess.run(["texluac", "-p", str(f)], capture_output=True)
    if run.returncode == 0:
        direct += 1
        continue
    # Structural approximation only, not executable code or compiler validation.
    src = re.sub(r"\bcontinue\b", "do end", src)
    src = re.sub(r"(?<![=])(?:\+|-|\*|/|%|\^|\.\.)=", "=", src)
    with tempfile.TemporaryDirectory() as tmp:
        check = pathlib.Path(tmp) / "temporary.lua"
        check.write_text(src)
        subprocess.run(["texluac", "-p", str(check)], check=True)
    normalized += 1
print(f"Executable source: {len(files)} files checked; {direct} Lua 5.3 parses, {normalized} approximated Luau structural checks")
print("Explicit external request/remote execution/forced shutdown pattern scan: no matches")
alternate = re.compile(r"\b(?:WebSocket|HttpRequest|RequestAsync|PostAsync|GetAsync|loadfile|dofile)\b|\brequire\s*\(\s*(?:\d+|[\"'])", re.I)
assert not any(alternate.search(f.read_text()) for f in files)
print("Alternate explicit transport, disk code execution, and literal remote/module-ID requires: no matches")

if len(sys.argv) > 1:
    with zipfile.ZipFile(sys.argv[1]) as z:
        manifest = max(n for n in z.namelist() if n.endswith("/instances.lua"))
        folder = manifest.rsplit("/", 1)[0]
        rows = re.findall(r'^\s*\{(\d+),\s*(\d+),\s*"([^"\\]*)",\s*"((?:[^"\\]|\\.)*)"(?:,\s*"((?:[^"\\]|\\.)*)")?(?:,\s*([^}]*))?\},?$', z.read(manifest).decode(errors="replace"), re.M)
        children = collections.defaultdict(list)
        for row in rows:
            children[(row[1], row[3])].append(row)
        root = next(r for r in rows if r[1]=="0" and r[2]=="DataModel")
        rs = children[(root[0],"ReplicatedStorage")][0]
        paths = [
            "client.legacyControllers.ReelController",
            "client.legacyControllers.DataController",
            "client.legacyControllers.InventoryController",
            "client.legacyControllers.CurrencyController",
            "client.modules.legacyLocalPlayerData",
            "client.modules.ui.Backpack.itemDisplayInfo",
            "packages.Net",
            "shared.modules.library",
            "shared.modules.library.fish",
            "shared.modules.library.rods",
            "shared.modules.library.rods.enchants",
            "shared.modules.library.items",
            "shared.modules.SharedDataHelper",
            "shared.modules.fishing.mutations",
            "shared.utils.FischUtils",
            "client.controllers.DataController",
        ]
        filenames = set(z.namelist())
        matched = 0
        for p in paths:
            row = rs
            for part in p.split("."):
                matches = children.get((row[0],part), [])
                if not matches:
                    row = None
                    break
                row = matches[0]
            matched += bool(row and row[2]=="ModuleScript" and row[4] and folder + "/" + row[4] in filenames)
        print(f"Latest hierarchy: {folder}, {len(rows):,} instances")
        print(f"Existing client-module paths: {matched}/{len(paths)} matched with source files")
        print("Path matches do not demonstrate server-side support or runtime behavior.")
