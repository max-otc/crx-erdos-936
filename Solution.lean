module

public import AbcCond

/-!
# Proofs of the theorems of `Challenge.lean`

Each theorem is proved from the development in `AbcCond`: `AbcCond.masserOesterle_of_abcFinite` turns
the hypothesis into the constant form of the abc conjecture, and the `_of_abc` theorems of `AbcCond`
conclude.
-/

@[expose] public section

namespace ABC

/--
The radical of `n` denoted is the product of the distinct prime factors of `n`.
-/
def radical (n : ℕ) : ℕ := n.primeFactors.prod id

end ABC

open Filter Nat

namespace Erdos936

/--
The predicate that `a n` is only powerful for finitely many `n`.
-/
def EventuallyNotPowerful (a : ℕ → ℕ) : Prop := atTop.Eventually (fun n => ¬ (a n).Powerful)

open ABC in
/-- $2^n + 1$ is powerful for only finitely many $n$.

The conclusion is formal-conjectures `Erdos936.erdos_936.variants.two_pow_add_one`, verbatim; the hypothesis is
formal-conjectures `ABC.abc`, written out. -/
theorem erdos_936.variants.two_pow_add_one_of_abc
    (habc : ∀ (ε : ℝ) (hε : 0 < ε),
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite) :
    EventuallyNotPowerful (2 ^ · + 1) :=
  AbcCond.Erdos936.erdos_936_two_pow_add_one_of_abc (AbcCond.masserOesterle_of_abcFinite habc)

open ABC in
/-- $2^n - 1$ is powerful for only finitely many $n$.

The conclusion is formal-conjectures `Erdos936.erdos_936.variants.two_pow_sub_one`, verbatim; the hypothesis is
formal-conjectures `ABC.abc`, written out. -/
theorem erdos_936.variants.two_pow_sub_one_of_abc
    (habc : ∀ (ε : ℝ) (hε : 0 < ε),
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite) :
    EventuallyNotPowerful (2 ^ · - 1) :=
  AbcCond.Erdos936.erdos_936_two_pow_sub_one_of_abc (AbcCond.masserOesterle_of_abcFinite habc)

open ABC in
/-- $n! + 1$ is powerful for only finitely many $n$.

The conclusion is formal-conjectures `Erdos936.erdos_936.variants.factorial_add_one`, verbatim; the hypothesis is
formal-conjectures `ABC.abc`, written out. -/
theorem erdos_936.variants.factorial_add_one_of_abc
    (habc : ∀ (ε : ℝ) (hε : 0 < ε),
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite) :
    EventuallyNotPowerful (·! + 1) :=
  AbcCond.Erdos936.erdos_936_factorial_add_one_of_abc (AbcCond.masserOesterle_of_abcFinite habc)

open ABC in
/-- $n! - 1$ is powerful for only finitely many $n$.

The conclusion is formal-conjectures `Erdos936.erdos_936.variants.factorial_sub_one`, verbatim; the hypothesis is
formal-conjectures `ABC.abc`, written out. -/
theorem erdos_936.variants.factorial_sub_one_of_abc
    (habc : ∀ (ε : ℝ) (hε : 0 < ε),
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite) :
    EventuallyNotPowerful (·! - 1) :=
  AbcCond.Erdos936.erdos_936_factorial_sub_one_of_abc (AbcCond.masserOesterle_of_abcFinite habc)

end Erdos936
