import Mathlib

def EspinosaGarciaWheel.wheelAdj (n : ℕ) (u v : Fin n) : Prop :=
  u ≠ v ∧ (u.val = 0 ∨ v.val = 0 ∨ u.val + 1 = v.val ∨ v.val + 1 = u.val ∨
    (u.val = 1 ∧ v.val = n - 1) ∨ (v.val = 1 ∧ u.val = n - 1))

instance EspinosaGarciaWheel.instDecidableWheelAdj (n : ℕ) :
    DecidableRel (EspinosaGarciaWheel.wheelAdj n) := fun u v => by
  unfold EspinosaGarciaWheel.wheelAdj
  infer_instance

def EspinosaGarciaWheel.infectedCount {n : ℕ} (adj : Fin n → Fin n → Prop)
    [DecidableRel adj] (f : Fin n → Fin 3) (v : Fin n) : ℕ :=
  (Finset.univ.filter fun u => adj v u ∧ f u = 1).card

def EspinosaGarciaWheel.step {n : ℕ} (adj : Fin n → Fin n → Prop) [DecidableRel adj]
    (R : ℕ) (f : Fin n → Fin 3) : Fin n → Fin 3 := fun v =>
  if f v = 1 then 2
  else if f v = 0 then (if EspinosaGarciaWheel.infectedCount adj f v = 0 then 0 else 1)
  else (if R ≤ EspinosaGarciaWheel.infectedCount adj f v then 1 else 0)

def EspinosaGarciaWheel.extinctionSet (n : ℕ) (adj : Fin n → Fin n → Prop)
    [DecidableRel adj] : Set ℕ :=
  {R | 0 < R ∧ ∀ f₀ : Fin n → Fin 2,
    ∃ t, (EspinosaGarciaWheel.step adj R)^[t] (fun v => (f₀ v).castSucc) = fun _ => 0}

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, Even n → 12 ≤ n →
    EspinosaGarciaWheel.extinctionSet n (EspinosaGarciaWheel.wheelAdj n) =
      {3} ∪ {R | n - 1 ≤ R}) ∧
  (∀ n : ℕ, Odd n → 17 ≤ n →
    EspinosaGarciaWheel.extinctionSet n (EspinosaGarciaWheel.wheelAdj n) =
      {4} ∪ {R | n - 1 ≤ R})
