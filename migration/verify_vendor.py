#!/usr/bin/env python3
"""Verify tracked source bytes against Git-pinned migration metadata; no Lean/Lake."""
from hashlib import sha1, sha256
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parents[1]

def verify():
    lock = json.loads((ROOT / "migration/SOURCE_LOCK.json").read_text())
    expected = {"MathlibExt/NumberTheory/ModularForms/RamanujanExponent.lean",
                "LICENSE", "NOTICE", "lean-toolchain", "lakefile.toml",
                "MathlibExt.lean", "MATERIALIZATION.json"}
    provider = ROOT / lock["provider_path"]
    rows = lock["files"]
    if {row["path"] for row in rows} != expected or len(rows) != len(expected):
        raise SystemExit("Unexpected provider source file set")
    for row in rows:
        p = provider / row["path"]
        if p.is_symlink() or not p.is_file() or not p.resolve().is_relative_to(provider.resolve()):
            raise SystemExit(f"Missing or invalid source path: {p}")
        data = p.read_bytes()
        blob = sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
        if (len(data), sha256(data).hexdigest(), blob) != (row["bytes"], row["sha256"], row["git_blob"]):
            raise SystemExit(f"Source hash mismatch: {row['path']}")
    if (ROOT / "lean-toolchain").read_text().strip() != lock["toolchain"]:
        raise SystemExit("Root toolchain mismatch")
    seen = {p.relative_to(provider).as_posix() for p in provider.rglob("*.lean")
            if ".lake" not in p.relative_to(provider).parts}
    if seen != {p for p in expected if p.endswith(".lean")}:
        raise SystemExit(f"Unexpected provider Lean source: {seen}")
    print("Tracked vendor source hashes match; no Lean verification has occurred.")

if __name__ == "__main__":
    verify()
