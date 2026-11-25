# Backwards migration — Lean 4.33.0

Branch: adapter/backwards-migration. Base: 832e8032b825cc777c590e8ac02adea71e81626f. Main remains the 4.36 reference.

All ten Mathlib declaration names are present at db584cd6d46c92f209a44c0f1c829460d327499d. Atlas's earliest inspected Ramanujan module uses Lean 4.34.1. A toolchain-only downgrade is therefore not sufficient.

The recipe fetches the exact registered Atlas source and license, verifies the Git blob hashes, retains the numerical declaration bodies byte-for-byte, changes imports to Mathlib, and drops the finite-place and Selberg tail outside the registered interface. It creates one isolated provider named atlas at vendor/atlas-ramanujan-4.33. No duplicate or shadow endpoint is imported. Exact-type and axiom equivalence is pending; this is not a certified replacement.

## Netcup work lane only

From a clean checkout in the persistent authorized workspace, with the pinned toolchain and dependency cache:

```sh
python3 migration/materialize_atlas.py
lake update
python3 migration/check_dependencies.py
lake build RamanujanSupply
lake env lean audit/EndpointChecks.lean
lake env lean audit/GL1CompatibilitySmoke.lean
```

Retain the generated provider source, materialization record, resolved manifest, exact source hashes, theorem types and axiom results. On a mismatch stop; no local Lean/Lake or kernel audits, no GitHub Lean compilation. No publication before matching Netcup final pass and receipt verification.

The new GL1 smoke tests the implication from explicit Dirichlet norm compatibility to GeneralizedRamanujanFor. Actual NSE-family realization remains open. The broad Mathlib import is a deliberate first-port choice; optimize only after external work pass.

For finalization, pin the generated provider source and its full file hashes, resolved downstream manifest and clean exact source commit in the Netcup receipt. The work-lane materialization record is not by itself a final receipt. Inspect all exact declaration types and transitive axioms before any identity certification.
