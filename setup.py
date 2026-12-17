"""Per-user integration for Omarchy's Lua desktop."""
from pathlib import Path
import shutil
import sys
import json
import configparser
import os

home = Path.home()
state = home / ".local/state/folio-plus"
binary = home / ".local/bin/folio-plus"
desktop = home / ".local/share/applications/folio.desktop"
bindings = home / ".config/hypr/bindings.lua"
prefs = home / ".config/folio/folio.conf"
backup = state / "original.json"
line = f'\no.rebind("SUPER + SHIFT + F", "File manager", {{ launch = "{binary}" }}) -- folio-plus\n'
settings = dict(viewMode="grid", zoom="1.15", foldersFirst="true")


def read_config():
    config = configparser.ConfigParser(interpolation=None, strict=False)
    config.optionxform = str
    config.read(prefs)
    if not config.has_section("General"):
        config.add_section("General")
    return config


def write_config(config):
    prefs.parent.mkdir(parents=True, exist_ok=True)
    with prefs.open("w") as stream:
        config.write(stream, space_around_delimiters=False)


def install():
    if not bindings.is_file() or any(p.is_symlink() for p in (desktop, binary, prefs)):
        sys.exit("Expected standard Folio paths and Omarchy Lua bindings.")
    text = bindings.read_text()
    config = read_config()
    launcher = Path("/usr/share/applications/folio.desktop").read_text()
    if "Exec=folio %U" not in launcher:
        sys.exit("Unexpected Folio desktop entry.")
    if not backup.exists():
        if binary.exists():
            sys.exit(f"Already exists: {binary}")
        state.mkdir(parents=True, exist_ok=True)
        backup.write_text(json.dumps({
            "desktop": desktop.read_text() if desktop.exists() else None,
            "prefs": {k: config["General"].get(k) for k in settings},
            "had_config": prefs.exists()
        }))
        if prefs.exists():
            shutil.copy2(prefs, state / "original.conf")
        config["General"].update(settings)
        write_config(config)
    binary.parent.mkdir(parents=True, exist_ok=True)
    tmp = state / "new-binary"
    shutil.copy2("build/folio-plus", tmp)
    os.replace(tmp, binary)
    shutil.copy2(__file__, state / "setup.py")
    desktop.parent.mkdir(parents=True, exist_ok=True)
    desktop.write_text(launcher.replace("Exec=folio %U", f'Exec="{binary}" %U'))
    if line not in text:
        bindings.write_text(text + line)


def uninstall():
    saved = json.loads(backup.read_text())
    bindings.write_text(bindings.read_text().replace(line, ""))
    if desktop.exists() and str(binary) in desktop.read_text():
        if saved["desktop"] is None:
            desktop.unlink()
        else:
            desktop.write_text(saved["desktop"])
    if prefs.exists():
        config = read_config()
        for key, old in saved["prefs"].items():
            if config["General"].get(key) == settings[key]:
                if old is None:
                    config["General"].pop(key, None)
                else:
                    config["General"][key] = old
        if not saved["had_config"] and not config["General"] and len(config.sections()) == 1:
            prefs.unlink()
        else:
            write_config(config)
    binary.unlink(missing_ok=True)
    backup.unlink()
    print("Restored the previous Files launcher and shortcut.")


if __name__ == "__main__":
    {"install": install, "uninstall": uninstall}[sys.argv[1]]()
