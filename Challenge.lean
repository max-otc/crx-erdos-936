module

public import Mathlib

/-!
# Erdős Problem 936, four variants

The definitions `Nat.Full`, `Nat.Powerful` and `Erdos936.EventuallyNotPowerful` and the four
statements are copied verbatim from formal-conjectures
(https://github.com/google-deepmind/formal-conjectures, commit `599cfdf`, Apache-2.0), files
`FormalConjecturesForMathlib/Data/Nat/Full.lean` and `FormalConjectures/ErdosProblems/936.lean`,
with the same names.
-/

@[expose] public section

namespace Nat

/--
A natural number $n$ is said to be $k$-full (or $k$-powerful) if for every prime factor $p$ of $n$,
the $k$-th power $p^k$ also divides $n$.
-/
def Full (k : ℕ) (n : ℕ) : Prop := ∀ p ∈ n.primeFactors, p^k ∣ n

/--
A [Powerful number](https://en.wikipedia.org/wiki/Powerful_number) is a natural number $n$ where
for every prime divisor $p$, $p^2$ divides $n$.
Powerful numbers are also known as "squareful", "square-full", or "$2$-full".
-/
abbrev Powerful : ℕ → Prop := (2).Full

end Nat

open Filter Nat

namespace Erdos936

/--
The predicate that `a n` is only powerful for finitely many `n`.
-/
def EventuallyNotPowerful (a : ℕ → ℕ) : Prop := atTop.Eventually (fun n => ¬ (a n).Powerful)

/-- Is $2^n + 1$ powerful for finitely many $n$? -/
theorem erdos_936.variants.two_pow_add_one :
   EventuallyNotPowerful (2 ^ · + 1) := by
  sorry

/-- Is $2^n - 1$ powerful for finitely many $n$? -/
theorem erdos_936.variants.two_pow_sub_one :
   EventuallyNotPowerful (2 ^ · - 1) := by
  sorry

/-- Is $n! + 1$ powerful for finitely many $n$? -/
theorem erdos_936.variants.factorial_add_one :
   EventuallyNotPowerful (·! + 1) := by
  sorry

/-- Is $n! - 1$ powerful for finitely many $n$? -/
theorem erdos_936.variants.factorial_sub_one :
   EventuallyNotPowerful (·! - 1) := by
  sorry

end Erdos936
