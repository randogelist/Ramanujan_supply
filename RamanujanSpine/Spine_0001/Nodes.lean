/-
Conditional numerical Ramanujan spine, source candidate for the 4.33
migration checkpoint. The genuine automorphic family and lift supply are
NOT constructed here. Imported Atlas endpoints are used without shadows.
-/
import RamanujanSupply

open MathlibExt.NumberTheory.RamanujanExponent

namespace RamanujanSpine.Spine_0001

set_option autoImplicit false
universe u

/-- A0: a nonempty supplied family with a normalized local spectral
witness at each index and an unbounded sequence of power bounds.
The number N is the actual local base only after the open provenance
adapter is proved. No automorphic lift existence is claimed by this def. -/
def CompatiblePowerLiftSupply {ι : Type u}
    (F : LocalExponentFamily ι) : Prop :=
  Nonempty ι ∧ ∀ i, ∃ (N : ℝ) (α : ℂ),
    1 < N ∧ ‖α‖ = N ^ F.exponent i ∧
      ∀ k : ℕ, ∃ m : ℕ, k ≤ m ∧
        ‖α ^ m‖ ≤ N ^ (1 / 2 : ℝ)

/-- A1: arbitrary large integer multiples of each local exponent
remain bounded by one half. -/
def UnboundedExponentBounds {ι : Type u}
    (F : LocalExponentFamily ι) : Prop :=
  ∀ i, ∀ k : ℕ, ∃ m : ℕ, k ≤ m ∧
    (m : ℝ) * F.exponent i ≤ 1 / 2

-- A2 is the imported GeneralizedRamanujanFor F.
-- A3 is the equation ramanujanExponentOf F = 0.
-- Neither is redefined in the consumer.

end RamanujanSpine.Spine_0001
