import Lake
open Lake DSL

-- Prepared Lean 4.33 configuration for the existing Netcup relay.
-- No local Lake or Lean execution.
package ramanujan_supply where
  version := v!"0.1.0"
  fixedToolchain := true

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @
  "db584cd6d46c92f209a44c0f1c829460d327499d"

require atlas from "vendor/atlas-ramanujan-4.33"

@[default_target]
lean_lib RamanujanSupply

-- Explicit integrated root build target for CP000001.
lean_lib RamanujanSpine
