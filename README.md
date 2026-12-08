# Erdős Problem #936, four variants, from the abc conjecture (formalisation of known results)

**Credit.** senamakel published Lean proofs of these four implications first (`senamakel/conjectures-lean`, `Implications/ABC/Erdos936.lean`, 26 November 2026). The results are due to the CrowdMath project (arXiv:2005.07321, 2020) for 2^n ± 1 and to Cushing and Pascoe (arXiv:1611.01192, 2016) for n! ± 1. A Lean bridge from Alpöge's abc statement to the formal-conjectures abc is in `riccardobrasca/statements_12_07`. This repository is an independent formalisation.

**Statements.** The four variants of Erdős Problem #936 (2^n + 1, 2^n − 1, n! + 1 and n! − 1 are powerful for only finitely many n), copied verbatim from formal-conjectures (`ErdosProblems/936.lean`).

**Hypothesis.** The abc conjecture in the Masser–Oesterlé form (`MasserOesterle`, `AbcCond/Conjectures.lean`). `masserOesterle_of_statement` derives it from `AbcInequalityRationals.Statement`, released by L. Alpöge on 7 December 2026 (`Alpoge/`, fetched by `fetch-alpoge.sh` and checked by SHA-256; its proof is not yet released).

**Theorems** (`AbcCond/Erdos936.lean`): `erdos_936_two_pow_add_one_of_abc`, `erdos_936_two_pow_sub_one_of_abc`, `erdos_936_factorial_add_one_of_abc`, `erdos_936_factorial_sub_one_of_abc` (each `MasserOesterle → …`; axioms propext, Classical.choice, Quot.sound), and the same four without `_of_abc` from Alpöge's statement (also `sorryAx` until his proof is released).

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`: `./fetch-alpoge.sh && lake exe cache get && lake build`.

**License.** Apache-2.0 for `AbcCond/`. The files in `Alpoge/` belong to their author (`Alpoge/SOURCE.md`).

Max Guillabert (CRX), 8 December 2026.
