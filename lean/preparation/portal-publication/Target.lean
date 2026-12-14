import Mathlib

def wishpool_target_prop : Prop :=
  let wang : Fin 3 → Fin 9 → ℕ :=
    ![![4703, 39948, 16687, 48865, 89337, 171359, 177245, 187496, 264359],
      ![58827, 9195, 99687, 40617, 49755, 144753, 199135, 194389, 203642],
      ![63340, 9132, 99455, 58774, 67906, 122166, 190130, 171985, 217114]]
  ∀ k : ℕ, 0 < k →
    let Agent := Fin (3 + k)
    let Good := Fin (9 + k)
    ∃ weights : Agent → Good → ℕ,
      (∀ i g, 0 < weights i g) ∧
      (∀ i : Fin 3, ∀ g : Fin 9,
        weights (Fin.castAdd k i) (Fin.castAdd k g) = wang i g) ∧
      let own (a : Good → Agent) (i : Agent) : ℕ :=
        ((Finset.univ : Finset Good).filter (fun g => a g = i)).sum (weights i)
      let part (a : Good → Agent) (i j : Agent) (cut : Good → Bool) (side : Bool) : ℕ :=
        ((Finset.univ : Finset Good).filter
          (fun g => (a g = i ∨ a g = j) ∧ cut g = side)).sum (weights i)
      let cutValue (a : Good → Agent) (i j : Agent) (cut : Good → Bool) : ℕ :=
        min (part a i j cut true) (part a i j cut false)
      (∃ a : Good → Agent, ∀ i j : Agent, i ≠ j → ∀ cut : Good → Bool,
        87151 * cutValue a i j cut ≤ 88293 * own a i) ∧
      (∀ a : Good → Agent, ∃ (i j : Agent) (cut : Good → Bool),
        i ≠ j ∧ 0 < cutValue a i j cut ∧
        88293 * own a i ≤ 87151 * cutValue a i j cut)
