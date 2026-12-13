# Erdős Problem #936, four variants: Lean 4 proof (formalisation of known results)

Lean-checked proof, conditional on abc, published 8 Dec 2026 (https://github.com/max-otc/crx-erdos-936, commit d9f0b7a). Unconditional since OpenAI's abc release on 12 Dec 2026; the Lean build against openai/math passes with standard axioms.

**Current version.** Branch `palomar-v2`, commit b31db27 (https://github.com/max-otc/crx-erdos-936/tree/b31db27810d02a6c4eced9b6f61cfb7881994dd3): the four formal-conjectures statements with no hypothesis. The abc input is `OAI.NumberTheory.ABC.abc.variants.lt_constant_mul` from openai/math (commit 0a7d702). Lean v4.34.1, Mathlib `d13f23b7`.

**Palomar submission.** Commit `bc8f84e` ports b31db27 to Lean v4.35.0-rc2 and Mathlib `0653561`. Its `OAI/` holds the import closure of `OAI.NumberTheory.ABC.Main` copied from `lean/` of openai/math commit 0a7d702, with toolchain edits only, listed in `OAI/PATCHES.md`; no statement changes:
- `NumberTheory/Transcendence/Arith/Place/Defs.lean`, lines 86 and 90: `AddMonoid.fg_of_addGroup_fg` (removed from Mathlib) becomes `AddGroup.fg_iff_addMonoid_fg.mp inferInstance`.
- `NumberTheory/Transcendence/Schanuel/TensorHeight/FiniteGeneration.lean`, line 31: destructures `Submonoid.FG` through `Submonoid.isMulFG_iff.mp hP`.
- `NumberTheory/Transcendence/Arith/Place/Value.lean`, line 62: `simp [WithZero.exp]` becomes `simp`, since `WithZero.log_exp` is now a simp lemma.
- `NumberTheory/Transcendence/Schanuel/TensorHeight/Weights.lean`, lines 110 and 138: builds and destructures `Submonoid.FG` through `Submonoid.isMulFG_iff`.

The `Solution.lean` comment on that commit says the `OAI/` files are copied verbatim; the list above is the exact change set.

**Credit.** senamakel published Lean proofs of these four implications first (`senamakel/conjectures-lean`, `Implications/ABC/Erdos936.lean`, 26 November 2026). The results are due to the CrowdMath project (arXiv:2005.07321, 2020) for 2^n ± 1 and to Cushing and Pascoe (arXiv:1611.01192, 2016) for n! ± 1. A Lean bridge from Alpöge's abc statement to the formal-conjectures abc is in `riccardobrasca/statements_12_07`. This repository is an independent formalisation.

## Version 1 (this branch, 8 December 2026)

**Statements.** The four variants of Erdős Problem #936 (2^n + 1, 2^n − 1, n! + 1 and n! − 1 are powerful for only finitely many n), copied verbatim from formal-conjectures (`ErdosProblems/936.lean`).

**Hypothesis.** The abc conjecture in the Masser–Oesterlé form (`MasserOesterle`, `AbcCond/Conjectures.lean`). `masserOesterle_of_statement` derives it from `AbcInequalityRationals.Statement`, released by L. Alpöge on 7 December 2026 (`Alpoge/`, fetched by `fetch-alpoge.sh` and checked by SHA-256).

**Theorems** (`AbcCond/Erdos936.lean`): `erdos_936_two_pow_add_one_of_abc`, `erdos_936_two_pow_sub_one_of_abc`, `erdos_936_factorial_add_one_of_abc`, `erdos_936_factorial_sub_one_of_abc` (each `MasserOesterle → …`; axioms propext, Classical.choice, Quot.sound), and the same four without `_of_abc` from Alpöge's statement.

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `./fetch-alpoge.sh && lake exe cache get && lake build`.

**License.** Apache-2.0 for `AbcCond/`. The files in `Alpoge/` belong to their author (`Alpoge/SOURCE.md`).

Max Guillabert (CRX), 8 and 12 December 2026.
