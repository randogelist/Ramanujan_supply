/- Prepared migration smoke candidate; not compiled.
The compatibility hypothesis is explicit; no NSE realization is asserted. -/
import RamanujanSupply

open MathlibExt.NumberTheory.RamanujanExponent

namespace RamanujanSupply.Migration

theorem GL1_COMPATIBILITY_IMP_RAMANUJAN
    {ι : Type*} (F : LocalExponentFamily ι)
    (N : ι → ℝ) (q : ι → ℕ)
    (χ : ∀ i, DirichletCharacter ℂ (q i))
    (a : ∀ i, (ZMod (q i))ˣ)
    (hN : ∀ i, 1 < N i)
    (hcompat : ∀ i,
      (N i) ^ (F.exponent i) = ‖(χ i) (↑(a i) : ZMod (q i))‖) :
    GeneralizedRamanujanFor F := by
  intro i
  have hnorm : ‖(χ i) (↑(a i) : ZMod (q i))‖ = 1 :=
    (χ i).unit_norm_eq_one (a i)
  have hpow : (N i) ^ (F.exponent i) = (N i) ^ (0 : ℝ) := by
    simpa only [Real.rpow_zero] using (hcompat i).trans hnorm
  exact (Real.rpow_right_inj (lt_trans zero_lt_one (hN i))
    (ne_of_gt (hN i))).mp hpow

end RamanujanSupply.Migration

#check RamanujanSupply.Migration.GL1_COMPATIBILITY_IMP_RAMANUJAN
#print axioms RamanujanSupply.Migration.GL1_COMPATIBILITY_IMP_RAMANUJAN
