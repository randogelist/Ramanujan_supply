/-
Prepared Mathlib 4.33 interface contracts matching the registered 4.36 source
headers and relevant binder contexts. Netcup execution only.
-/
import RamanujanSupply

open RCLike
open scoped BigOperators ComplexConjugate DirectSum

set_option autoImplicit false

noncomputable section

universe u v

section NormBounds

variable {F : Type u} [NormedField F] {n : ℕ}
variable (χ : DirichletCharacter F n)

example (a : (ZMod n)ˣ) : ‖χ a‖ = 1 :=
  DirichletCharacter.unit_norm_eq_one χ a

example (a : ZMod n) : ‖χ a‖ ≤ 1 :=
  DirichletCharacter.norm_le_one χ a

end NormBounds

section RealPowers

example {x y z : ℝ} (hx₀ : 0 < x) (hx₁ : x ≠ 1) :
    x ^ y = x ^ z ↔ y = z :=
  Real.rpow_right_inj hx₀ hx₁

example {b : ℝ} (hb : 1 < b) :
    StrictMono (b ^ · : ℝ → ℝ) :=
  Real.strictMono_rpow_of_base_gt_one hb

end RealPowers

section DirichletOrthogonality

variable (R : Type u) [CommRing R] (n : ℕ) [NeZero n]
variable [HasEnoughRootsOfUnity R (Monoid.exponent (ZMod n)ˣ)]

example : Nat.card (DirichletCharacter R n) = n.totient :=
  DirichletCharacter.card_eq_totient_of_hasEnoughRootsOfUnity R n

variable [IsDomain R]

example {a : ZMod n} (ha : IsUnit a) (b : ZMod n) :
    ∑ χ : DirichletCharacter R n, χ a⁻¹ * χ b =
      if a = b then (n.totient : R) else 0 :=
  DirichletCharacter.sum_char_inv_mul_char_eq R ha b

end DirichletOrthogonality

section AbelianOrthogonality

variable {G : Type u} {R : Type v} [AddCommGroup G] [RCLike R]

example [Fintype G] (ψ₁ ψ₂ : AddChar G R) :
    ⟪(ψ₁ : G → R), ψ₂⟫ₙ_[R] = if ψ₁ = ψ₂ then 1 else 0 :=
  AddChar.wInner_cWeight_eq_boole ψ₁ ψ₂

end AbelianOrthogonality

section CharacterDuality

variable {α : Type u} [AddCommGroup α]

example [Fintype α] : Fintype.card (AddChar α ℂ) = Fintype.card α :=
  AddChar.card_eq

example [Finite α] : Basis (AddChar α ℂ) ℂ (α → ℂ) :=
  AddChar.complexBasis α

example [Finite α] : α ≃+ AddChar (AddChar α ℂ) ℂ :=
  AddChar.doubleDualEquiv

end CharacterDuality
