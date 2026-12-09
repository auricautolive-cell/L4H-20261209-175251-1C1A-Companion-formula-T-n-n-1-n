import Mathlib

/-- Edge `i` (for `1 ≤ i+1 ≤ k`) of a walk `(x_0,…,x_k)`: the ordered pair `(x_i, x_{i+1})`
(source §1: "its edges are $(x_{i-1},x_i)$ for $1\leq i\leq k$"). -/
def a396659_edge {n k : ℕ} (x : Fin (k + 1) → Fin n) (i : Fin k) : Fin n × Fin n :=
  (x i.castSucc, x i.succ)

/-- Source §1: a length-`k` walk from `v` in the complete looped digraph on `n` labeled
vertices is counted in `T(n,k)` when its first `k-1` edges are distinct, its last edge
repeats an earlier edge, and its vertices include all of `V`. -/
def a396659_isCollisionWalk (n k : ℕ) (v : Fin n) (x : Fin (k + 1) → Fin n) : Prop :=
  x 0 = v ∧
  (∀ i j : Fin k, i.val + 1 < k → j.val + 1 < k →
      a396659_edge x i = a396659_edge x j → i = j) ∧
  (∃ i j : Fin k, i.val < j.val ∧ j.val + 1 = k ∧ a396659_edge x i = a396659_edge x j) ∧
  (∀ y : Fin n, ∃ m : Fin (k + 1), x m = y)

/-- `T(n,k)` with start vertex `v` (source §1). -/
noncomputable def a396659_T (n k : ℕ) (v : Fin n) : ℕ :=
  Nat.card {x : Fin (k + 1) → Fin n // a396659_isCollisionWalk n k v x}

/-- Theorem 1, companion formula: `T(n,n+1) = n!` for every `n ≥ 1` and every start `v`. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ v : Fin n, a396659_T n (n + 1) v = n.factorial
