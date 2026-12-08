# Erdős Problem #936 (four variants) from the abc conjecture: Palomar snapshot

This branch is the snapshot submitted to the Palomar registry. The `main` branch holds the full release.

**Result.** `Challenge.lean` states, and `Solution.lean` proves, that the abc conjecture in the form of formal-conjectures `ABC.abc` implies the four variants of Erdős Problem 936 in formal-conjectures (`Erdos936.erdos_936.variants.two_pow_add_one`, `two_pow_sub_one`, `factorial_add_one`, `factorial_sub_one`, commit 599cfdf): each of 2^n + 1, 2^n − 1, n! + 1 and n! − 1 is powerful for only finitely many n. Axioms: propext, Classical.choice, Quot.sound.

**Proof.** abc applied to (1, 2^n, 2^n + 1), (1, 2^n − 1, 2^n), (1, n!, n! + 1) and (1, n! − 1, n!): a powerful m has rad(m) ≤ m^(1/2), while rad(2^n) ≤ 2 and rad(n!) ≤ 4^n. The implications are due to P. A. CrowdMath (arXiv:2005.07321) for 2^n ± 1 and Cushing and Pascoe (arXiv:1611.01192) for n! ± 1. `AbcCond.masserOesterle_of_abcFinite` passes from `ABC.abc` to its constant form.

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `lake exe cache get && lake build`.

**License.** Apache-2.0 for the whole snapshot (`LICENSE`). Definitions and statements copied from formal-conjectures (Google DeepMind) are under its Apache-2.0 licence, as noted in each file.

Max Guillabert (CRX), 8 December 2026.
