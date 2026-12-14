import Estudio_v58.PowerAndItsGuardian

/-!
# Study v0.59 · One law, several hands

Must the power that closes the gaps be a single one? A decision to act needs `k` of `n`
hands. Some may do their job, others may push for acting without cause, and others may block
everything (`Mano`).

1. **The exact condition.** The decision is right, with and without cause, if and only if
   more hands are needed than those that abuse, and those that do not block are enough.
2. **How many failures it withstands.** Some rule withstands any `t` failures, whichever
   hands fail and in whatever way, if and only if there are more than `2 * t` hands. One
   hand withstands none, and neither do two. Three withstand one, if two must agree.
3. **Dividing solves what a single power cannot.** In v0.58, some gaps were too large for
   the power that closes them to be controlled. With `2 * t + 1` hands, `t + 1` of which
   must agree, any gap can be covered while the `t` that may rebel stay weaker than the
   rest. The whole force stays below twice the one that acts. A conspiracy of more than `t`
   is not contained by this means.
4. **One law.** If the hands follow two laws that clash in both directions, what they apply
   is one of the two if and only if enough hands share it and not enough share the other.
   Otherwise they apply a third law that nobody holds.
5. **The purse.** Those who pay can stop a power by ceasing to pay if and only if its other
   income does not cover its cost.
-/

namespace Estudio59

/-- How a hand behaves: it does its job, it pushes for acting even without cause, or it
    blocks every action. -/
inductive Mano where
  | cumple
  | abusa
  | bloquea
  deriving DecidableEq, Repr

/-- Whether a hand supports acting, with or without cause. -/
def apoya (causa : Bool) : Mano → Bool
  | .cumple  => causa
  | .abusa   => true
  | .bloquea => false

/-- With `k` hands needed, these hands act if and only if there is cause. -/
def Acierta (k : Nat) (ms : List Mano) : Prop :=
  ∀ causa, k ≤ (ms.filter (apoya causa)).length ↔ causa = true

/-- Hands that do not do their job. -/
def fallos (ms : List Mano) : Nat := (ms.filter (· != .cumple)).length

/-- With `n` hands and `k` needed, the decision is right whichever `t` hands fail, and
    however they do. -/
def Resiste (n k t : Nat) : Prop :=
  ∀ ms : List Mano, ms.length = n → fallos ms ≤ t → Acierta k ms

/-- `j` hands of strength `f` that rebel are weaker than the rest of the `n` together with
    the control that citizens exert. -/
def Contenida (control n f j : Nat) : Prop := j * f < control + (n - j) * f

/-- What is applied when each hand follows its own law and `k` are needed. -/
def seAplica {C : Type} (k : Nat) (leyes : List (C → Bool)) (c : C) : Prop :=
  k ≤ (leyes.filter fun l => l c).length

/-- A power with other income `r` and `x` people paying `t` each covers its cost `K`. -/
def seSostiene (r t K x : Nat) : Prop := K ≤ r + t * x

private theorem cuentas (ms : List Mano) :
    (ms.filter (apoya false)).length = (ms.filter (· == .abusa)).length ∧
    (ms.filter (apoya true)).length + (ms.filter (· == .bloquea)).length = ms.length ∧
    fallos ms = (ms.filter (· == .abusa)).length + (ms.filter (· == .bloquea)).length := by
  induction ms with
  | nil => exact ⟨rfl, rfl, rfl⟩
  | cons m ms ih =>
    obtain ⟨h1, h2, h3⟩ := ih
    unfold fallos at h3 ⊢
    cases m <;> simp [List.filter_cons, apoya] at h1 h2 h3 ⊢ <;> omega

private theorem acierta_iff (k : Nat) (ms : List Mano) :
    Acierta k ms ↔ (ms.filter (· == .abusa)).length < k ∧
      k + (ms.filter (· == .bloquea)).length ≤ ms.length := by
  obtain ⟨h1, h2, -⟩ := cuentas ms
  constructor
  · intro h
    have a := h false
    have b := h true
    simp only [h1, Bool.false_eq_true, iff_false, iff_true] at a b
    omega
  · rintro ⟨a, b⟩ causa
    cases causa
    · simp only [h1, Bool.false_eq_true, iff_false]; omega
    · simp only [iff_true]; omega

private theorem resiste_iff {n t : Nat} (k : Nat) (h : t ≤ n) :
    Resiste n k t ↔ t < k ∧ k + t ≤ n := by
  constructor
  · intro H
    have a := (acierta_iff k _).mp (H (List.replicate t .abusa ++ List.replicate (n - t) .cumple)
      (by simp; omega) (by simp [fallos]))
    have b := (acierta_iff k _).mp (H (List.replicate t .bloquea ++ List.replicate (n - t) .cumple)
      (by simp; omega) (by simp [fallos]))
    simp at a b
    omega
  · rintro ⟨a, b⟩ ms hn ht
    obtain ⟨-, h2, h3⟩ := cuentas ms
    refine (acierta_iff k ms).mpr ⟨?_, ?_⟩ <;> omega

/-- (1) With `k` hands needed, the decision is right with and without cause if and only if
        those that abuse are fewer than `k` and those that do not block are at least `k`.
    (2) Some `k` withstands any `t` failures if and only if `2 * t < n`. With `2 * t + 1`
        hands it is exactly `t + 1`.
    (3) If some case has a gap and the control that citizens exert does not exceed the
        largest one, no single power covers every case and is controlled (v0.58). With any
        control, even none, `2 * t + 1` hands of some strength `f`, `t + 1` of which must
        agree, cover every case with at most `t` units more than needed, contain any `t` of
        them that rebel, and keep in all less than twice the force that acts. Without
        control, no more than `t` are ever contained.
    (4) With `a` hands following a law and `b` another, which clash in both directions, what
        is applied is the first if and only if `k ≤ a` and `b < k`, and the second if and
        only if `k ≤ b` and `a < k`.
    (5) Some number of people can stop a power by ceasing to pay if and only if its other
        income does not cover its cost. -/
theorem una_ley_varias_manos :
    (∀ (k : Nat) (ms : List Mano), Acierta k ms ↔
      (ms.filter (· == .abusa)).length < k ∧
        k + (ms.filter (· == .bloquea)).length ≤ ms.length) ∧
    ((∀ n t : Nat, (∃ k, Resiste n k t) ↔ 2 * t < n) ∧
      (∀ t k : Nat, Resiste (2 * t + 1) k t ↔ k = t + 1)) ∧
    ((∀ (control t : Nat) (cs : List Estudio58.Caso), 0 < Estudio58.poderNecesario cs →
        (control ≤ Estudio58.poderNecesario cs → ¬ ∃ s, Estudio58.Completo id control s cs) ∧
        ∃ f, (∀ c ∈ cs, Estudio58.Cubierto ((t + 1) * f) c) ∧
          (t + 1) * f ≤ Estudio58.poderNecesario cs + t ∧
          (∀ j, j ≤ t → Contenida control (2 * t + 1) f j) ∧
          (2 * t + 1) * f < 2 * ((t + 1) * f)) ∧
      (∀ t f j : Nat, t < j → j ≤ 2 * t + 1 → ¬ Contenida 0 (2 * t + 1) f j)) ∧
    (∀ {C : Type} (l₁ l₂ : C → Bool) (a b k : Nat), 0 < k → k ≤ a + b →
      (∃ c, l₁ c = true ∧ l₂ c = false) → (∃ c, l₁ c = false ∧ l₂ c = true) →
      ((∀ c, seAplica k (List.replicate a l₁ ++ List.replicate b l₂) c ↔ l₁ c = true) ↔
        k ≤ a ∧ b < k) ∧
      ((∀ c, seAplica k (List.replicate a l₁ ++ List.replicate b l₂) c ↔ l₂ c = true) ↔
        k ≤ b ∧ a < k)) ∧
    (∀ r t K n : Nat, (∃ j, j ≤ n ∧ ¬ seSostiene r t K (n - j)) ↔ r < K) := by
  refine ⟨acierta_iff, ⟨fun n t => ⟨?_, fun h => ⟨t + 1, ?_⟩⟩, fun t k => ?_⟩,
    ⟨fun control t cs hg => ⟨fun hc => ?_, ?_⟩, fun t f j h1 h2 => ?_⟩,
    fun {C} l₁ l₂ a b k hk hab ⟨c₁, h11, h12⟩ ⟨c₂, h21, h22⟩ => ?_, fun r t K n => ?_⟩
  · rintro ⟨k, h⟩
    by_cases ht : t ≤ n
    · have := (resiste_iff k ht).mp h; omega
    · have h' : Resiste n k n := fun ms hn hf => h ms hn (by omega)
      have := (resiste_iff k (Nat.le_refl n)).mp h'; omega
  · exact (resiste_iff _ (by omega)).mpr ⟨by omega, by omega⟩
  · rw [resiste_iff k (by omega)]; omega
  · rw [Estudio58.poder_y_su_guardian.1.1 id control cs fun _ _ h => h]
    exact Nat.not_lt_of_le hc
  · have h1 := Nat.mul_div_le (Estudio58.poderNecesario cs + t) (t + 1)
    have h2 := Nat.div_add_mod (Estudio58.poderNecesario cs + t) (t + 1)
    have h3 : (Estudio58.poderNecesario cs + t) % (t + 1) < t + 1 := Nat.mod_lt _ (Nat.succ_pos t)
    generalize (Estudio58.poderNecesario cs + t) / (t + 1) = f at h1 h2
    have hf : 0 < f := Nat.pos_of_ne_zero fun h => by rw [h, Nat.mul_zero] at h2; omega
    refine ⟨f, (Estudio58.hueco_y_poder_necesario.1.1 _ cs).mpr (by omega), h1,
      fun j hj => ?_, ?_⟩
    · have : (j + 1) * f ≤ (2 * t + 1 - j) * f := Nat.mul_le_mul_right f (by omega)
      rw [Nat.add_mul, Nat.one_mul] at this
      unfold Contenida; omega
    · rw [Nat.add_mul, Nat.add_mul, Nat.one_mul, Nat.mul_assoc]; omega
  · have : (2 * t + 1 - j) * f ≤ j * f := Nat.mul_le_mul_right f (by omega)
    unfold Contenida; omega
  · have e : ∀ c, seAplica k (List.replicate a l₁ ++ List.replicate b l₂) c ↔
        k ≤ (if l₁ c then a else 0) + (if l₂ c then b else 0) := by
      intro c
      unfold seAplica
      rw [List.filter_append, List.length_append, List.filter_replicate, List.filter_replicate]
      cases l₁ c <;> cases l₂ c <;> simp
    simp only [e]
    constructor <;> constructor
    · intro h
      have a1 := h c₁
      have a2 := h c₂
      simp [h11, h12, h21, h22] at a1 a2
      omega
    · rintro ⟨h1, h2⟩ c
      cases l₁ c <;> cases l₂ c <;> simp <;> omega
    · intro h
      have a1 := h c₁
      have a2 := h c₂
      simp [h11, h12, h21, h22] at a1 a2
      omega
    · rintro ⟨h1, h2⟩ c
      cases l₁ c <;> cases l₂ c <;> simp <;> omega
  · unfold seSostiene
    constructor
    · rintro ⟨j, -, h⟩; omega
    · intro h
      exact ⟨n, Nat.le_refl n, by simp; omega⟩

end Estudio59
