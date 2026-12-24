import Mathlib.Order.Lattice.Nat
import Mathlib.Data.Nat.GCD.Basic

def triangleStart (r : ℕ) : ℕ := r * (r + 1) / 2

noncomputable def triangleNext (j : ℕ) (xs : List ℕ) : ℕ :=
  let r := sInf {u : ℕ | j < triangleStart (u + 1)}
  let k := j - triangleStart r
  let above := triangleStart (r - 1) + k
  sInf {m : ℕ | 0 < m ∧ m ∉ xs ∧
    (k < r → Nat.gcd m (xs.getD above 0) > 1) ∧
    (0 < k → Nat.gcd m (xs.getD (above - 1) 0) > 1 ∧
      Nat.gcd m (xs.getD (j - 1) 0) > 1)}

noncomputable def trianglePrefix : ℕ → List ℕ
  | 0 => [2]
  | j + 1 => trianglePrefix j ++ [triangleNext (j + 1) (trianglePrefix j)]

noncomputable def triangleTerm (i : ℕ) : ℕ :=
  (trianglePrefix (i - 1)).getD (i - 1) 0

def branickyIndex (n : ℕ) (z : ℤ) : Prop :=
  (∃ i : ℕ, 1 ≤ i ∧ z = (i : ℤ) ∧ triangleTerm i = n ∧
    ∀ h : ℕ, 1 ≤ h → h < i → triangleTerm h ≠ n) ∨
  (z = -1 ∧ ∀ i : ℕ, 1 ≤ i → triangleTerm i ≠ n)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ i : ℕ, 1 ≤ i ∧ triangleTerm i = n ∧
    ∀ z : ℤ, branickyIndex n z ↔ z = (i : ℤ)
