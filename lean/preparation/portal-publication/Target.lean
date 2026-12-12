import Mathlib

def wishpool_target_prop : Prop :=
  let operatorNorm {ι : Type} [Fintype ι] (C : Matrix ι ι ℂ) : ℝ :=
    sSup
      (Set.image
        (fun v : ι → ℂ =>
          Real.sqrt
            (Finset.sum Finset.univ fun i =>
              Complex.normSq (Finset.sum Finset.univ fun j => C i j * v j)))
        {v : ι → ℂ | (Finset.sum Finset.univ fun i => Complex.normSq (v i)) = 1})
  let sharp {ι : Type} [Fintype ι] [DecidableEq ι] (C : Matrix ι ι ℂ) : Prop :=
    Matrix.conjTranspose C = C ∧ C * C = 1
  let orderScore {ι : Type} [Fintype ι] (C D : Matrix ι ι ℂ) : ℝ :=
    operatorNorm (C * D - D * C) / 4
  let sign (b : Bool) : ℝ := if b then 1 else -1
  ∀ (n m dA dB : ℕ), 0 < n → 0 < m → 0 < dA → 0 < dB →
    ∀ (M : Matrix (Fin n) (Fin m) ℝ)
      (A : Fin n → Matrix (Fin dA) (Fin dA) ℂ)
      (B : Fin m → Matrix (Fin dB) (Fin dB) ℂ),
      (∀ x, sharp (A x)) → (∀ y, sharp (B y)) →
      let bell : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ :=
        fun i j =>
          Finset.sum Finset.univ fun x =>
            Finset.sum Finset.univ fun y =>
              (M x y : ℂ) * A x i.1 j.1 * B y i.2 j.2
      let classicalBound : ℝ :=
        sSup
          (Set.range fun st : (Fin n → Bool) × (Fin m → Bool) =>
            Finset.sum Finset.univ fun x =>
              Finset.sum Finset.univ fun y =>
                M x y * sign (st.1 x) * sign (st.2 y))
      let orderTerm : ℝ :=
        Finset.sum Finset.univ fun x =>
          Finset.sum (Finset.univ.filter fun x' => x ≠ x') fun x' =>
            Finset.sum Finset.univ fun y =>
              Finset.sum (Finset.univ.filter fun y' => y ≠ y') fun y' =>
                |M x y * M x' y'| * orderScore (A x) (A x') * orderScore (B y) (B y')
      operatorNorm bell ^ 2 ≤ classicalBound ^ 2 + 4 * orderTerm
