import Mathlib

open scoped BigOperators

/-! The occurrence coefficient and a finite recurrence from two marked points. -/

def GaoSeparableMesh.Contains {k n : ℕ}
    (σ : Equiv.Perm (Fin k)) (π : Equiv.Perm (Fin n)) : Prop :=
  ∃ f : Fin k ↪o Fin n, ∀ i j, σ i < σ j ↔ π (f i) < π (f j)

def GaoSeparableMesh.pattern2413 : Equiv.Perm (Fin 4) where
  toFun := ![1, 3, 0, 2]
  invFun := ![2, 0, 3, 1]
  left_inv := by decide
  right_inv := by decide

def GaoSeparableMesh.pattern3142 : Equiv.Perm (Fin 4) where
  toFun := ![2, 0, 3, 1]
  invFun := ![1, 3, 0, 2]
  left_inv := by decide
  right_inv := by decide

def GaoSeparableMesh.Avoids {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ¬ GaoSeparableMesh.Contains GaoSeparableMesh.pattern2413 π ∧
    ¬ GaoSeparableMesh.Contains GaoSeparableMesh.pattern3142 π

def GaoSeparableMesh.box {n : ℕ} (π : Equiv.Perm (Fin n)) (i j r : Fin n) : ℕ × ℕ :=
  ((if i < r then 1 else 0) + (if j < r then 1 else 0),
    (if π i < π r then 1 else 0) + (if π j < π r then 1 else 0))

def GaoSeparableMesh.IsOccurrence {n : ℕ} (R : Finset (ℕ × ℕ))
    (π : Equiv.Perm (Fin n)) (i j : Fin n) : Prop :=
  i < j ∧ π i < π j ∧ ∀ r, r ≠ i → r ≠ j → GaoSeparableMesh.box π i j r ∉ R

def GaoSeparableMesh.occ {n : ℕ} (R : Finset (ℕ × ℕ)) (π : Equiv.Perm (Fin n)) : ℕ := by
  letI : DecidablePred (fun p : Fin n × Fin n => GaoSeparableMesh.IsOccurrence R π p.1 p.2) :=
    fun p => by
      unfold GaoSeparableMesh.IsOccurrence
      infer_instance
  exact (((Finset.univ : Finset (Fin n)) ×ˢ (Finset.univ : Finset (Fin n))).filter
    fun p : Fin n × Fin n => GaoSeparableMesh.IsOccurrence R π p.1 p.2).card

/-- The paper counts the nonempty separable permutations. -/
noncomputable def GaoSeparableMesh.literalCoefficient (R : Finset (ℕ × ℕ)) (n k : ℕ) : ℕ :=
  if n = 0 then 0 else
    Nat.card {π : {p : Equiv.Perm (Fin n) // GaoSeparableMesh.Avoids p} //
      GaoSeparableMesh.occ R π.val = k}

abbrev GaoSeparableMesh.Grid (d : ℕ) := Fin (d + 1) × Fin (d + 1)

/-- Zero, one or two marks. With two marks, the Boolean records increasing order. -/
abbrev GaoSeparableMesh.State :=
  Unit ⊕ (Finset (GaoSeparableMesh.Grid 1) ⊕ (Bool × Finset (GaoSeparableMesh.Grid 2)))

abbrev GaoSeparableMesh.Vector := GaoSeparableMesh.State → ℕ

def GaoSeparableMesh.unmarked : GaoSeparableMesh.State := .inl ()

def GaoSeparableMesh.markedSingleton : GaoSeparableMesh.State := .inr (.inl ∅)

def GaoSeparableMesh.degree : GaoSeparableMesh.State → ℕ
  | .inl _ => 0
  | .inr (.inl _) => 1
  | .inr (.inr _) => 2

def GaoSeparableMesh.increasingPair : GaoSeparableMesh.State → Bool
  | .inr (.inr (inc, _)) => inc
  | _ => false

def GaoSeparableMesh.gridEmbedding (d : ℕ) : GaoSeparableMesh.Grid d ↪ ℕ × ℕ where
  toFun c := (c.1.val, c.2.val)
  inj' := fun _ _ h => Prod.ext (Fin.ext (congrArg Prod.fst h)) (Fin.ext (congrArg Prod.snd h))

def GaoSeparableMesh.occupied : GaoSeparableMesh.State → Finset (ℕ × ℕ)
  | .inl _ => {(0, 0)}
  | .inr (.inl E) => E.map (GaoSeparableMesh.gridEmbedding 1)
  | .inr (.inr (_, E)) => E.map (GaoSeparableMesh.gridEmbedding 2)

def GaoSeparableMesh.onGrid (d : ℕ) (E : Finset (ℕ × ℕ)) : Finset (GaoSeparableMesh.Grid d) :=
  Finset.univ.filter fun c => GaoSeparableMesh.gridEmbedding d c ∈ E

def GaoSeparableMesh.pack (d : ℕ) (inc : Bool) (E : Finset (ℕ × ℕ)) : GaoSeparableMesh.State :=
  match d with
  | 0 => GaoSeparableMesh.unmarked
  | 1 => .inr (.inl (GaoSeparableMesh.onGrid 1 E))
  | 2 => .inr (.inr (inc, GaoSeparableMesh.onGrid 2 E))
  | _ + 3 => GaoSeparableMesh.unmarked

def GaoSeparableMesh.shift (dx dy : ℕ) (c : ℕ × ℕ) : ℕ × ℕ := (c.1 + dx, c.2 + dy)

def GaoSeparableMesh.joinedOrder (sign : Bool) (a b : GaoSeparableMesh.State) : Bool :=
  if GaoSeparableMesh.degree a = 2 then GaoSeparableMesh.increasingPair a
  else if GaoSeparableMesh.degree b = 2 then GaoSeparableMesh.increasingPair b
  else !sign

def GaoSeparableMesh.joinedBoxes (sign : Bool) (a b : GaoSeparableMesh.State) : Finset (ℕ × ℕ) :=
  (GaoSeparableMesh.occupied a).image
      (GaoSeparableMesh.shift 0 (if sign then GaoSeparableMesh.degree b else 0)) ∪
    (GaoSeparableMesh.occupied b).image
      (GaoSeparableMesh.shift (GaoSeparableMesh.degree a)
        (if sign then 0 else GaoSeparableMesh.degree a))

/-- False denotes direct sum and true denotes skew sum. -/
def GaoSeparableMesh.transition (sign : Bool) (a b : GaoSeparableMesh.State) :
    Option GaoSeparableMesh.State :=
  let d := GaoSeparableMesh.degree a + GaoSeparableMesh.degree b
  if d ≤ 2 then
    some (GaoSeparableMesh.pack d (GaoSeparableMesh.joinedOrder sign a b)
      (GaoSeparableMesh.joinedBoxes sign a b))
  else none

def GaoSeparableMesh.convolve (sign : Bool) (u v : GaoSeparableMesh.Vector) :
    GaoSeparableMesh.Vector :=
  fun q => ∑ a : GaoSeparableMesh.State, ∑ b : GaoSeparableMesh.State,
    if GaoSeparableMesh.transition sign a b = some q then u a * v b else 0

def GaoSeparableMesh.degreeMass (z : GaoSeparableMesh.Vector) (d : ℕ) : ℕ :=
  ∑ q : GaoSeparableMesh.State, if GaoSeparableMesh.degree q = d then z q else 0

def GaoSeparableMesh.domain (n : ℕ) : Finset GaoSeparableMesh.Vector :=
  ((Fintype.piFinset fun q : GaoSeparableMesh.State =>
      (Finset.univ : Finset (Fin (n.choose (GaoSeparableMesh.degree q) + 1)))).image
    (fun z q => (z q).val)).filter (fun z =>
      ∀ d : Fin 3, GaoSeparableMesh.degreeMass z d = n.choose d)

def GaoSeparableMesh.initial : GaoSeparableMesh.Vector :=
  fun q => (if GaoSeparableMesh.unmarked = q then 1 else 0) +
    (if GaoSeparableMesh.markedSingleton = q then 1 else 0)

def GaoSeparableMesh.singleton (n : ℕ) (z : GaoSeparableMesh.Vector) : ℕ :=
  if n = 1 ∧ z = GaoSeparableMesh.initial then 1 else 0

def GaoSeparableMesh.total (H : ℕ → Bool → GaoSeparableMesh.Vector → ℕ)
    (n : ℕ) (z : GaoSeparableMesh.Vector) : ℕ :=
  GaoSeparableMesh.singleton n z + H n false z + H n true z

/-- The least cut of the given sign has a singleton or opposite-sign left child. -/
def GaoSeparableMesh.signedStep (H : ℕ → Bool → GaoSeparableMesh.Vector → ℕ)
    (n : ℕ) (sign : Bool) (z : GaoSeparableMesh.Vector) : ℕ :=
  ∑ cut : ↥(Finset.Ioo 0 n),
    ∑ u ∈ GaoSeparableMesh.domain cut.val, ∑ v ∈ GaoSeparableMesh.domain (n - cut.val),
      if GaoSeparableMesh.convolve sign u v = z then
        (GaoSeparableMesh.singleton cut.val u + H cut.val (!sign) u) *
          GaoSeparableMesh.total H (n - cut.val) v
      else 0

def GaoSeparableMesh.accept (R : Finset (ℕ × ℕ)) (q : GaoSeparableMesh.State) : Bool :=
  GaoSeparableMesh.increasingPair q && decide (Disjoint (GaoSeparableMesh.occupied q) R)

def GaoSeparableMesh.readout (R : Finset (ℕ × ℕ)) (z : GaoSeparableMesh.Vector) : ℕ :=
  ∑ q : GaoSeparableMesh.State, if GaoSeparableMesh.accept R q then z q else 0

def GaoSeparableMesh.coefficient (H : ℕ → Bool → GaoSeparableMesh.Vector → ℕ)
    (R : Finset (ℕ × ℕ)) (n k : ℕ) : ℕ :=
  let V := if n = 0 then ∅ else GaoSeparableMesh.domain n
  ∑ z ∈ V, if GaoSeparableMesh.readout R z = k then GaoSeparableMesh.total H n z else 0

/-- The increasing representatives of the fourteen frames with blank references. -/
def GaoSeparableMesh.representatives : List (ℕ × Finset (ℕ × ℕ)) :=
  [
    (3, {(0, 0), (0, 2), (1, 1), (2, 0), (2, 2)}),
    (4, {(0, 1), (1, 0), (1, 2), (2, 1)}),
    (6, {(0, 0), (0, 2), (2, 0), (2, 2)}),
    (7, {(1, 1)}),
    (8, ∅),
    (15, {(1, 0), (1, 2)}),
    (81, {(0, 0), (1, 1), (1, 2), (2, 0)}),
    (85, {(0, 0), (1, 1), (2, 0)}),
    (89, {(0, 0), (1, 2), (2, 0)}),
    (93, {(0, 0), (2, 0)}),
    (97, {(0, 1), (1, 0), (1, 1), (2, 1)}),
    (101, {(0, 1), (1, 0), (2, 1)}),
    (105, {(1, 0), (1, 1)}),
    (109, {(1, 0)})]

def wishpool_target_prop : Prop :=
  ∃ H : ℕ → Bool → GaoSeparableMesh.Vector → ℕ,
    (∀ n sign z, H n sign z = GaoSeparableMesh.signedStep H n sign z) ∧
    ∀ p ∈ GaoSeparableMesh.representatives, ∀ n k : ℕ,
      GaoSeparableMesh.coefficient H p.2 n k = GaoSeparableMesh.literalCoefficient p.2 n k
