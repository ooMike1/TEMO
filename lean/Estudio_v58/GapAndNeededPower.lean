/-!
# Study v0.58 · The gap that voluntary means leave, and the power that closes it

Asking whether a society needs a State requires saying *for what*. Here the goal is
that nobody gains by harming another. Each situation (`Caso`) has an author who would
gain something, and three things that hold them back without any compulsory power: their
own morality, what they would lose if the others stopped dealing with them, and the
limited defense of the victim. A compulsory power adds a sanction `s` that also reaches
whoever has accepted nothing.

1. **The gap.** The sanction that is still missing in a case is its gap (`hueco`). A power
   covers every case if and only if it reaches the largest gap (`poderNecesario`). If no
   case has a gap, no compulsory power is needed for this goal.
2. **Size does not raise the power needed.** Adding people whose cases are already
   covered, or copies of the same society, leaves it unchanged. What raises it is one case
   with a larger gap.
3. **Substitution.** Each unit of voluntary restraint saves exactly one unit of
   compulsory power, until none is needed.
4. **Tolerance.** Whether power is needed also depends on how many uncovered cases a
   society accepts, and every society with some gap admits two answers. This is where size
   comes in: a fixed number of cases is always exceeded by enough people, while a fixed
   share gives the same answer at every size.
-/

namespace Estudio58

/-- A situation in which someone could gain by harming another: what they would gain, and
    what holds them back without any compulsory power. -/
structure Caso where
  ganancia  : Nat
  moral     : Nat
  exclusion : Nat
  defensa   : Nat
  deriving DecidableEq, Repr

/-- Everything that holds the author back without compulsory power. -/
def freno (c : Caso) : Nat := c.moral + c.exclusion + c.defensa

/-- With a compulsory sanction `s`, harming does not pay. -/
def Cubierto (s : Nat) (c : Caso) : Prop := c.ganancia < freno c + s

instance (s : Nat) (c : Caso) : Decidable (Cubierto s c) :=
  inferInstanceAs (Decidable (c.ganancia < freno c + s))

/-- Sanction still missing in a case. -/
def hueco (c : Caso) : Nat := c.ganancia + 1 - freno c

/-- Largest gap of a society: the power it needs to cover every case. -/
def poderNecesario : List Caso → Nat
  | []      => 0
  | c :: cs => max (hueco c) (poderNecesario cs)

/-- Number of cases left uncovered by a power `s`. -/
def descubiertos (s : Nat) (cs : List Caso) : Nat :=
  (cs.filter fun c => !decide (Cubierto s c)).length

/-- A society that accepts up to `k` uncovered cases needs compulsory power. -/
def Necesita (k : Nat) (cs : List Caso) : Prop := k < descubiertos 0 cs

/-- `k` societies like this one, joined. -/
def copias (k : Nat) (cs : List Caso) : List Caso := (List.replicate k cs).flatten

/-- The same case with `d` more units of voluntary restraint. -/
def reforzar (d : Nat) (c : Caso) : Caso := { c with moral := c.moral + d }

private theorem cubierto_iff (s : Nat) (c : Caso) : Cubierto s c ↔ hueco c ≤ s := by
  unfold Cubierto hueco; omega

private theorem cubre_todo_iff (s : Nat) (cs : List Caso) :
    (∀ c ∈ cs, Cubierto s c) ↔ poderNecesario cs ≤ s := by
  induction cs with
  | nil => simp [poderNecesario]
  | cons c cs ih =>
    rw [List.forall_mem_cons, ih, cubierto_iff, poderNecesario]
    omega

private theorem descubiertos_cero (s : Nat) (cs : List Caso) :
    descubiertos s cs = 0 ↔ poderNecesario cs ≤ s := by
  rw [← cubre_todo_iff, descubiertos, List.length_eq_zero_iff, List.filter_eq_nil_iff]
  simp

private theorem descubiertos_cons (s : Nat) (c : Caso) (cs : List Caso) :
    descubiertos s (c :: cs) = (if hueco c ≤ s then 0 else 1) + descubiertos s cs := by
  by_cases h : hueco c ≤ s
  · simp [descubiertos, List.filter_cons, (cubierto_iff s c).mpr h, h]
  · simp [descubiertos, List.filter_cons, mt (cubierto_iff s c).mp h, h, Nat.add_comm]

private theorem poder_union (cs ds : List Caso) :
    poderNecesario (cs ++ ds) = max (poderNecesario cs) (poderNecesario ds) := by
  induction cs with
  | nil => simp [poderNecesario]
  | cons c cs ih => simp only [List.cons_append, poderNecesario, ih]; omega

private theorem copias_succ (k : Nat) (cs : List Caso) :
    copias (k + 1) cs = cs ++ copias k cs := by
  simp [copias, List.replicate_succ]

private theorem descubiertos_copias (s k : Nat) (cs : List Caso) :
    descubiertos s (copias k cs) = k * descubiertos s cs := by
  induction k with
  | zero => simp [copias, descubiertos]
  | succ k ih =>
    rw [copias_succ, Nat.succ_mul, ← ih]
    simp [descubiertos, Nat.add_comm]

/-- (1) A power covers every case if and only if it reaches the largest gap; none is
        needed if and only if voluntary restraint exceeds the gain in every case. The
        inequality of v0.46 (`tent < m + rep`) is the case without power or defense.
    (2) Joining two societies needs the larger of their two powers; adding cases that are
        already covered, or copies of the same society, changes nothing.
    (3) Each unit of voluntary restraint saves one unit of power, until none is needed.
    (4) More power never leaves more cases uncovered. Power is needed under zero tolerance
        exactly when there is some gap, and the same society does not need it if it accepts
        its uncovered cases.
    (5) If there is some gap, enough copies of the society exceed any fixed number of
        tolerated cases. If the tolerance grows with the population, the number of copies
        does not change the answer. -/
theorem hueco_y_poder_necesario :
    ((∀ (s : Nat) (cs : List Caso), (∀ c ∈ cs, Cubierto s c) ↔ poderNecesario cs ≤ s) ∧
      (∀ cs : List Caso, poderNecesario cs = 0 ↔ ∀ c ∈ cs, c.ganancia < freno c) ∧
      (∀ tent m rep : Nat, Cubierto 0 ⟨tent, m, rep, 0⟩ ↔ tent < m + rep)) ∧
    ((∀ cs ds : List Caso,
        poderNecesario (cs ++ ds) = max (poderNecesario cs) (poderNecesario ds)) ∧
      (∀ cs ds : List Caso, (∀ c ∈ ds, Cubierto 0 c) →
        poderNecesario (cs ++ ds) = poderNecesario cs) ∧
      (∀ (k : Nat) (cs : List Caso), 0 < k →
        poderNecesario (copias k cs) = poderNecesario cs)) ∧
    (∀ (d : Nat) (cs : List Caso),
      poderNecesario (cs.map (reforzar d)) = poderNecesario cs - d) ∧
    ((∀ (s t : Nat) (cs : List Caso), s ≤ t → descubiertos t cs ≤ descubiertos s cs) ∧
      (∀ cs : List Caso, (Necesita 0 cs ↔ 0 < poderNecesario cs) ∧
        ¬ Necesita (descubiertos 0 cs) cs)) ∧
    ((∀ (t : Nat) (cs : List Caso), 0 < poderNecesario cs → ∃ k, Necesita t (copias k cs)) ∧
      (∀ (t k : Nat) (cs : List Caso), 0 < k →
        (Necesita (k * t) (copias k cs) ↔ Necesita t cs))) := by
  refine ⟨⟨cubre_todo_iff, fun cs => ?_, fun _ _ _ => by simp [Cubierto, freno]⟩,
    ⟨poder_union, fun cs ds h => ?_, fun k cs hk => ?_⟩, fun d cs => ?_,
    ⟨fun s t cs h => ?_, fun cs => ⟨?_, Nat.lt_irrefl _⟩⟩,
    fun t cs h => ⟨t + 1, ?_⟩, fun t k cs hk => ?_⟩
  · rw [← Nat.le_zero, ← cubre_todo_iff]
    exact Iff.rfl
  · have := (cubre_todo_iff 0 ds).mp h
    rw [poder_union]; omega
  · obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    clear hk
    induction k with
    | zero => simp [copias]
    | succ k ih => rw [copias_succ, poder_union, ih, Nat.max_self]
  · induction cs with
    | nil => simp [poderNecesario]
    | cons c cs ih =>
      have e : hueco (reforzar d c) = hueco c - d := by
        simp only [hueco, freno, reforzar]; omega
      simp only [List.map_cons, poderNecesario, ih, e]; omega
  · induction cs with
    | nil => exact Nat.le_refl _
    | cons c cs ih => rw [descubiertos_cons, descubiertos_cons]; split <;> split <;> omega
  · have := descubiertos_cero 0 cs
    unfold Necesita; omega
  · have := descubiertos_cero 0 cs
    have h1 : 1 ≤ descubiertos 0 cs := by omega
    unfold Necesita
    rw [descubiertos_copias]
    exact Nat.lt_of_lt_of_le (Nat.lt_succ_self t) (Nat.le_mul_of_pos_right _ h1)
  · unfold Necesita
    rw [descubiertos_copias]
    exact Nat.mul_lt_mul_left hk

end Estudio58
