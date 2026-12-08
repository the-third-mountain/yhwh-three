"""Load the Three visual layer in the shared El desktop."""

import os
from pathlib import Path
import shutil
import sys

ROOT = Path(__file__).resolve().parent


def main():
    args = sys.argv[1:]
    if any(option in args for option in ("-h", "--help")):
        print("yhwh-three — Open the spatial filesystem interface\n\nUsage: yhwh-three [PATH] [--root PATH]")
        return 0
    if "--version" in args:
        print("0.1.0")
        return 0
    el = shutil.which("yhwh-el")
    if el is None:
        print("yhwh-three: Install yhwh-el and put it on PATH.", file=sys.stderr)
        return 127
    env = {**os.environ, "YHWH_THREE_EFFECTS": str(ROOT / "app/renderer.js")}
    if args and not args[0].startswith("-"):
        env["YHWH_THREE_OPEN"] = str(Path(args.pop(0)).resolve())
    else:
        env.pop("YHWH_THREE_OPEN", None)
    if env.get("YHWH_TAB") and not any(arg == "--tab" or arg.startswith("--tab=") for arg in args):
        args = [*args, "--tab", env["YHWH_TAB"]]
    os.execve(el, [el, "--three", *args], env)


if __name__ == "__main__":
    sys.exit(main())
