# Lean 4.33 migration — main

Selected infrastructure synchronized from [adapter source](https://github.com/randogelist/Ramanujan_supply/tree/d7c90f2401dcafb0f3a688c2a6b8cc342527558f). The 4.36 reference remains at 832e8032b825cc777c590e8ac02adea71e81626f. Main imports the hash-pinned isolated numerical Atlas provider, with exact Mathlib source pins and static candidate Lake manifest. It has no unfinished bridge proof bodies.

## Re-audit (Netcup only)

For this main revision, verify the tracked vendor and actual dependency checkouts, build RamanujanSupply and execute EndpointChecks, AtlasTypeContracts and MathlibTypeContracts on Netcup. Do not compile locally or in GitHub Actions. The handoff JSON is a reference to the pinned adapter, not an executable submission from main.

For CP000001, use exact adapter revision d7c90f2401dcafb0f3a688c2a6b8cc342527558f and its own migration/prepare_work_request.py, build RamanujanSpine and execute SpineRootAudit there. This checkpoint requires matching external build evidence. The main import re-audit and adapter checkpoint are separate. No request submitted; no final pass, publication or frozen proof implied.
