/-
Prepared audit surface. Run only on authorized persistent Netcup, after resolving exact dependencies.
Not included in the default target. No audit has been executed.
-/
import RamanujanSupply

#check MathlibExt.NumberTheory.RamanujanExponent.LocalExponentFamily
#check MathlibExt.NumberTheory.RamanujanExponent.GeneralizedRamanujanFor
#check MathlibExt.NumberTheory.RamanujanExponent.ramanujanExponentOf
#check MathlibExt.NumberTheory.RamanujanExponent.ramanujanExponentOf_eq_zero_iff
#check MathlibExt.NumberTheory.RamanujanExponent.IsAdmissible
#check MathlibExt.NumberTheory.RamanujanExponent.isAdmissible_iff_ramanujanExponentOf_le
#check MathlibExt.NumberTheory.RamanujanExponent.IsSatakePair
#check MathlibExt.NumberTheory.RamanujanExponent.hecke_norm_le_two_mul_rpow_of_isSatakePair
#check DirichletCharacter.unit_norm_eq_one
#check DirichletCharacter.norm_le_one
#check Real.rpow_right_inj
#check Real.strictMono_rpow_of_base_gt_one
#check DirichletCharacter.sum_char_inv_mul_char_eq
#check DirichletCharacter.card_eq_totient_of_hasEnoughRootsOfUnity
#check AddChar.wInner_cWeight_eq_boole
#check AddChar.complexBasis
#check AddChar.card_eq
#check AddChar.doubleDualEquiv

#print axioms MathlibExt.NumberTheory.RamanujanExponent.ramanujanExponentOf_eq_zero_iff
#print axioms MathlibExt.NumberTheory.RamanujanExponent.isAdmissible_iff_ramanujanExponentOf_le
#print axioms MathlibExt.NumberTheory.RamanujanExponent.hecke_norm_le_two_mul_rpow_of_isSatakePair
#print axioms DirichletCharacter.unit_norm_eq_one
#print axioms DirichletCharacter.norm_le_one
#print axioms Real.rpow_right_inj
#print axioms Real.strictMono_rpow_of_base_gt_one
#print axioms DirichletCharacter.sum_char_inv_mul_char_eq
#print axioms DirichletCharacter.card_eq_totient_of_hasEnoughRootsOfUnity
#print axioms AddChar.wInner_cWeight_eq_boole
#print axioms AddChar.card_eq

-- Audit definitions and structure declarations as well as theorem proofs.
#print axioms MathlibExt.NumberTheory.RamanujanExponent.LocalExponentFamily
#print axioms MathlibExt.NumberTheory.RamanujanExponent.GeneralizedRamanujanFor
#print axioms MathlibExt.NumberTheory.RamanujanExponent.ramanujanExponentOf
#print axioms MathlibExt.NumberTheory.RamanujanExponent.IsAdmissible
#print axioms MathlibExt.NumberTheory.RamanujanExponent.IsSatakePair
#print axioms AddChar.complexBasis
#print axioms AddChar.doubleDualEquiv
