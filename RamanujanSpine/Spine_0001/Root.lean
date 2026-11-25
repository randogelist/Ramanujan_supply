/-
Integrated conditional root for the 4.33 migration checkpoint CP000001.
A0 is a named, explicit input, not an admitted theorem.
No unconditional generalized Ramanujan or NSE-B claim is made.
-/
import RamanujanSpine.Spine_0001.Edges

open MathlibExt.NumberTheory.RamanujanExponent

namespace RamanujanSpine.Spine_0001

set_option autoImplicit false
universe u

theorem RAMANUJAN_SUPPLY_OF_POWER_LIFTS {ι : Type u}
    (F : LocalExponentFamily ι) :
    CompatiblePowerLiftSupply F →
      GeneralizedRamanujanFor F ∧ ramanujanExponentOf F = 0 := by
  intro hSupply
  have hBounds := POWER_LIFTS_IMP_EXPONENT_BOUNDS F hSupply
  have hRamanujan := EXPONENT_BOUNDS_IMP_RAMANUJAN F hBounds
  exact ⟨hRamanujan, RAMANUJAN_IMP_ZERO_EXPONENT F hRamanujan⟩

end RamanujanSpine.Spine_0001
