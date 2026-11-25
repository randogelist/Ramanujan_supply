/-
Prepared source-level interface contract for the numerical Atlas backport.
Execute only on Netcup. These anonymous examples introduce no public endpoints.
The defining equations and applied theorem types are checked by elaboration.
This does not certify cross-version kernel identity or actual automorphic data.
-/
import RamanujanSupply

open MathlibExt.NumberTheory.RamanujanExponent

set_option autoImplicit false

noncomputable section

universe u

-- LocalExponentFamily constructor and projections.
example (ι : Type u) (m : ι → ℝ)
    (h₀ : ∀ i, 0 ≤ m i) (h₁ : ∀ i, m i ≤ 1 / 2) :
    LocalExponentFamily ι :=
  ⟨m, h₀, h₁⟩

example {ι : Type u} (F : LocalExponentFamily ι) :
    ∀ i, 0 ≤ F.exponent i := F.exponent_nonneg

example {ι : Type u} (F : LocalExponentFamily ι) :
    ∀ i, F.exponent i ≤ 1 / 2 := F.exponent_le_half

-- Definitional contracts: no alternative or shadow endpoint.
example {ι : Type u} (F : LocalExponentFamily ι) :
    GeneralizedRamanujanFor F = (∀ i, F.exponent i = 0) := rfl

example {ι : Type u} (F : LocalExponentFamily ι) :
    ramanujanExponentOf F = sSup ({0} ∪ Set.range F.exponent) := rfl

example {ι : Type u} (F : LocalExponentFamily ι) (δ : ℝ) :
    IsAdmissible F δ = (∀ i, F.exponent i ≤ δ) := rfl

example (N t : ℝ) (α β : ℂ) :
    IsSatakePair N t α β =
      (‖α * β‖ = 1 ∧ ‖α‖ = N ^ t ∧ ‖β‖ = N ^ (-t)) := rfl

-- Theorem contracts.
example {ι : Type u} (F : LocalExponentFamily ι) :
    ramanujanExponentOf F = 0 ↔ GeneralizedRamanujanFor F :=
  ramanujanExponentOf_eq_zero_iff F

example {ι : Type u} (F : LocalExponentFamily ι)
    {δ : ℝ} (hδ : 0 ≤ δ) :
    IsAdmissible F δ ↔ ramanujanExponentOf F ≤ δ :=
  isAdmissible_iff_ramanujanExponentOf_le F hδ

example {N t δ : ℝ} {α β : ℂ} (hN : 1 ≤ N)
    (ht₀ : 0 ≤ t) (ht : t ≤ δ) (h : IsSatakePair N t α β) :
    ‖α + β‖ ≤ 2 * N ^ δ :=
  hecke_norm_le_two_mul_rpow_of_isSatakePair hN ht₀ ht h
