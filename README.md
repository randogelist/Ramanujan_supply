# Ramanujan Supply

Governed downstream proof project for the arithmetic input to Navier–Stokes Fefferman B.

## Formal current state

| Field | Value |
|---|---|
| Project | RAMANUJAN_SUPPLY_0001 |
| Branch | adapter/backwards-migration |
| Project goal | Prove the unramified generalized Ramanujan–Petersson condition for the genuine automorphic family required by NSE-B, with the general unitary cuspidal GL_n over Q statement as a sufficient research target. |
| Workflow authority | randogelist/workflows-paradise v1.0.0 |
| Exact provider commit | `911540d4d2909ed1a99291b609a07e242167a61a` |
| Structural phase | SPINE_CONSTRUCTION |
| Active Spine | Spine_0001 — conditional source candidate |
| Checkpoint | Spine compiled — NOT_REACHED |
| Mode | B_TIER_PREPARATION |
| Evidence | NONE (4.33 source backport prepared, not compiled) |
| Netcup work/final passes | 0 / 0 |
| Published binaries / frozen bridges / seals | 0 / 0 / 0 |

## Mathematical scope

At an unramified finite prime p, for a genuine cuspidal automorphic representation π of GL_n over Q with unitary central character, use unitary-normalized Satake parameters α_{π,j}(p). The general sufficient target is that every such parameter has absolute value 1. The NSE-specific target restricts this quantification to the genuine family actually required by the core adapter. Its identity, rank, and compatibility remain open. A restricted known case cannot replace the project target without a proved restriction. The abstract predicate must not be satisfied by arbitrarily assigning zero exponents or using an empty family.

## Canonical external identity candidate

Atlas-Lean provides a local-exponent numerical interface, not the full automorphic realization or a proof of generalized Ramanujan. The exact source and test references are in REGISTRIES.json. Preserve its canonical declaration names; do not copy or shadow endpoints. This migration branch pins Lean 4.33.0 and Mathlib commit db584cd6d46c92f209a44c0f1c829460d327499d. Main retains the 4.36 reference. The isolated Atlas numerical provider is now tracked under vendor/atlas-ramanujan-4.33, with byte-verified upstream provenance and a committed source lock. See migration/README.md. The import-only module `RamanujanSupply.lean`, `lakefile.lean`, and `imports/ENDPOINTS.json` are prepared. Six source identity groups cover the Ramanujan numerical interface, Dirichlet norm bounds, real-power injectivity, character orthogonality and finite abelian duality. All ten native Mathlib source declaration headers match across the pinned 4.33 and 4.36 revisions. Explicit type contracts for all 18 registered declarations are prepared. The downstream Lake 1.2 manifest candidate is statically pinned but not validated by Lake. Netcup compilation and audit remain pending. The existing relay-compatible handoff is prepared, not submitted. No theorem is copied or shadowed.

## Architecture and next step

The candidate research direction is the established Langlands symmetric-power reduction: unbounded compatible lifts with unitary cuspidal constituents and local bounds force the original local exponents to vanish. The existence of those lifts is an open obligation in general, not a proved input. Literature-backed specializations must be justified by a genuine family adapter.

This user-authorized adapter branch prepares backwards migration of the registered endpoints. Main is unchanged. Next step: verify the tracked source and exact resolved dependencies, then build and audit on Netcup. Mathematical bridge research remains separate. No mathematical closure is claimed.

## Workflow

On Init, resolve branch, read WORKFLOW_PROVIDER.json, read the pinned provider README.md/GPT.txt/INDEX-WORTHY.txt, then local README.md/GPT.txt/INDEX-WORTHY.txt and recover all state. Only CHANGE changes an established project goal. No local or assistant-side Lean/Lake or kernel audit. Netcup alone compiles in a persistent pinned environment; GitHub Actions may only validate, authenticate receipts, verify hashes and publish unchanged packages. No CI workflow is installed or requested at this stage. Unknown evidence is not a pass.

## State surfaces

PROJECT_STATE.json, BRANCH_STATE.json, NODES.json, BRIDGES.json, SPINE.json, REGISTRIES.json, EVIDENCE.json, INIT_REPORT.md, GPT.txt, INDEX-WORTHY.txt, AGENTS.md, WORKFLOW_PROVIDER.json.

## Literature route references (not verified Lean inputs)

- Blomer and Brumley, The role of the Ramanujan conjecture in analytic number theory, section 5: https://webusers.imj-prg.fr/~farrell.brumley/Research_files/BB-BAMS.pdf
- Newton and Thorne, Symmetric power functoriality for Hilbert modular forms: https://annals.math.princeton.edu/2026/203-1/p04
- Potential automorphy over CM fields, Annals of Mathematics 197 (2023), Theorem 1.0.2: https://math.uchicago.edu/~fcale/papers/Ramanujan.pdf

These references are research leads, not kernel evidence or proofs for the unidentified NSE family.

## User checkpoint

`CP000001`: Spine compiled. Requires an actual composed Ramanujan spine root, source-matched Netcup Lean 4.33.0 build evidence, pinned dependencies and explicit hypotheses. Endpoint import success or a smoke test alone does not reach this checkpoint. Conditional assembly is acceptable; no final pass, publication or seal is implied. See `CHECKPOINT.json`.

## Spine_0001 migration integration candidate

The root is `RamanujanSpine.Spine_0001.RAMANUJAN_SUPPLY_OF_POWER_LIFTS`, built by `RamanujanSpine`. Its sole unresolved arithmetic supply is explicitly `CompatiblePowerLiftSupply F`: nonempty supplied local-exponent data, normalized local witnesses and arbitrarily large compatible power bounds. It composes three adjacent implications to the canonical Atlas predicate and exponent-zero equation. No genuine automorphic data or lift existence is constructed. See SPINE.json, NODES.json, BRIDGES.json and audit/SpineRootAudit.lean. The candidate is on the existing migration adapter solely for the integrated checkpoint; no new dedicated Spine branch or frozen interface is claimed. Netcup compile authorization and matching evidence are pending.
