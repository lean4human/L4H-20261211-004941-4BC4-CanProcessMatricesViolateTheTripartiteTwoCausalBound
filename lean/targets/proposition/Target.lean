import Mathlib

def wishpool_target_prop : Prop :=
  let isPositive {ι : Type} [Fintype ι] (M : Matrix ι ι ℂ) : Prop :=
    (∀ i j, M j i = star (M i j)) ∧
      ∀ v : ι → ℂ,
        0 ≤ (Finset.sum Finset.univ (fun i =>
          Finset.sum Finset.univ (fun j => star (v i) * M i j * v j))).re
  let isChannel (dIn dOut : ℕ)
      (M : Matrix (Fin dIn × Fin dOut) (Fin dIn × Fin dOut) ℂ) : Prop :=
    isPositive M ∧
      ∀ i j : Fin dIn,
        Finset.sum Finset.univ (fun o : Fin dOut => M (i, o) (j, o)) =
          (if i = j then 1 else 0)
  let isLazyInstrument (dIn dOut : ℕ)
      (M : Fin 2 → Fin 2 → Matrix (Fin dIn × Fin dOut) (Fin dIn × Fin dOut) ℂ) : Prop :=
    (∀ x a : Fin 2, isPositive (M x a)) ∧
      (∀ x : Fin 2, isChannel dIn dOut (M x 0 + M x 1)) ∧
      M 0 1 = 0
  ∃ (dAIn dAOut dBIn dBOut dCIn dCOut : ℕ),
    let A := Fin dAIn × Fin dAOut
    let B := Fin dBIn × Fin dBOut
    let C := Fin dCIn × Fin dCOut
    let Joint := A × (B × C)
    ∃ (W : Matrix Joint Joint ℂ)
      (MA : Fin 2 → Fin 2 → Matrix A A ℂ)
      (MB : Fin 2 → Fin 2 → Matrix B B ℂ)
      (MC : Fin 2 → Fin 2 → Matrix C C ℂ),
      let processTrace (a : Matrix A A ℂ) (b : Matrix B B ℂ)
          (c : Matrix C C ℂ) : ℂ :=
        Finset.sum Finset.univ (fun i : Joint =>
          Finset.sum Finset.univ (fun j : Joint =>
            W i j * a j.1 i.1 * b j.2.1 i.2.1 * c j.2.2 i.2.2))
      let p (a b c x y z : Fin 2) : ℝ :=
        (processTrace (MA x a) (MB y b) (MC z c)).re
      0 < dAIn ∧ 0 < dAOut ∧ 0 < dBIn ∧ 0 < dBOut ∧ 0 < dCIn ∧ 0 < dCOut ∧
        isPositive W ∧
        (∀ (CA : Matrix A A ℂ) (CB : Matrix B B ℂ) (CC : Matrix C C ℂ),
          isChannel dAIn dAOut CA → isChannel dBIn dBOut CB → isChannel dCIn dCOut CC →
            processTrace CA CB CC = 1) ∧
        isLazyInstrument dAIn dAOut MA ∧
        isLazyInstrument dBIn dBOut MB ∧
        isLazyInstrument dCIn dCOut MC ∧
        1 + 2 * (p 1 0 0 1 0 0 + p 0 1 0 0 1 0 + p 0 0 1 0 0 1) -
          (p 1 1 0 1 1 0 + p 0 1 1 0 1 1 + p 1 0 1 1 0 1) < 0
