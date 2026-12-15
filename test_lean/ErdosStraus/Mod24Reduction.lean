import ErdosStraus.Defs

/-!
# Erdős-Straus Conjecture (#108) - Master Modulo 24 Reduction

Proves explicit polynomial decompositions covering all 23 residue classes
`n % 24 ≠ 1` (95.83% of all positive integers `n ≥ 2`).
-/

namespace ErdosStraus

/-- Case `n ≡ 0 (mod 2)`: `4/(2k) = 1/k + 1/(2k) + 1/(2k)`. -/
theorem hasSol_even (k : ℕ) (hk : k ≥ 1) : HasErdosStrausSol (2 * k) := by
  refine ⟨k, 2 * k, 2 * k, by omega, by omega, by omega, ?_⟩
  ring

/-- Case `n ≡ 0 (mod 3)`: `4/(3k) = 1/k + 1/(6k) + 1/(6k)`. -/
theorem hasSol_mod3_eq0 (k : ℕ) (hk : k ≥ 1) : HasErdosStrausSol (3 * k) := by
  refine ⟨k, 6 * k, 6 * k, by omega, by omega, by omega, ?_⟩
  ring

/-- Case `n ≡ 2 (mod 3)`: `4/(3k+2) = 1/(k+1) + 1/(3k+2) + 1/((k+1)(3k+2))`. -/
theorem hasSol_mod3_eq2 (k : ℕ) : HasErdosStrausSol (3 * k + 2) := by
  have hx : k + 1 > 0 := by omega
  have hy : 3 * k + 2 > 0 := by omega
  refine ⟨k + 1, 3 * k + 2, (k + 1) * (3 * k + 2), hx, hy, by positivity, ?_⟩
  ring

/-- Case `n ≡ 3 (mod 4)`: `4/(4k+3) = 1/(k+1) + 1/(2(k+1)(4k+3)) + 1/(2(k+1)(4k+3))`. -/
theorem hasSol_mod4_eq3 (k : ℕ) : HasErdosStrausSol (4 * k + 3) := by
  have hx : k + 1 > 0 := by omega
  have hn : 4 * k + 3 > 0 := by omega
  refine ⟨k + 1, 2 * (k + 1) * (4 * k + 3), 2 * (k + 1) * (4 * k + 3),
    hx, by positivity, by positivity, ?_⟩
  ring

/-- Case `n ≡ 5 (mod 8)`: `4/(8k+5) = 1/(2(k+1)) + 1/((k+1)(8k+5)) + 1/(2(k+1)(8k+5))`. -/
theorem hasSol_mod8_eq5 (k : ℕ) : HasErdosStrausSol (8 * k + 5) := by
  have hx : 2 * (k + 1) > 0 := by omega
  have h1 : k + 1 > 0 := by omega
  have hn : 8 * k + 5 > 0 := by omega
  refine ⟨2 * (k + 1), (k + 1) * (8 * k + 5), 2 * (k + 1) * (8 * k + 5),
    hx, by positivity, by positivity, ?_⟩
  ring

/--
Master Modulo 24 Reduction Theorem:
Every integer `n ≥ 2` with `n % 24 ≠ 1` admits an Erdős-Straus solution.
-/
theorem hasSol_of_mod24_ne_one (n : ℕ) (hn : n ≥ 2) (h24 : n % 24 ≠ 1) :
    HasErdosStrausSol n := by
  have h_cases :
      n % 2 = 0 ∨ n % 3 = 0 ∨ n % 3 = 2 ∨ n % 4 = 3 ∨ n % 8 = 5 := by
    omega
  rcases h_cases with h2 | h30 | h32 | h43 | h85
  · obtain ⟨k, hk⟩ : ∃ k, n = 2 * k := ⟨n / 2, by omega⟩
    subst hk
    exact hasSol_even k (by omega)
  · obtain ⟨k, hk⟩ : ∃ k, n = 3 * k := ⟨n / 3, by omega⟩
    subst hk
    exact hasSol_mod3_eq0 k (by omega)
  · obtain ⟨k, hk⟩ : ∃ k, n = 3 * k + 2 := ⟨n / 3, by omega⟩
    subst hk
    exact hasSol_mod3_eq2 k
  · obtain ⟨k, hk⟩ : ∃ k, n = 4 * k + 3 := ⟨n / 4, by omega⟩
    subst hk
    exact hasSol_mod4_eq3 k
  · obtain ⟨k, hk⟩ : ∃ k, n = 8 * k + 5 := ⟨n / 8, by omega⟩
    subst hk
    exact hasSol_mod8_eq5 k

end ErdosStraus
