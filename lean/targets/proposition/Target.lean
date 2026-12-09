import Mathlib.Data.Fin.Basic
import Mathlib.Data.List.Range
import Mathlib.Data.Set.Card
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Order.Hom.Basic

open Function

/-- The cycle containing `m`, read from `m` until it returns to `m`.
A permutation written as a list `p` has image `p[x - 1]` at the label `x`. -/
def archerLaudoneCycleFrom (p : List ℕ) (m : ℕ) : List ℕ :=
  let image := fun x : ℕ => p.getD (x - 1) 0
  m :: ((List.range p.length).map (fun i => image^[i + 1] m)).takeWhile (· != m)

/-- In standard cycle form each cycle starts at its maximum. Concatenate these cycles in
increasing order of their maxima to obtain the fundamental bijection. -/
def archerLaudoneTheta (p : List ℕ) : List ℕ :=
  let cycle := archerLaudoneCycleFrom p
  ((List.range' 1 p.length).filter (fun m => (cycle m).all (· ≤ m))).flatMap cycle

/-- An occurrence of a classical length-three pattern is a subsequence with the same order. -/
def archerLaudoneContains (σ : Equiv.Perm (Fin 3)) (p : List ℕ) : Prop :=
  ∃ positions : Fin 3 ↪o Fin p.length, ∀ a b : Fin 3,
    p.get (positions a) < p.get (positions b) ↔ σ a < σ b

/-- Count the permutations of `[n]` avoiding `σ` and fixed by the `k`-th iterate. -/
noncomputable def archerLaudoneFixedAvoiderCount
    (n k : ℕ) (σ : Equiv.Perm (Fin 3)) : ℕ :=
  {p : List ℕ | p.Perm (List.range' 1 n) ∧ ¬ archerLaudoneContains σ p ∧
    archerLaudoneTheta^[k] p = p}.ncard

/-- Archer–Laudone, arXiv:2407.06338v1, Conjecture 5.9. -/
noncomputable def wishpool_target_prop : Prop :=
  ∀ (i j n : ℕ) (σ : Equiv.Perm (Fin 3)), 2 ≤ i → 2 ≤ j → 1 ≤ n →
    archerLaudoneFixedAvoiderCount n (2 ^ i) σ = archerLaudoneFixedAvoiderCount n (2 ^ j) σ
