module

public import Mathlib

/-!
# Erdős Problem 936 (four variants) from the abc conjecture

Each theorem in this file proves a statement of formal-conjectures
(https://github.com/google-deepmind/formal-conjectures, commit `599cfdf`) from the abc conjecture
in the form `ABC.abc` of formal-conjectures: for every `ε > 0` there are only finitely many triples
`(a, b, c)` of pairwise coprime positive integers with `a + b = c` and `c > rad(abc) ^ (1 + ε)`, where
`rad(n)` is the product of the distinct prime factors of `n`. The abc conjecture is open; it is a
hypothesis of each theorem.

The definitions `ABC.radical`, `Nat.Full`, `Nat.Powerful` and `Erdos936.EventuallyNotPowerful` and the statements are copied verbatim from formal-conjectures
(Apache-2.0), files `FormalConjectures/Wikipedia/ABC.lean`, `FormalConjectures/ErdosProblems/936.lean`, `FormalConjecturesForMathlib/Data/Nat/Full.lean`, with the same names. formal-conjectures states the hypothesis as the
theorem `ABC.abc`; this project cannot import formal-conjectures, so the hypothesis is written out,
copied verbatim from `ABC.abc`, with `open ABC in` so that `radical` resolves. Each theorem is named
after its formal-conjectures statement, with the suffix `_of_abc`.
-/

@[expose] public section

namespace ABC

/--
The radical of `n` denoted is the product of the distinct prime factors of `n`.
-/
def radical (n : ℕ) : ℕ := n.primeFactors.prod id

end ABC

namespace Nat

/--
A natural number $n$ is said to be $k$-full (or $k$-powerful) if for every prime factor $p$ of $n$,
the $k$-th power $p^k$ also divides $n$.
-/
def Full (k : ℕ) (n : ℕ) : Prop := ∀ p ∈ n.primeFactors, p^k ∣ n

/--
A powerful number is a natural number $n$ such that $p^2$ divides $n$ for every prime factor $p$ of
$n$: the $2$-full numbers.
-/
abbrev Powerful : ℕ → Prop := (2).Full

end Nat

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
  sorry

open ABC in
/-- $2^n - 1$ is powerful for only finitely many $n$.

The conclusion is formal-conjectures `Erdos936.erdos_936.variants.two_pow_sub_one`, verbatim; the hypothesis is
formal-conjectures `ABC.abc`, written out. -/
theorem erdos_936.variants.two_pow_sub_one_of_abc
    (habc : ∀ (ε : ℝ) (hε : 0 < ε),
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite) :
    EventuallyNotPowerful (2 ^ · - 1) :=
  sorry

open ABC in
/-- $n! + 1$ is powerful for only finitely many $n$.

The conclusion is formal-conjectures `Erdos936.erdos_936.variants.factorial_add_one`, verbatim; the hypothesis is
formal-conjectures `ABC.abc`, written out. -/
theorem erdos_936.variants.factorial_add_one_of_abc
    (habc : ∀ (ε : ℝ) (hε : 0 < ε),
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite) :
    EventuallyNotPowerful (·! + 1) :=
  sorry

open ABC in
/-- $n! - 1$ is powerful for only finitely many $n$.

The conclusion is formal-conjectures `Erdos936.erdos_936.variants.factorial_sub_one`, verbatim; the hypothesis is
formal-conjectures `ABC.abc`, written out. -/
theorem erdos_936.variants.factorial_sub_one_of_abc
    (habc : ∀ (ε : ℝ) (hε : 0 < ε),
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite) :
    EventuallyNotPowerful (·! - 1) :=
  sorry

end Erdos936
