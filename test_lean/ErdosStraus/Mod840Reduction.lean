import ErdosStraus.Defs
import ErdosStraus.Mod24Reduction

/-!
# Erdős-Straus Conjecture (#108) - Mordell's Modulo 840 Reduction Theorem

Extends the Modulo 24 reduction by eliminating all multiples of `5` and `7`
(via divisor lifting) as well as all non-quadratic residue classes modulo `5`
and modulo `7` intersecting `n ≡ 1 (mod 24)`:
- `n ≡ 73 (mod 120)` (`n ≡ 3 mod 5`)
- `n ≡ 97 (mod 120)` (`n ≡ 2 mod 5`)
- `n ≡ 73 (mod 168)` (`n ≡ 3 mod 7`)
- `n ≡ 97 (mod 168)` (`n ≡ 6 mod 7`)
- `n ≡ 145 (mod 168)` (`n ≡ 5 mod 7`)

This certifies **834 out of 840 residue classes (99.29%)**, leaving only the
6 Mordell quadratic-residue classes `{1, 121, 169, 289, 361, 529} (mod 840)`.
-/

namespace ErdosStraus

/-- Case `n ≡ 73 (mod 120)`. -/
theorem hasSol_mod120_eq73 (m : ℕ) : HasErdosStrausSol (120 * m + 73) := by
  have h1 : 3 * m + 2 > 0 := by omega
  have hn : 120 * m + 73 > 0 := by omega
  refine ⟨10 * (3 * m + 2), 5 * (120 * m + 73) * (3 * m + 2), 2 * (120 * m + 73) * (3 * m + 2),
    by positivity, by positivity, by positivity, ?_⟩
  ring

/-- Case `n ≡ 97 (mod 120)`. -/
theorem hasSol_mod120_eq97 (m : ℕ) : HasErdosStrausSol (120 * m + 97) := by
  have h1 : 6 * m + 5 > 0 := by omega
  have hn : 120 * m + 97 > 0 := by omega
  have hy : 1200 * m * m + 1970 * m + 810 > 0 := by positivity
  refine ⟨5 * (6 * m + 5), 1200 * m * m + 1970 * m + 810,
    (120 * m + 97) * (6 * m + 5) * (1200 * m * m + 1970 * m + 810),
    by positivity, hy, by positivity, ?_⟩
  ring

/-- Case `n ≡ 73 (mod 168)`. -/
theorem hasSol_mod168_eq73 (m : ℕ) : HasErdosStrausSol (168 * m + 73) := by
  have h1 : 2 * m + 1 > 0 := by omega
  have hn : 168 * m + 73 > 0 := by omega
  refine ⟨21 * (2 * m + 1), 2 * (168 * m + 73) * (2 * m + 1), 42 * (168 * m + 73) * (2 * m + 1),
    by positivity, by positivity, by positivity, ?_⟩
  ring

/-- Case `n ≡ 97 (mod 168)`. -/
theorem hasSol_mod168_eq97 (m : ℕ) : HasErdosStrausSol (168 * m + 97) := by
  have h1 : 3 * m + 2 > 0 := by omega
  have hn : 168 * m + 97 > 0 := by omega
  refine ⟨14 * (3 * m + 2), 14 * (168 * m + 97) * (3 * m + 2), (168 * m + 97) * (3 * m + 2),
    by positivity, by positivity, by positivity, ?_⟩
  ring

/-- Case `n ≡ 145 (mod 168)`. -/
theorem hasSol_mod168_eq145 (m : ℕ) : HasErdosStrausSol (168 * m + 145) := by
  have h1 : m + 1 > 0 := by omega
  have hn : 168 * m + 145 > 0 := by omega
  refine ⟨42 * (m + 1), 21 * (168 * m + 145) * (m + 1), 2 * (168 * m + 145) * (m + 1),
    by positivity, by positivity, by positivity, ?_⟩
  ring

/-- Predicate identifying the 6 Mordell exceptional residue classes modulo 840. -/
def IsMordellExceptionalMod840 (n : ℕ) : Prop :=
  n % 840 = 1 ∨ n % 840 = 121 ∨ n % 840 = 169 ∨
  n % 840 = 289 ∨ n % 840 = 361 ∨ n % 840 = 529

/-- Finite kernel-decidable split over the 35 classes `r = 24 * t + 1 < 840`. -/
private lemma mod840_split_aux : ∀ t : Fin 35,
    let r := 24 * t.val + 1
    r ≠ 1 → r ≠ 121 → r ≠ 169 → r ≠ 289 → r ≠ 361 → r ≠ 529 →
    r % 5 = 0 ∨ r % 7 = 0 ∨
    r % 120 = 73 ∨ r % 120 = 97 ∨
    r % 168 = 73 ∨ r % 168 = 97 ∨ r % 168 = 145 := by
  decide

/--
Mordell's Modulo 840 Reduction Theorem (1967):
Every integer `n ≥ 2` outside the 6 quadratic-residue classes
`{1, 121, 169, 289, 361, 529} (mod 840)` admits an Erdős-Straus solution.
This covers 834/840 (99.29%) of all positive integers.
-/
theorem hasSol_of_not_mordell_840 (n : ℕ) (hn : n ≥ 2)
    (h_not_exc : ¬ IsMordellExceptionalMod840 n) :
    HasErdosStrausSol n := by
  by_cases h24 : n % 24 = 1
  · set r := n % 840 with hr_def
    have hr_lt : r < 840 := Nat.mod_lt n (by omega)
    have hr24 : r % 24 = 1 := by omega
    have ht_lt : r / 24 < 35 := by omega
    have hr_eq : 24 * (r / 24) + 1 = r := by omega
    unfold IsMordellExceptionalMod840 at h_not_exc
    have h_split := mod840_split_aux ⟨r / 24, ht_lt⟩
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    dsimp only at h_split
    rw [hr_eq] at h_split
    rcases h_split with h5 | h7 | h120_73 | h120_97 | h168_73 | h168_97 | h168_145
    · have hn5 : n % 5 = 0 := by omega
      exact hasErdosStrausSol_of_dvd (by omega) (Nat.dvd_of_mod_eq_zero hn5) hasErdosStrausSol_five
    · have hn7 : n % 7 = 0 := by omega
      exact hasErdosStrausSol_of_dvd (by omega) (Nat.dvd_of_mod_eq_zero hn7) hasErdosStrausSol_seven
    · obtain ⟨m, hm⟩ : ∃ m, n = 120 * m + 73 := ⟨n / 120, by omega⟩
      subst hm
      exact hasSol_mod120_eq73 m
    · obtain ⟨m, hm⟩ : ∃ m, n = 120 * m + 97 := ⟨n / 120, by omega⟩
      subst hm
      exact hasSol_mod120_eq97 m
    · obtain ⟨m, hm⟩ : ∃ m, n = 168 * m + 73 := ⟨n / 168, by omega⟩
      subst hm
      exact hasSol_mod168_eq73 m
    · obtain ⟨m, hm⟩ : ∃ m, n = 168 * m + 97 := ⟨n / 168, by omega⟩
      subst hm
      exact hasSol_mod168_eq97 m
    · obtain ⟨m, hm⟩ : ∃ m, n = 168 * m + 145 := ⟨n / 168, by omega⟩
      subst hm
      exact hasSol_mod168_eq145 m
  · exact hasSol_of_mod24_ne_one n hn h24

end ErdosStraus
