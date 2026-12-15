# Blueprint modulaire Lean 4 - Conjecture d'Erdős-Straus (#108)

## Objectif cible (énoncé canonique Mathlib)
```lean
∀ n : ℕ, n ≥ 2 → ErdosStraus.HasErdosStrausSol n
```

## Graphe de dépendances (DAG) et avancement par lots

| Lot | Module Lean 4 | Résultat formalisé | Statut CI |
| :--- | :--- | :--- | :--- |
| **Lot 1** | `ErdosStraus/Defs.lean` | Prédicat diophantien, symétries, théorème de relèvement par diviseur (réduction aux nombres premiers) | Prêt pour CI (`0 sorry`) |
| **Lot 1** | `ErdosStraus/UniversalIdentity.lean` | Lois universelles 3-paramètres Type I et Type II (Schinzel-Mordell) + critère de divisibilité | Prêt pour CI (`0 sorry`) |
| **Lot 1** | `ErdosStraus/Mod24Reduction.lean` | Couverture de 23/24 classes résiduelles (95,83 %) | Prêt pour CI (`0 sorry`) |
| **Lot 1** | `ErdosStraus/Mod840Reduction.lean` | Théorème de réduction de Mordell (1967) : 834/840 classes couvertes (99,29 %), 6 classes résiduelles quadratiques restantes | Prêt pour CI (`0 sorry`) |
| **Lot 1** | `ErdosStraus/Main.lean` | Assemblage et contraintes sur tout contre-exemple minimal | Prêt pour CI (`0 sorry`) |
| **Lot 2** | `ErdosStraus/QuadraticObstructions.lean` | Élimination de nouvelles classes modulo 27 720 (facteurs 11, 13, 17, 19, 23) | Planifié |
| **Lot 3** | `ErdosStraus/ElsholtzTaoDensity.lean` | Comptage Type I / Type II et théorème de densité asymptotique 1 (Vaughan / Elsholtz-Tao) | Planifié |
| **Lot 4** | `ErdosStraus/FullConjecture.lean` | Conjecture complète pour tout `n ≥ 2` (problème ouvert) | Ouvert |

## Vérification déportée (zéro pollution VPS)
Ce paquet est compilé et vérifié automatiquement via GitHub Actions (`lake build ErdosStraus` + audit `0 sorry` / `0 axiome ad hoc`) sans aucun cache `.lake` sur le VPS.
