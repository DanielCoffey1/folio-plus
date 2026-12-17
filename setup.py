"""Per-user integration for Omarchy's Lua desktop."""
from pathlib import Path
import sys
import json
import configparser
import os
import io
import tempfile
import subprocess
import signal
import fcntl
from contextlib import contextmanager


def atomic(path, data, mode=None):
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, name = tempfile.mkstemp(dir=path.parent)
    try:
        with os.fdopen(fd, "wb") as out:
            out.write(data if isinstance(data, bytes) else data.encode())
            os.fchmod(out.fileno(), mode if mode is not None else
                      (path.stat().st_mode & 0o777 if path.exists() else 0o600))
            out.flush()
            os.fsync(out.fileno())
        os.replace(name, path)
    finally:
        Path(name).unlink(missing_ok=True)


def validate():
    if os.environ.get("HYPRLAND_INSTANCE_SIGNATURE"):
        subprocess.run(["hyprctl", "reload"], check=True)
        result = subprocess.check_output(["hyprctl", "configerrors"], text=True).strip()
        if result:
            raise RuntimeError(result)


@contextmanager
def transaction():
    state.mkdir(parents=True, exist_ok=True, mode=0o700)
    with (state / "lock").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        originals = {}
        for path in (binary, desktop, prefs, bindings, backup, state / "original.conf", state / "setup.py"):
            if path.is_symlink():
                sys.exit(f"Refusing to replace a symlink: {path}")
            originals[path] = (path.read_bytes(), path.stat().st_mode & 0o777) if path.exists() else None
        try:
            validate()
            yield
            validate()
        except BaseException:
            for path, old in originals.items():
                if old is None:
                    path.unlink(missing_ok=True)
                elif not path.exists() or path.read_bytes() != old[0]:
                    atomic(path, *old)
            if os.environ.get("HYPRLAND_INSTANCE_SIGNATURE"):
                subprocess.run(["hyprctl", "reload"], check=False)
            raise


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
    stream = io.StringIO()
    config.write(stream, space_around_delimiters=False)
    atomic(prefs, stream.getvalue())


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
        atomic(backup, json.dumps({
            "desktop": desktop.read_text() if desktop.exists() else None,
            "prefs": {k: config["General"].get(k) for k in settings},
            "had_config": prefs.exists()
        }))
        if prefs.exists():
            atomic(state / "original.conf", prefs.read_bytes())
        config["General"].update(settings)
        write_config(config)
    binary.parent.mkdir(parents=True, exist_ok=True)
    atomic(binary, Path("build/folio-plus").read_bytes(), 0o755)
    atomic(state / "setup.py", Path(__file__).read_bytes())
    desktop.parent.mkdir(parents=True, exist_ok=True)
    atomic(desktop, launcher.replace("Exec=folio %U", f'Exec="{binary}" %U'))
    if line not in text:
        atomic(bindings, text + line)


def uninstall():
    saved = json.loads(backup.read_text())
    atomic(bindings, bindings.read_text().replace(line, ""))
    if desktop.exists() and str(binary) in desktop.read_text():
        if saved["desktop"] is None:
            desktop.unlink()
        else:
            atomic(desktop, saved["desktop"])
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
    def interrupted(signum, frame):
        raise KeyboardInterrupt
    signal.signal(signal.SIGTERM, interrupted)
    with transaction():
        {"install": install, "uninstall": uninstall}[sys.argv[1]]()
