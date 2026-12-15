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

/-- Finite kernel split over the 35 classes `r = 24 * t + 1 < 840`. -/
private theorem mod840_split_aux (t : ℕ) (ht : t < 35)
    (h1 : 24 * t + 1 ≠ 1) (h2 : 24 * t + 1 ≠ 121) (h3 : 24 * t + 1 ≠ 169)
    (h4 : 24 * t + 1 ≠ 289) (h5 : 24 * t + 1 ≠ 361) (h6 : 24 * t + 1 ≠ 529) :
    (24 * t + 1) % 5 = 0 ∨ (24 * t + 1) % 7 = 0 ∨
    (24 * t + 1) % 120 = 73 ∨ (24 * t + 1) % 120 = 97 ∨
    (24 * t + 1) % 168 = 73 ∨ (24 * t + 1) % 168 = 97 ∨ (24 * t + 1) % 168 = 145 := by
  have hcases :
      t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 ∨ t = 6 ∨
      t = 7 ∨ t = 8 ∨ t = 9 ∨ t = 10 ∨ t = 11 ∨ t = 12 ∨ t = 13 ∨
      t = 14 ∨ t = 15 ∨ t = 16 ∨ t = 17 ∨ t = 18 ∨ t = 19 ∨ t = 20 ∨
      t = 21 ∨ t = 22 ∨ t = 23 ∨ t = 24 ∨ t = 25 ∨ t = 26 ∨ t = 27 ∨
      t = 28 ∨ t = 29 ∨ t = 30 ∨ t = 31 ∨ t = 32 ∨ t = 33 ∨ t = 34 := by
    omega
  rcases hcases with
    rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> omega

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
  · have hr_lt : n % 840 < 840 := Nat.mod_lt n (by omega)
    have hr24 : (n % 840) % 24 = 1 := by omega
    have ht_lt : (n % 840) / 24 < 35 := by omega
    have hr_eq : 24 * ((n % 840) / 24) + 1 = n % 840 := by omega
    unfold IsMordellExceptionalMod840 at h_not_exc
    have hr1 : n % 840 ≠ 1 := fun h => h_not_exc (Or.inl h)
    have hr2 : n % 840 ≠ 121 := fun h => h_not_exc (Or.inr (Or.inl h))
    have hr3 : n % 840 ≠ 169 := fun h => h_not_exc (Or.inr (Or.inr (Or.inl h)))
    have hr4 : n % 840 ≠ 289 := fun h => h_not_exc (Or.inr (Or.inr (Or.inr (Or.inl h))))
    have hr5 : n % 840 ≠ 361 := fun h => h_not_exc (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
    have hr6 : n % 840 ≠ 529 := fun h => h_not_exc (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h)))))
    rw [← hr_eq] at hr1 hr2 hr3 hr4 hr5 hr6
    have h_split := mod840_split_aux ((n % 840) / 24) ht_lt hr1 hr2 hr3 hr4 hr5 hr6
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
