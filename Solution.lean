module

public import Mathlib
public import Derivations
import OAI.NumberTheory.ABC.Main

/-!
# Proofs of the theorems of `Challenge.lean`

`OAI.NumberTheory.ABC.abc.variants.lt_constant_mul` is the abc theorem of openai/math
(https://github.com/openai/math, commit `0a7d702`), in the constant form `AbcCond.MasserOesterle`.
The files under `OAI/` are copied verbatim from `lean/` of that commit: the import closure of
`OAI.NumberTheory.ABC.Main`. The `_of_abc` theorems of `AbcCond.Erdos936` (`Derivations.lean`)
derive the four variants of Erdős Problem 936 from it. `Nat.Full` and `Nat.Powerful` are defined in
`Derivations.lean`, copied verbatim from formal-conjectures.
-/

@[expose] public section

open Filter Nat

namespace Erdos936

/--
The predicate that `a n` is only powerful for finitely many `n`.
-/
def EventuallyNotPowerful (a : ℕ → ℕ) : Prop := atTop.Eventually (fun n => ¬ (a n).Powerful)

/-- $2^n + 1$ is powerful for only finitely many $n$. -/
theorem erdos_936.variants.two_pow_add_one :
   EventuallyNotPowerful (2 ^ · + 1) :=
  AbcCond.Erdos936.erdos_936_two_pow_add_one_of_abc
    OAI.NumberTheory.ABC.abc.variants.lt_constant_mul

/-- $2^n - 1$ is powerful for only finitely many $n$. -/
theorem erdos_936.variants.two_pow_sub_one :
   EventuallyNotPowerful (2 ^ · - 1) :=
  AbcCond.Erdos936.erdos_936_two_pow_sub_one_of_abc
    OAI.NumberTheory.ABC.abc.variants.lt_constant_mul

/-- $n! + 1$ is powerful for only finitely many $n$. -/
theorem erdos_936.variants.factorial_add_one :
   EventuallyNotPowerful (·! + 1) :=
  AbcCond.Erdos936.erdos_936_factorial_add_one_of_abc
    OAI.NumberTheory.ABC.abc.variants.lt_constant_mul

/-- $n! - 1$ is powerful for only finitely many $n$. -/
theorem erdos_936.variants.factorial_sub_one :
   EventuallyNotPowerful (·! - 1) :=
  AbcCond.Erdos936.erdos_936_factorial_sub_one_of_abc
    OAI.NumberTheory.ABC.abc.variants.lt_constant_mul

end Erdos936
