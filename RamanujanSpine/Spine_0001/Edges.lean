/-
Explicit adjacent mathematical implications for the conditional numerical
spine. Prepared source only; Netcup compilation and audits pending.
-/
import RamanujanSpine.Spine_0001.Nodes

open MathlibExt.NumberTheory.RamanujanExponent

namespace RamanujanSpine.Spine_0001

set_option autoImplicit false
universe u

/-- A0 -> A1. Convert norm-power estimates into linear exponent bounds
using monotonicity of real exponentiation at a base greater than one. -/
theorem POWER_LIFTS_IMP_EXPONENT_BOUNDS {ι : Type u}
    (F : LocalExponentFamily ι) :
    CompatiblePowerLiftSupply F → UnboundedExponentBounds F := by
  intro hSupply
  unfold CompatiblePowerLiftSupply at hSupply
  obtain ⟨_, hlocal⟩ := hSupply
  intro i k
  obtain ⟨N, α, hN, hα, hlifts⟩ := hlocal i
  obtain ⟨m, hkm, hm⟩ := hlifts k
  have hN0 : 0 ≤ N := le_of_lt (lt_trans zero_lt_one hN)
  have hpow :
      N ^ (F.exponent i * (m : ℝ)) ≤ N ^ (1 / 2 : ℝ) := by
    calc
      N ^ (F.exponent i * (m : ℝ)) = (N ^ F.exponent i) ^ m :=
        Real.rpow_mul_natCast hN0 (F.exponent i) m
      _ = ‖α‖ ^ m := by rw [hα]
      _ = ‖α ^ m‖ := (norm_pow α m).symm
      _ ≤ N ^ (1 / 2 : ℝ) := hm
  have hlin : F.exponent i * (m : ℝ) ≤ 1 / 2 :=
    (Real.rpow_le_rpow_left_iff hN).mp hpow
  refine ⟨m, hkm, ?_⟩
  calc
    (m : ℝ) * F.exponent i = F.exponent i * (m : ℝ) := mul_comm _ _
    _ ≤ 1 / 2 := hlin

/-- A1 -> A2. A positive exponent would violate the upper bound for
a sufficiently large integer multiplier. -/
theorem EXPONENT_BOUNDS_IMP_RAMANUJAN {ι : Type u}
    (F : LocalExponentFamily ι) :
    UnboundedExponentBounds F → GeneralizedRamanujanFor F := by
  intro hBounds i
  by_contra hne
  have ht : 0 < F.exponent i :=
    lt_of_le_of_ne (F.exponent_nonneg i) (Ne.symm hne)
  obtain ⟨k, hk⟩ := exists_nat_gt ((1 / 2 : ℝ) / F.exponent i)
  obtain ⟨m, hkm, hm⟩ := hBounds i k
  have hkmR : (k : ℝ) ≤ (m : ℝ) := by exact_mod_cast hkm
  have hlt : (1 / 2 : ℝ) / F.exponent i < (m : ℝ) :=
    lt_of_lt_of_le hk hkmR
  have hgt : (1 / 2 : ℝ) < (m : ℝ) * F.exponent i :=
    (div_lt_iff₀ ht).mp hlt
  exact (not_lt_of_ge hm) hgt

/-- A2 -> A3. Use the canonical imported Atlas equivalence. -/
theorem RAMANUJAN_IMP_ZERO_EXPONENT {ι : Type u}
    (F : LocalExponentFamily ι) :
    GeneralizedRamanujanFor F → ramanujanExponentOf F = 0 :=
  (ramanujanExponentOf_eq_zero_iff F).mpr

end RamanujanSpine.Spine_0001
