import Mathlib.LinearAlgebra.Matrix.Permanent
import Mathlib.Data.Nat.Dist
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Fintype.Perm

def speziaFirstRow (n : ℕ) (w : Equiv.Perm (Fin n)) : Matrix (Fin n) (Fin n) ℕ :=
  fun i j =>
    let d := Nat.dist i.val j.val
    if h : d < n then (w ⟨d, h⟩).val + 1 else 0

noncomputable def speziaDistinctPermanents (n : ℕ) : ℕ :=
  (Finset.univ.image fun w : Equiv.Perm (Fin n) =>
    (speziaFirstRow n w).permanent).card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, speziaDistinctPermanents n +
    (if n = 2 then 1 else 0) + (if n = 4 then 1 else 0) = Nat.factorial n
