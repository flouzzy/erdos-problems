import ErdosStraus.Defs
import ErdosStraus.UniversalIdentity
import ErdosStraus.Mod24Reduction
import ErdosStraus.Mod840Reduction
import ErdosStraus.Main

/-!
# Erdős-Straus Conjecture (#108) - Root Library Module

Root entry point for `lake build ErdosStraus`.
Re-exports all legacy theorem names for 100% backward compatibility with
existing preprints and verification scripts.
-/

abbrev is_erdos_straus_sol := ErdosStraus.IsErdosStrausSol

theorem erdos_straus_universal_identity (a b c n : ℕ)
    (ha : a > 0) (hb : b > 0) (hc : c > 0) (hn_pos : n > 0)
    (h_eq : 4 * a * b * c = c * n + a + b) :
    is_erdos_straus_sol n (a * b) (a * c * n) (b * c * n) :=
  ErdosStraus.universal_typeII_identity a b c n ha hb hc hn_pos h_eq

theorem erdos_straus_not_mod24_one (n : ℕ) (hn : n ≥ 2) (h24 : n % 24 ≠ 1) :
    ∃ x y z : ℕ, is_erdos_straus_sol n x y z :=
  ErdosStraus.hasSol_of_mod24_ne_one n hn h24

theorem erdos_straus_mordell_840 (n : ℕ) (hn : n ≥ 2)
    (h_not_exc : ¬ ErdosStraus.IsMordellExceptionalMod840 n) :
    ∃ x y z : ℕ, is_erdos_straus_sol n x y z :=
  ErdosStraus.hasSol_of_not_mordell_840 n hn h_not_exc
