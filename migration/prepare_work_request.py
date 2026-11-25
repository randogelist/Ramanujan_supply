#!/usr/bin/env python3
"""Prepare an exact Git snapshot + existing relay request. Never submit or compile."""
import argparse
import io
import json
import re
import subprocess
import tarfile
from pathlib import Path, PurePosixPath

ROOT = Path(__file__).resolve().parents[1]
SPEC = json.loads((ROOT / "migration/NETCUP_HANDOFF.json").read_text())

def git(*args):
    return subprocess.check_output(["git", "-C", str(ROOT), *args])

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--commit", required=True, help="Exact 40-hex source revision")
    p.add_argument("--output-root", required=True, type=Path,
                   help="Staging directory OUTSIDE the live RH-Spine checkout")
    a = p.parse_args()
    if not re.fullmatch(r"[0-9a-f]{40}", a.commit):
        p.error("Exact commit required")
    if git("rev-parse", "HEAD").decode().strip() != a.commit:
        p.error("Use the staging script from the selected exact source checkout")
    if git("status", "--porcelain", "--untracked-files=no"):
        p.error("Tracked checkout must be clean")
    request_id = "RAMANUJAN-433-" + a.commit[:20]
    rel = PurePosixPath("gpt-requests") / request_id
    out = a.output_root.resolve() / str(rel)
    if out.exists():
        p.error("Request already exists; preserve it, do not overwrite")
    payload = out / "project"
    raw = git("archive", "--format=tar", a.commit)
    with tarfile.open(fileobj=io.BytesIO(raw), mode="r:") as tar:
        members = tar.getmembers()
        for member in members:
            path = PurePosixPath(member.name)
            if path.is_absolute() or ".." in path.parts or not (member.isdir() or member.isfile()):
                p.error("Unsafe Git archive entry: " + member.name)
        payload.mkdir(parents=True)
        for member in members:
            path = payload / member.name
            if member.isdir():
                path.mkdir(parents=True, exist_ok=True)
            else:
                path.parent.mkdir(parents=True, exist_ok=True)
                with tar.extractfile(member) as source:
                    path.write_bytes(source.read())
    # The archive is exact committed source, not a mutable .lake cache or Git directory.
    subprocess.run(["python3", str(payload / "migration/verify_vendor.py")], check=True)
    subprocess.run(["python3", str(payload / "migration/check_dependencies.py")], check=True)
    for audit in SPEC["audit_files"]:
        if not (payload / audit).is_file():
            p.error("Missing audit: " + audit)
    request = {
        "schema": "netcup-gpt-work-request-v1",
        "request_id": request_id,
        "operation": "LEAN_PROJECT_WORK_PASS",
        "payload_relative_path": str(rel / "project"),
        "source_repository": SPEC["source_repository"],
        "source_commit": a.commit,
        "source_mode": "EXACT_COMMIT",
        "expected_toolchain": SPEC["expected_toolchain"],
        "expected_mathlib_commit": SPEC["expected_mathlib_commit"],
        "build_targets": SPEC["build_targets"],
        "audit_files": SPEC["audit_files"],
        "run_mathlib_cache_get": SPEC["run_mathlib_cache_get"],
        "timeout_seconds": SPEC["timeout_seconds"],
        "evidence_limit": SPEC["evidence_limit"],
    }
    (out / "request.json").write_text(json.dumps(request, indent=2) + "\n")
    print(f"Prepared only: {out}")
    print("No POST, workflow dispatch, Git push, Lean, or Lake was performed.")

if __name__ == "__main__":
    main()
