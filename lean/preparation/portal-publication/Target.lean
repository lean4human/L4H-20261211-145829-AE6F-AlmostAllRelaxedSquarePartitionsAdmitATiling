import Mathlib

def wishpool_target_prop : Prop :=
  let Multiplicities (n : ℕ) : Type := (Fin n × Fin n) → Fin (n * n + 1)
  let isRelaxed (n : ℕ) (m : Multiplicities n) : Prop :=
    (∀ t : Fin n × Fin n, t.2 < t.1 → (m t).val = 0) ∧
      Finset.sum (Finset.univ : Finset (Fin n × Fin n))
        (fun t => (m t).val * (t.1.val + 1) * (t.2.val + 1)) = n * n
  let isTileable (n : ℕ) (m : Multiplicities n) : Prop :=
    let Copy : Type := Σ t : Fin n × Fin n, Fin ((m t).val)
    ∃ place : Copy → (ℕ × ℕ) × Bool,
      let leftEdge (i : Copy) : ℕ := (place i).1.1
      let bottomEdge (i : Copy) : ℕ := (place i).1.2
      let width (i : Copy) : ℕ :=
        if (place i).2 = true then i.1.2.val + 1 else i.1.1.val + 1
      let height (i : Copy) : ℕ :=
        if (place i).2 = true then i.1.1.val + 1 else i.1.2.val + 1
      let covers (i : Copy) (x y : ℕ) : Prop :=
        leftEdge i ≤ x ∧ x < leftEdge i + width i ∧
          bottomEdge i ≤ y ∧ y < bottomEdge i + height i
      (∀ i : Copy, leftEdge i + width i ≤ n ∧ bottomEdge i + height i ≤ n) ∧
        (∀ x y : Fin n, ∃ i : Copy,
          covers i x.val y.val ∧
            ∀ j : Copy, covers j x.val y.val → j = i)
  let relaxedCount (n : ℕ) : ℕ :=
    Nat.card { m : Multiplicities n // isRelaxed n m }
  let tilingCount (n : ℕ) : ℕ :=
    Nat.card { m : Multiplicities n // isRelaxed n m ∧ isTileable n m }
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 1 ≤ N ∧
    ∀ n : ℕ, N ≤ n → abs ((tilingCount n : ℝ) / (relaxedCount n : ℝ) - 1) < ε
