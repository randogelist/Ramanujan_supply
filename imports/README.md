# Imported endpoint source candidates

The project consumes exact upstream declarations through pinned Lake dependencies and the import-only module `RamanujanSupply.lean`. No upstream declaration is copied or shadowed. Upstream Git commits, source blob IDs, canonical declarations and exact expected dependency revisions are recorded in ENDPOINTS.json and EXPECTED_DEPENDENCIES.json.

The project toolchain candidate is Lean 4.36.0 to match Atlas. Mathlib is pinned to the exact revision recorded by Atlas. The complete downstream Lake manifest has not yet been resolved. This is not a compiled endpoint package and not an axiom audit.

On the authorized Netcup host only: resolve the downstream manifest, compare the resolved package revisions with EXPECTED_DEPENDENCIES.json, then build the import-only target, execute the separate audit/EndpointChecks.lean file, and preserve exact-source receipts. No local Lean/Lake/kernel execution; no GitHub Lean compilation. Any mismatch blocks evidence promotion. Do not request a Netcup final pass until the required exact theorem, type and audit surfaces are specified.

The finite abelian additive character results require the explicit additive/multiplicative transport to the Dirichlet unit group. They do not construct NSE provenance coordinates, a skew main term, or a GRH error estimate. Generalized Ramanujan remains open for the unidentified NSE family.
