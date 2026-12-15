import ErdosStraus.Defs

/-!
# Erdős-Straus Conjecture (#108) - Universal Parametric Identities

Formalizes the algebraic laws generating Type I and Type II Egyptian fraction
decompositions of `4 / n`:
1. Universal 3-parameter Schinzel-Mordell law (Type II):
   `4 * a * b * c = c * n + a + b -> IsErdosStrausSol n (a * b) (a * c * n) (b * c * n)`
2. Dual Type I law:
   `4 * a * b * c = (b + c) * n + a -> IsErdosStrausSol n (a * b) (a * c) (b * c * n)`
3. Divisibility criterion:
   `c * (4 * a * b - n) = a + b` with `n < 4 * a * b`.
-/

namespace ErdosStraus

/--
Universal 3-Parameter Schinzel-Mordell Theorem (Type II):
For any positive parameters `a, b, c`, if `4 * a * b * c = c * n + a + b`,
then `(a * b, a * c * n, b * c * n)` is an exact Erdős-Straus solution.
-/
theorem universal_typeII_identity (a b c n : ℕ)
    (ha : a > 0) (hb : b > 0) (hc : c > 0) (hn : n > 0)
    (h_eq : 4 * a * b * c = c * n + a + b) :
    IsErdosStrausSol n (a * b) (a * c * n) (b * c * n) := by
  refine ⟨by positivity, by positivity, by positivity, ?_⟩
  have h_lhs :
      4 * (a * b) * (a * c * n) * (b * c * n) = (4 * a * b * c) * a * b * c * n ^ 2 := by
    ring
  have h_rhs :
      n * (a * b * (a * c * n) + a * c * n * (b * c * n) + a * b * (b * c * n)) =
        (c * n + a + b) * a * b * c * n ^ 2 := by
    ring
  rw [h_lhs, h_rhs, h_eq]

/--
Universal 3-Parameter Dual Identity (Type I):
For any positive parameters `a, b, c`, if `4 * a * b * c = (b + c) * n + a`,
then `(a * b, a * c, b * c * n)` is an exact Erdős-Straus solution.
-/
theorem universal_typeI_identity (a b c n : ℕ)
    (ha : a > 0) (hb : b > 0) (hc : c > 0) (hn : n > 0)
    (h_eq : 4 * a * b * c = (b + c) * n + a) :
    IsErdosStrausSol n (a * b) (a * c) (b * c * n) := by
  refine ⟨by positivity, by positivity, by positivity, ?_⟩
  have h_lhs :
      4 * (a * b) * (a * c) * (b * c * n) = (4 * a * b * c) * a * b * c * n := by
    ring
  have h_rhs :
      n * (a * b * (a * c) + a * c * (b * c * n) + a * b * (b * c * n)) =
        ((b + c) * n + a) * a * b * c * n := by
    ring
  rw [h_lhs, h_rhs, h_eq]

/--
Divisibility form of the Type II law:
If `n < 4 * a * b` and `c * (4 * a * b - n) = a + b`, then `n` has an Erdős-Straus solution.
-/
theorem hasErdosStrausSol_of_divisibility (a b c n : ℕ)
    (ha : a > 0) (hb : b > 0) (hc : c > 0) (hn : n > 0)
    (h_lt : n < 4 * a * b) (h_div : c * (4 * a * b - n) = a + b) :
    HasErdosStrausSol n := by
  have h_eq : 4 * a * b * c = c * n + a + b := by
    have h_sub : c * (4 * a * b - n) + c * n = c * (4 * a * b) := by
      rw [← Nat.mul_add, Nat.sub_add_cancel (Nat.le_of_lt h_lt)]
    linarith
  exact ⟨a * b, a * c * n, b * c * n, universal_typeII_identity a b c n ha hb hc hn h_eq⟩

end ErdosStraus
