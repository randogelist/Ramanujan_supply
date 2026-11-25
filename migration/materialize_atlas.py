#!/usr/bin/env python3
"""Prepare the isolated Atlas numerical provider on Netcup; no Lean/Lake calls."""
from pathlib import Path
from hashlib import sha1, sha256
from urllib.request import urlopen
import json
import os
import tempfile

ROOT = Path(__file__).resolve().parents[1]
TARGET = ROOT / "vendor/atlas-ramanujan-4.33"
REPOSITORY = "facebookresearch/atlas-lean"
COMMIT = "eff4ed5db9cb3ca7a44d17d258aa962f69ed69a1"
SOURCE = "MathlibExt/NumberTheory/ModularForms/RamanujanExponent.lean"
SOURCE_BLOB = "d9c167e66b88b4f8051e22b0df1db96d786222f5"
LICENSE_BLOB = "010649b7a667d0a6ac6ae9ad56e45102a51a86dd"
NOTICE_BLOB = "ca1013332f0dc08b69faead4a878f4587954c024"
TOOLCHAIN = "leanprover/lean4:v4.33.0"
MATHLIB = "db584cd6d46c92f209a44c0f1c829460d327499d"
START = "/-- **Family of local exponents.**"
STOP = "/-- **Hecke bound from a Satake pair at a finite place.**"
NAMESPACE = "MathlibExt.NumberTheory.RamanujanExponent"

def git_blob(data):
    return sha1(b"blob " + str(len(data)).encode("ascii") + b"\0" + data).hexdigest()

def fetch(path, expected):
    url = f"https://raw.githubusercontent.com/{REPOSITORY}/{COMMIT}/{path}"
    with urlopen(url, timeout=60) as response:
        data = response.read(2_000_001)
    if len(data) > 2_000_000 or git_blob(data) != expected:
        raise RuntimeError(f"Pinned source blob mismatch: {path}")
    return data

def main():
    original = fetch(SOURCE, SOURCE_BLOB)
    license_bytes = fetch("LICENSE", LICENSE_BLOB)
    notice_bytes = fetch("NOTICE", NOTICE_BLOB)
    source = original.decode("utf-8")
    if source.count(START) != 1 or source.count(STOP) != 1:
        raise RuntimeError("Source slice boundaries changed")
    begin, end = source.index(START), source.index(STOP)
    if begin >= end:
        raise RuntimeError("Invalid slice")
    numerical = source[begin:end]
    header = source.split("\n\n/-\n# Local-exponent", 1)[0]
    if not header.startswith("/-\nCopyright") or not header.endswith("-/"):
        raise RuntimeError("Unexpected copyright header")
    for decl in (
        "structure LocalExponentFamily", "def GeneralizedRamanujanFor",
        "def ramanujanExponentOf", "theorem ramanujanExponentOf_eq_zero_iff",
        "def IsAdmissible", "theorem isAdmissible_iff_ramanujanExponentOf_le",
        "def IsSatakePair", "theorem hecke_norm_le_two_mul_rpow_of_isSatakePair",
    ):
        if decl not in numerical:
            raise RuntimeError(f"Missing registered declaration: {decl}")
    adapted = (
        header + "\n\n/-\n"
        + "Lean 4.33 numerical-only provider backport; declaration bodies retained.\n"
        + f"Upstream: {REPOSITORY}@{COMMIT}; blob {SOURCE_BLOB}.\n"
        + "Finite-place wrapper and Selberg-specific tail intentionally omitted.\n"
        + "No claim of genuine automorphic realization or generalized Ramanujan.\n"
        + "-/\nmodule\n\npublic import Mathlib\n\n@[expose] public section\n\n"
        + f"namespace {NAMESPACE}\n\n" + numerical + f"end {NAMESPACE}\n"
    ).encode("utf-8")
    package = (
        'name = "atlas"\nversion = "0.1.0"\ndefaultTargets = ["MathlibExt"]\n\n'
        '[[require]]\nname = "mathlib"\n'
        'git = "https://github.com/leanprover-community/mathlib4.git"\n'
        f'rev = "{MATHLIB}"\n\n'
        '[[lean_lib]]\nname = "MathlibExt"\n'
    ).encode("utf-8")
    receipt = {
        "status": "MATERIALIZED_SOURCE_ONLY_NOT_COMPILED",
        "repository": REPOSITORY, "commit": COMMIT, "source_path": SOURCE,
        "upstream_blob": SOURCE_BLOB, "license_blob": LICENSE_BLOB, "notice_blob": NOTICE_BLOB,
        "toolchain": TOOLCHAIN, "mathlib": MATHLIB,
        "retained_slice_sha256": sha256(numerical.encode("utf-8")).hexdigest(),
        "candidate_module_git_blob": git_blob(adapted),
        "candidate_module_sha256": sha256(adapted).hexdigest(),
        "omitted": ["finite-place wrapper", "Selberg-specific tail"],
        "lean_execution": "NONE",
    }
    files = {
        SOURCE: adapted, "LICENSE": license_bytes, "NOTICE": notice_bytes,
        "lean-toolchain": (TOOLCHAIN + "\n").encode(),
        "lakefile.toml": package,
        "MathlibExt.lean": b"module\npublic import MathlibExt.NumberTheory.ModularForms.RamanujanExponent\n",
        "MATERIALIZATION.json": (json.dumps(receipt, indent=2) + "\n").encode(),
    }
    TARGET.parent.mkdir(parents=True, exist_ok=True)
    if TARGET.exists():
        for path, data in files.items():
            if not (TARGET / path).is_file() or (TARGET / path).read_bytes() != data:
                raise RuntimeError(f"Existing provider differs: {path}; preserve it.")
    else:
        with tempfile.TemporaryDirectory(dir=TARGET.parent, prefix=".atlas-stage-") as tmp:
            staging = Path(tmp) / "provider"
            for path, data in files.items():
                dest = staging / path
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_bytes(data)
            os.rename(staging, TARGET)
    print(json.dumps(receipt, indent=2))

if __name__ == "__main__":
    main()
