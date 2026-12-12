# Erdős Problem #936, four variants: Lean 4 proof

Lean-checked proof, conditional on abc, published 8 Dec 2026 (https://github.com/max-otc/crx-erdos-936, commit d9f0b7a). Unconditional since OpenAI's abc release on 12 Dec 2026; the Lean build against openai/math passes with standard axioms.

**Credit.** senamakel published Lean proofs of the four implications from abc first (`senamakel/conjectures-lean`, `Implications/ABC/Erdos936.lean`, 26 November 2026). The results are due to the CrowdMath project (arXiv:2005.07321, 2020) for 2^n ± 1 and to Cushing and Pascoe (arXiv:1611.01192, 2016) for n! ± 1. This repository is an independent formalisation.

**Result.** `Challenge.lean` states, and `Solution.lean` proves, the four variants of Erdős Problem 936 in their formal-conjectures form (`Erdos936.erdos_936.variants.two_pow_add_one`, `two_pow_sub_one`, `factorial_add_one`, `factorial_sub_one`, commit 599cfdf): each of 2^n + 1, 2^n − 1, n! + 1 and n! − 1 is powerful for only finitely many n. Axioms: propext, Classical.choice, Quot.sound.

**Proof.** abc applied to (1, 2^n, 2^n + 1), (2^n − 1, 1, 2^n), (1, n!, n! + 1) and (n! − 1, 1, n!): a powerful m has rad(m) ≤ m^(1/2), while rad(2^n) ≤ 2 and rad(n!) ≤ 4^n. `Derivations.lean` holds the derivation from the constant form of abc. The abc input is `OAI.NumberTheory.ABC.abc.variants.lt_constant_mul` from openai/math (https://github.com/openai/math, commit 0a7d702).

**OAI/.** The import closure of `OAI.NumberTheory.ABC.Main` (507 files), copied from `lean/` of openai/math at commit 0a7d702 with the changes listed in `OAI/PATCHES.md`, under its Apache-2.0 licence (`OAI/LICENSE`). `OAI/SHA256SUMS` lists the files.

**Build.** Lean v4.35.0-rc2, Mathlib `065356127b1d`: `lake exe cache get && lake build`. `OAI/PATCHES.md` lists the changes to the openai/math files for this toolchain.

**History.** Branch `main` (8 December 2026) and branch `palomar` (commit 5eb0af3) prove the same statements from the abc conjecture as a hypothesis.

**License.** Apache-2.0 (`LICENSE`). Definitions and statements copied from formal-conjectures (Google DeepMind) are under its Apache-2.0 licence.

Max Guillabert (CRX), 12 December 2026.
