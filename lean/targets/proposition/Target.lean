import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    let chainLength (k : ℕ) : ℕ := 3 * (k + 1) - 1
    let Config (k : ℕ) : Type := Fin (chainLength k) → Bool
    let admissible (k : ℕ) (a : Config k) : Prop :=
      ∀ i j : Fin (chainLength k), i.val + 1 = j.val →
        ¬ (a i = true ∧ a j = true)
    let particleCount (k : ℕ) (a : Config k) : ℕ :=
      (Finset.univ.filter (fun i : Fin (chainLength k) => a i = true)).card
    let q (k : ℕ) (y : ℝ) (a b : Config k) : ℝ :=
      if admissible k a ∧ admissible k b then
        Finset.univ.sum (fun i : Fin (chainLength k) =>
          if b i = true ∧ a i = false ∧
              (∀ j : Fin (chainLength k), j ≠ i → a j = b j) then
            (if i.val % 3 = 1 then 1 else y) *
              (-1 : ℝ) ^ ((Finset.univ.filter (fun j : Fin (chainLength k) =>
                j.val < i.val ∧ b j = true)).card)
          else 0)
      else 0
    let ground (k : ℕ) (y : ℝ) (ψ : Config k → ℂ) : Prop :=
      (∃ a : Config k, ψ a ≠ 0) ∧
      (∀ a : Config k, ¬ (admissible k a ∧ particleCount k a = k + 1) →
        ψ a = 0) ∧
      (∀ a : Config k,
        Finset.univ.sum (fun b : Config k => (q k y a b : ℂ) * ψ b) = 0 ∧
        Finset.univ.sum (fun b : Config k => (q k y b a : ℂ) * ψ b) = 0)
    let density (k : ℕ) (ψ : Config k → ℂ) : ℝ :=
      (Finset.univ.sum (fun a : Config k =>
        if ∃ i : Fin (chainLength k), i.val = 0 ∧ a i = true then Complex.normSq (ψ a) else 0)) /
      (Finset.univ.sum (fun a : Config k => Complex.normSq (ψ a)))
    let limitDensity (y : ℝ) : ℝ :=
      let t := abs y
      if t = 0 then 1
      else if t ≤ 1 then
        (1 + 44 * t ^ 2 - 8 * t ^ 4 -
          (1 + 8 * t ^ 2) * Real.sqrt (1 + 8 * t ^ 2)) / (32 * t ^ 2)
      else
        (1 + 12 * t ^ 2 - 8 * t ^ 4 +
          8 * t * (t ^ 2 - 1) * Real.sqrt (t ^ 2 - 1)) / (16 * t ^ 2)
    ∀ y : ℝ,
      (∀ k : ℕ, ∃ ψ : Config k → ℂ, ground k y ψ) ∧
      (∀ states : (k : ℕ) → Config k → ℂ,
        (∀ k : ℕ, ground k y (states k)) →
        Filter.Tendsto (fun k : ℕ => density k (states k)) Filter.atTop
          (nhds (limitDensity y)))
