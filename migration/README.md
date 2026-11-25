# Backwards migration — Lean 4.33.0

The isolated numerical Atlas provider is now tracked in vendor/atlas-ramanujan-4.33. Its original upstream source, LICENSE and NOTICE were checked against their Git blob hashes. The declaration slice is unchanged; the original imports and unrelated finite-place/Selberg tail were replaced or omitted as documented in BACKPORT.json. The resulting candidate is a single provider revision, not an additional shadow module. All seven provider files are hash-pinned in SOURCE_LOCK.json. The upstream 4.36 reference on main is unchanged.

## Netcup work lane only

From an exact branch checkout in the authorized persistent Netcup environment:

```sh
python3 migration/verify_vendor.py
lake update
python3 migration/check_dependencies.py
lake build RamanujanSupply
lake env lean audit/EndpointChecks.lean
lake env lean audit/GL1CompatibilitySmoke.lean
```

The source materializer is optional for reconstructing or comparing against the original upstream bytes, not needed in the normal build lane. Use the static verifier before dependency resolution and before finalization. Preserve the exact resolved downstream manifest, build diagnostics, type and transitive axiom reports, source-tree and binary hashes. No local Lean/Lake execution, no local kernel audits, no GitHub compilation. The work lane is not a final receipt.

The static source lock is not proof of elaboration or exact kernel type equivalence. The GL1 smoke tests an explicitly conditional implication; the genuine NSE-family compatibility and generalized Ramanujan remain open.
