/-
Prepared Netcup-only integrated root and bridge audit. Not executed.
-/
import RamanujanSpine

open MathlibExt.NumberTheory.RamanujanExponent
open RamanujanSpine.Spine_0001

set_option autoImplicit false
universe u

#check RamanujanSpine.Spine_0001.CompatiblePowerLiftSupply
#check RamanujanSpine.Spine_0001.UnboundedExponentBounds
#check RamanujanSpine.Spine_0001.POWER_LIFTS_IMP_EXPONENT_BOUNDS
#check RamanujanSpine.Spine_0001.EXPONENT_BOUNDS_IMP_RAMANUJAN
#check RamanujanSpine.Spine_0001.RAMANUJAN_IMP_ZERO_EXPONENT
#check RamanujanSpine.Spine_0001.RAMANUJAN_SUPPLY_OF_POWER_LIFTS

example {ι : Type u} (F : LocalExponentFamily ι) :
    CompatiblePowerLiftSupply F → UnboundedExponentBounds F :=
  POWER_LIFTS_IMP_EXPONENT_BOUNDS F

example {ι : Type u} (F : LocalExponentFamily ι) :
    UnboundedExponentBounds F → GeneralizedRamanujanFor F :=
  EXPONENT_BOUNDS_IMP_RAMANUJAN F

example {ι : Type u} (F : LocalExponentFamily ι) :
    GeneralizedRamanujanFor F → ramanujanExponentOf F = 0 :=
  RAMANUJAN_IMP_ZERO_EXPONENT F

example {ι : Type u} (F : LocalExponentFamily ι) :
    CompatiblePowerLiftSupply F →
      GeneralizedRamanujanFor F ∧ ramanujanExponentOf F = 0 :=
  RAMANUJAN_SUPPLY_OF_POWER_LIFTS F

set_option pp.universes true in
set_option pp.explicit true in
#print RamanujanSpine.Spine_0001.RAMANUJAN_SUPPLY_OF_POWER_LIFTS

#print axioms RamanujanSpine.Spine_0001.CompatiblePowerLiftSupply
#print axioms RamanujanSpine.Spine_0001.UnboundedExponentBounds
#print axioms RamanujanSpine.Spine_0001.POWER_LIFTS_IMP_EXPONENT_BOUNDS
#print axioms RamanujanSpine.Spine_0001.EXPONENT_BOUNDS_IMP_RAMANUJAN
#print axioms RamanujanSpine.Spine_0001.RAMANUJAN_IMP_ZERO_EXPONENT
#print axioms RamanujanSpine.Spine_0001.RAMANUJAN_SUPPLY_OF_POWER_LIFTS
