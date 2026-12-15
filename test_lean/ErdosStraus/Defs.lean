import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Erdős-Straus Conjecture (#108) - Core Definitions and Divisor Lifting

This module defines the cleared-denominator Diophantine equation for the
Erdős-Straus conjecture:
$$ \frac{4}{n} = \frac{1}{x} + \frac{1}{y} + \frac{1}{z} \iff 4xyz = n(xy + yz + xz) $$
with $x, y, z \in \mathbb{N}_{>0}$, and establishes fundamental structural lemmas:
- Permutation symmetries of solution triples
- The Divisor Lifting Theorem: any solution for $d \mid n$ lifts to $n$,
  reducing the conjecture to prime integers $p$.
-/

namespace ErdosStraus

/-- Cleared-denominator Erdős-Straus solution predicate in positive integers. -/
def IsErdosStrausSol (n x y z : ℕ) : Prop :=
  x > 0 ∧ y > 0 ∧ z > 0 ∧ 4 * x * y * z = n * (x * y + y * z + x * z)

/-- Existence of an Erdős-Straus decomposition for `n`. -/
def HasErdosStrausSol (n : ℕ) : Prop :=
  ∃ x y z : ℕ, IsErdosStrausSol n x y z

/-- Symmetry in the first two denominators. -/
theorem IsErdosStrausSol.swap_xy {n x y z : ℕ} (h : IsErdosStrausSol n x y z) :
    IsErdosStrausSol n y x z := by
  rcases h with ⟨hx, hy, hz, heq⟩
  refine ⟨hy, hx, hz, ?_⟩
  linarith

/-- Symmetry in the last two denominators. -/
theorem IsErdosStrausSol.swap_yz {n x y z : ℕ} (h : IsErdosStrausSol n x y z) :
    IsErdosStrausSol n x z y := by
  rcases h with ⟨hx, hy, hz, heq⟩
  refine ⟨hx, hz, hy, ?_⟩
  linarith

/-- Scaling a solution for `d` by any positive factor `m` yields a solution for `d * m`. -/
theorem IsErdosStrausSol.scale {d m x y z : ℕ} (hm : m > 0) (h : IsErdosStrausSol d x y z) :
    IsErdosStrausSol (d * m) (m * x) (m * y) (m * z) := by
  rcases h with ⟨hx, hy, hz, heq⟩
  refine ⟨by positivity, by positivity, by positivity, ?_⟩
  have h1 : 4 * (m * x) * (m * y) * (m * z) = m ^ 3 * (4 * x * y * z) := by ring
  have h2 :
      d * m * (m * x * (m * y) + m * y * (m * z) + m * x * (m * z)) =
        m ^ 3 * (d * (x * y + y * z + x * z)) := by
    ring
  rw [h1, h2, heq]

/--
Divisor Lifting Theorem:
If `d ∣ n` with `n > 0` and `d` admits an Erdős-Straus solution, then `n` also admits one.
In particular, any minimal counterexample to the Erdős-Straus conjecture must be prime.
-/
theorem hasErdosStrausSol_of_dvd {d n : ℕ} (hn : n > 0) (hdvd : d ∣ n)
    (hsol : HasErdosStrausSol d) : HasErdosStrausSol n := by
  rcases hdvd with ⟨m, rfl⟩
  have hm : m > 0 := by
    rcases Nat.eq_zero_or_pos m with rfl | hpos
    · simp at hn
    · exact hpos
  rcases hsol with ⟨x, y, z, h⟩
  exact ⟨m * x, m * y, m * z, h.scale hm⟩

/-- Explicit base solution for `n = 5`: `4/5 = 1/2 + 1/4 + 1/20`. -/
theorem hasErdosStrausSol_five : HasErdosStrausSol 5 := by
  refine ⟨2, 4, 20, by omega, by omega, by omega, ?_⟩
  ring

/-- Explicit base solution for `n = 7`: `4/7 = 1/2 + 1/28 + 1/28`. -/
theorem hasErdosStrausSol_seven : HasErdosStrausSol 7 := by
  refine ⟨2, 28, 28, by omega, by omega, by omega, ?_⟩
  ring

end ErdosStraus
