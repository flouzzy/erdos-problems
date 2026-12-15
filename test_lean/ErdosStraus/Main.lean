import ErdosStraus.Defs
import ErdosStraus.UniversalIdentity
import ErdosStraus.Mod24Reduction
import ErdosStraus.Mod840Reduction

/-!
# Erdős-Straus Conjecture (#108) - Main Modular Entry Point

Aggregates the certified modules of the `ErdosStraus` package:
- `ErdosStraus.Defs`: Diophantine predicate, symmetries, divisor lifting to primes.
- `ErdosStraus.UniversalIdentity`: Type I & Type II 3-parameter Schinzel-Mordell identities.
- `ErdosStraus.Mod24Reduction`: 23/24 (95.83%) modular covering.
- `ErdosStraus.Mod840Reduction`: 834/840 (99.29%) Mordell modular covering.
-/

namespace ErdosStraus

/--
Combined Structural & Modular Reduction Theorem:
Any integer `n ≥ 2` without an Erdős-Straus solution must lie in one of the
6 Mordell exceptional classes `{1, 121, 169, 289, 361, 529} (mod 840)` AND
every divisor `d ≥ 2` of `n` must also lack an Erdős-Straus solution.
-/
theorem counterexample_constraints (n : ℕ) (hn : n ≥ 2) (h_no : ¬ HasErdosStrausSol n) :
    IsMordellExceptionalMod840 n ∧ ∀ d : ℕ, d ∣ n → ¬ HasErdosStrausSol d := by
  constructor
  · by_contra h_not_exc
    exact h_no (hasSol_of_not_mordell_840 n hn h_not_exc)
  · intro d hdvd hdsol
    exact h_no (hasErdosStrausSol_of_dvd (by omega) hdvd hdsol)

end ErdosStraus
