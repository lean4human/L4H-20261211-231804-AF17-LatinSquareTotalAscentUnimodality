import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ n : ℕ, 3 ≤ n →
      let first := n + 1
      let last := (n - 1) ^ 2 - 2
      let totalAscents (square : Fin n → Fin n → Fin n) : ℕ :=
        Finset.sum (Finset.univ : Finset (Fin n)) (fun col =>
          (Finset.univ.filter (fun row : Fin n =>
            if nextRow : row.val + 1 < n then
              square row col < square ⟨row.val + 1, nextRow⟩ col
            else False)).card)
      let counts (m : ℕ) : ℕ :=
        (Finset.univ.filter (fun square : Fin n → Fin n → Fin n =>
          (∀ row : Fin n, Function.Bijective (square row)) ∧
          (∀ col : Fin n, Function.Bijective (fun row : Fin n => square row col)) ∧
          totalAscents square = m)).card
      last < first ∨
        ∃ peak : ℕ, first ≤ peak ∧ peak ≤ last ∧
          (∀ m : ℕ, first ≤ m → m < peak → counts m ≤ counts (m + 1)) ∧
          (∀ m : ℕ, peak ≤ m → m < last → counts (m + 1) ≤ counts m)
