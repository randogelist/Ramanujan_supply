#!/usr/bin/env python3
"""Static downstream manifest check; no Lean/Lake calls."""
from pathlib import Path
from hashlib import sha256
import json
root = Path(__file__).resolve().parents[1]
expected = json.loads((root / "imports/EXPECTED_DEPENDENCIES.json").read_text())
manifest = json.loads((root / "lake-manifest.json").read_text())
actual = {p["name"]: p for p in manifest["packages"]}
want = {p["name"]: p for p in expected["expected_packages"]}
if set(actual) != set(want):
    raise SystemExit(f"Package-set mismatch: missing={set(want)-set(actual)}, extra={set(actual)-set(want)}")
for name, pin in want.items():
    p = actual[name]
    if pin["type"] == "path":
        path = p.get("dir", p.get("path"))
        if p.get("type") != "path" or path is None or (root/path).resolve() != (root/pin["path"]).resolve():
            raise SystemExit(f"{name}: provider path mismatch")
        receipt = json.loads((root/pin["path"]/"MATERIALIZATION.json").read_text())
        if receipt["commit"] != pin["source_commit"] or receipt["upstream_blob"] != pin["upstream_blob"]:
            raise SystemExit(f"{name}: provider provenance mismatch")
        if sha256((root/pin["path"]/receipt["source_path"]).read_bytes()).hexdigest() != receipt["candidate_module_sha256"]:
            raise SystemExit(f"{name}: provider source hash mismatch")
    elif p.get("type") != "git" or p.get("rev") != pin["rev"]:
        raise SystemExit(f"{name}: revision mismatch: {p.get('rev')} vs {pin['rev']}")
    elif p.get("url", "").removesuffix(".git").rstrip("/") != pin["url"].removesuffix(".git").rstrip("/"):
        raise SystemExit(f"{name}: repository URL mismatch")
print("Static dependency-pin check passed; not a Lean verification receipt.")
