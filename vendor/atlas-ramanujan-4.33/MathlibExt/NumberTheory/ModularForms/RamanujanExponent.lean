/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

/-
Lean 4.33 numerical-only provider backport; declaration bodies retained.
Upstream: facebookresearch/atlas-lean@eff4ed5db9cb3ca7a44d17d258aa962f69ed69a1; blob d9c167e66b88b4f8051e22b0df1db96d786222f5.
Finite-place wrapper and Selberg-specific tail intentionally omitted.
No claim of genuine automorphic realization or generalized Ramanujan.
-/
module

public import Mathlib

@[expose] public section

namespace MathlibExt.NumberTheory.RamanujanExponent

/-- **Family of local exponents.** A local-exponent family indexed by a type $\iota$ is a function
$m : \iota \to \mathbb{R}$, the local Langlands exponents, with $0 \le m(i) \le 1/2$ for every
$i \in \iota$.

The upper bound $1/2$ is the Jacquet--Shalika range for genuine cuspidal data. The index type is
part of the data, so the exponent of such a family is a construction attached to the family, not
a definition of the fixed Ramanujan exponent $\delta_2$ of $\mathrm{GL}_2$. -/
structure LocalExponentFamily (ι : Type*) where
  exponent : ι → ℝ
  exponent_nonneg : ∀ i, 0 ≤ exponent i
  exponent_le_half : ∀ i, exponent i ≤ 1 / 2

/-- **Exponent set of a local-exponent family.** For a local-exponent family $F$ indexed by a type
$\iota$, with local exponents $m(i)$ for $i \in \iota$, the exponent set of $F$ is the set of real
numbers $\{0\} \cup \{m(i) : i \in \iota\}$.

The adjoined $0$ makes the supremum of this set the correct value when $\iota$ is empty and in the
tempered case, where every local exponent is $0$. -/
def exponentSet {ι : Type*} (F : LocalExponentFamily ι) : Set ℝ :=
  {0} ∪ Set.range F.exponent

/-- **Ramanujan exponent of a local-exponent family.** The Ramanujan exponent of a local-exponent
family $F$ with local exponents $m(i)$, $i \in \iota$, is the supremum of the set
$\{0\} \cup \{m(i) : i \in \iota\}$. It is the supremum of the local exponents when $\iota$ is
nonempty, and $0$ when $\iota$ is empty.

For the eventual genuine family of cuspidal local components of $\mathrm{GL}_2$ this will be the
Ramanujan exponent $\delta_2$; for other families it is only the supremum of the given
exponents. -/
noncomputable def ramanujanExponentOf {ι : Type*}
    (F : LocalExponentFamily ι) : ℝ :=
  sSup (exponentSet F)

/-- **Admissibility of an exponent for a local-exponent family.** A local-exponent family $F$ is
admissible at a real number $\delta$ (Hypothesis $H_2(\delta)$ for $F$) when every local exponent
$m_i$ of $F$ ($i \in \iota$) is at most $\delta$. -/
def IsAdmissible {ι : Type*} (F : LocalExponentFamily ι) (δ : ℝ) : Prop :=
  ∀ i, F.exponent i ≤ δ

/-- **Generalized Ramanujan conjecture for a family.** A local-exponent family $F$ satisfies the
Generalized Ramanujan conclusion when every local exponent $m_i$ of $F$ ($i \in \iota$) is zero. -/
def GeneralizedRamanujanFor {ι : Type*}
    (F : LocalExponentFamily ι) : Prop :=
  ∀ i, F.exponent i = 0

theorem exponentSet_nonempty {ι : Type*} (F : LocalExponentFamily ι) :
    (exponentSet F).Nonempty :=
  ⟨0, Or.inl rfl⟩

theorem exponentSet_bddAbove {ι : Type*} (F : LocalExponentFamily ι) :
    BddAbove (exponentSet F) := by
  refine ⟨1 / 2, ?_⟩
  rintro y (rfl | ⟨i, rfl⟩)
  · norm_num
  · exact F.exponent_le_half i

theorem zero_le_ramanujanExponentOf {ι : Type*}
    (F : LocalExponentFamily ι) : 0 ≤ ramanujanExponentOf F :=
  le_csSup (exponentSet_bddAbove F) (Or.inl rfl)

theorem ramanujanExponentOf_le_half {ι : Type*}
    (F : LocalExponentFamily ι) : ramanujanExponentOf F ≤ 1 / 2 := by
  apply csSup_le (exponentSet_nonempty F)
  rintro y (rfl | ⟨i, rfl⟩)
  · norm_num
  · exact F.exponent_le_half i

/-- **Local exponents are bounded by the Ramanujan exponent.** For every local-exponent family $F$
and every index $i$, the local exponent $m_i$ of $F$ at $i$ is at most the Ramanujan exponent of
$F$. -/
theorem exponent_le_ramanujanExponentOf {ι : Type*}
    (F : LocalExponentFamily ι) (i : ι) :
    F.exponent i ≤ ramanujanExponentOf F :=
  le_csSup (exponentSet_bddAbove F) (Or.inr ⟨i, rfl⟩)

/-- **The Ramanujan exponent is admissible.** For every local-exponent family $F$, $F$ is admissible
at its Ramanujan exponent: every local exponent of $F$ is at most the Ramanujan exponent of $F$. -/
theorem isAdmissible_ramanujanExponentOf {ι : Type*}
    (F : LocalExponentFamily ι) :
    IsAdmissible F (ramanujanExponentOf F) :=
  fun i => exponent_le_ramanujanExponentOf F i

/-- **Admissible exponents bound the Ramanujan exponent.** Let $F$ be a local-exponent family and
let $\delta \ge 0$ be a real number. If $\delta$ is admissible for $F$, that is, every local
exponent of $F$ is at most $\delta$, then the Ramanujan exponent of $F$ is at most $\delta$. -/
theorem ramanujanExponentOf_le_of_isAdmissible {ι : Type*}
    (F : LocalExponentFamily ι) {δ : ℝ} (hδ : 0 ≤ δ)
    (h : IsAdmissible F δ) : ramanujanExponentOf F ≤ δ := by
  apply csSup_le (exponentSet_nonempty F)
  rintro y (rfl | ⟨i, rfl⟩)
  · exact hδ
  · exact h i

/-- **Admissibility is a bound by the Ramanujan exponent.** For every local-exponent family $F$ and
every real $\delta \ge 0$, $F$ is admissible at $\delta$ if and only if the Ramanujan exponent of
$F$ is at most $\delta$. -/
theorem isAdmissible_iff_ramanujanExponentOf_le {ι : Type*}
    (F : LocalExponentFamily ι) {δ : ℝ} (hδ : 0 ≤ δ) :
    IsAdmissible F δ ↔ ramanujanExponentOf F ≤ δ :=
  ⟨ramanujanExponentOf_le_of_isAdmissible F hδ,
    fun h i => (exponent_le_ramanujanExponentOf F i).trans h⟩

/-- **The Ramanujan exponent vanishes exactly in the tempered case.** For every local-exponent
family $F$, the Ramanujan exponent of $F$ is $0$ if and only if $F$ satisfies the generalized
Ramanujan conclusion, that is, every local exponent of $F$ is $0$. -/
theorem ramanujanExponentOf_eq_zero_iff {ι : Type*}
    (F : LocalExponentFamily ι) :
    ramanujanExponentOf F = 0 ↔ GeneralizedRamanujanFor F := by
  constructor
  · intro h i
    refine le_antisymm ?_ (F.exponent_nonneg i)
    rw [← h]
    exact exponent_le_ramanujanExponentOf F i
  · intro h
    refine le_antisymm ?_ (zero_le_ramanujanExponentOf F)
    apply ramanujanExponentOf_le_of_isAdmissible F le_rfl
    intro i
    rw [h i]

/-- **Admissible exponents of a local-exponent family.** For a local-exponent family $F$ with
local exponents $m_i$ ($i \in \iota$), the set of admissible exponents of $F$ is the set of real
numbers $\delta \ge 0$ such that $F$ is admissible at $\delta$, that is, $m_i \le \delta$ for
every index $i$. -/
def admissibleExponents {ι : Type*} (F : LocalExponentFamily ι) : Set ℝ :=
  {δ | 0 ≤ δ ∧ IsAdmissible F δ}

/-- **The Ramanujan exponent is the infimum of the admissible exponents.** For every
local-exponent family $F$, the Ramanujan exponent of $F$ equals the infimum of the admissible
exponents of $F$, that is, of the set of real numbers $\delta \ge 0$ such that every local
exponent of $F$ is at most $\delta$. -/
theorem ramanujanExponentOf_eq_sInf_admissibleExponents {ι : Type*}
    (F : LocalExponentFamily ι) :
    ramanujanExponentOf F = sInf (admissibleExponents F) := by
  apply le_antisymm
  · apply le_csInf
    · exact ⟨1 / 2, by norm_num, F.exponent_le_half⟩
    · intro δ hδ
      exact ramanujanExponentOf_le_of_isAdmissible F hδ.1 hδ.2
  · apply csInf_le
    · exact ⟨0, fun δ hδ => hδ.1⟩
    · exact ⟨zero_le_ramanujanExponentOf F,
        isAdmissible_ramanujanExponentOf F⟩

/-- **Satake pairs with a given local exponent.** For real numbers $N$ and $t$, a pair
$(\alpha, \beta)$ of complex numbers is in arithmetic Satake normalization with local exponent $t$
at residue cardinality $N$ when $|\alpha\beta| = 1$, $|\alpha| = N^t$ and $|\beta| = N^{-t}$. -/
def IsSatakePair (N t : ℝ) (α β : ℂ) : Prop :=
  ‖α * β‖ = 1 ∧ ‖α‖ = N ^ t ∧ ‖β‖ = N ^ (-t)

/-- **Hecke bound from a Satake pair.** Let $N \ge 1$ and $t, \delta$ be real numbers with
$0 \le t \le \delta$. If complex numbers $\alpha, \beta$ form a Satake pair with local exponent
$t$ at residue cardinality $N$, then $|\alpha + \beta| \le 2 N^\delta$.

The catalogue also records the sharper expression $N^\delta + N^{-\delta}$; the bound proved here
is its displayed consequence $2N^\delta$. -/
theorem hecke_norm_le_two_mul_rpow_of_isSatakePair {N t δ : ℝ}
    {α β : ℂ} (hN : 1 ≤ N) (ht0 : 0 ≤ t) (ht : t ≤ δ)
    (h : IsSatakePair N t α β) : ‖α + β‖ ≤ 2 * N ^ δ := by
  calc
    ‖α + β‖ ≤ ‖α‖ + ‖β‖ := norm_add_le α β
    _ = N ^ t + N ^ (-t) := by rw [h.2.1, h.2.2]
    _ ≤ N ^ δ + N ^ δ :=
      add_le_add
        (Real.rpow_le_rpow_of_exponent_le hN ht)
        (Real.rpow_le_rpow_of_exponent_le hN (by linarith))
    _ = 2 * N ^ δ := by ring

end MathlibExt.NumberTheory.RamanujanExponent
