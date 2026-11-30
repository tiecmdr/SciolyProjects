"""Prepare the TI Program Editor body with explicit statement separators."""

from pathlib import Path


DIRECTORY = Path(__file__).resolve().parent


def make_paste_body(source):
    lines = [line.strip() for line in source.splitlines() if line.strip()]
    if lines[:2] != ["Define thermo()=", "Prgm"] or lines[-1] != "EndPrgm":
        raise ValueError("Expected the thermo() program wrapper")
    for line in lines[2:-1]:
        if line.startswith("Local "):
            names = [name.strip().lower() for name in line[6:].split(",")]
            if "eff" in names:
                raise ValueError("Local name eff conflicts with TI's built-in eff()")
    return ":".join(lines[2:-1])


if __name__ == "__main__":
    source = (DIRECTORY / "thermo.tibasic").read_text(encoding="ascii")
    output = DIRECTORY / "thermo_paste.txt"
    output.write_bytes(make_paste_body(source).encode("ascii"))
    print(f"Prepared {output.name}: body only, colon separators, no line breaks.")
