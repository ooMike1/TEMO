import Estudio_v43.Interdependencia

/-!
# Study v0.57 · Shared resources when harm grows from the first act

`Estudio_v43` assumes that a shared resource withstands every load up to a
threshold `u` and then collapses. A synthesis of 36 ecological meta-analyses
rarely finds such thresholds and mostly finds harm that grows with pressure,
although others reply that thresholds exist and are hard to detect. This module
keeps both readings and asks which conclusions depend on the threshold.

1. **Threshold reading.** The largest harmless load is `u` for everyone: it is
   found, not chosen. Reducing the load below `u` brings nothing more.
2. **Gradual reading.** No positive load is harmless, not even a single act, so
   v0.43's phrase "nobody does harm alone" fails. Every reduction helps. How much
   harm to accept is not given by nature: two tolerances disagree about the same
   load.
3. **What survives in both.** Limiting the total load bounds the harm under any
   harm that does not decrease with the load, and acts that are each tolerable add
   up beyond any tolerance when harm grows with every act. A shared limit is
   needed either way.
-/

namespace Estudio57

/-- Harm under the threshold reading: none up to `u`, then whatever exceeds it. -/
def danoUmbral (u carga : Nat) : Nat := carga - u

/-- Gradual reading: no load, no harm, and every additional unit does more harm. -/
abbrev EsGradual (d : Nat → Nat) : Prop := d 0 = 0 ∧ ∀ a b, a < b → d a < d b

/-- Harm that does not decrease with the load, the only thing both readings share. -/
abbrev NoDecrece (d : Nat → Nat) : Prop := ∀ a b, a ≤ b → d a ≤ d b

/-- A society with tolerance `t` accepts the load if its harm does not exceed `t`. -/
def acepta (d : Nat → Nat) (t carga : Nat) : Bool := decide (d carga ≤ t)

/-- (1) `danoUmbral` is harmless exactly where v0.43 sees no collapse; with `u ≥ 1` a
        single act is harmless; and reducing a load already within `u` changes
        nothing.
    (2) With gradual harm, harmless means no load at all; a single act already harms;
        any reduction of a quota helps; and for every positive load two tolerances
        disagree about it.
    (3) Both readings never decrease with the load; for any such harm, a shared limit
        `n * q ≤ c` bounds the harm by that of `c`; and with gradual harm, even if each
        act is tolerable on its own, enough acts exceed any tolerance. -/
theorem dano_gradual_y_umbral :
    ((∀ u x : Nat, danoUmbral u x = 0 ↔ Estudio43.colapsa u x = false) ∧
      (∀ u : Nat, 1 ≤ u → danoUmbral u 1 = 0) ∧
      (∀ u x y : Nat, x < y → y ≤ u → danoUmbral u x = danoUmbral u y)) ∧
    (∀ d : Nat → Nat, EsGradual d →
      (∀ x, d x = 0 ↔ x = 0) ∧ 0 < d 1 ∧
      (∀ n q q' : Nat, 0 < n → q' < q → d (n * q') < d (n * q)) ∧
      (∀ x, 0 < x → ∃ t1 t2, t1 < t2 ∧ acepta d t1 x = false ∧ acepta d t2 x = true)) ∧
    ((∀ u, NoDecrece (danoUmbral u)) ∧ (∀ d, EsGradual d → NoDecrece d) ∧
      (∀ d : Nat → Nat, NoDecrece d → ∀ n q c : Nat, n * q ≤ c → d (n * q) ≤ d c) ∧
      (∀ d : Nat → Nat, EsGradual d → ∀ t, acepta d t 1 = true →
        ∃ n, 1 < n ∧ acepta d t n = false)) := by
  have positivo : ∀ d : Nat → Nat, EsGradual d → ∀ x, 0 < x → 0 < d x := fun d hd x hx => by
    have := hd.2 0 x hx
    omega
  have crece : ∀ d : Nat → Nat, EsGradual d → ∀ n, n ≤ d n := by
    intro d hd n
    induction n with
    | zero => omega
    | succ n ih =>
      have := hd.2 n (n + 1) (Nat.lt_succ_self n)
      omega
  have noDecrece : ∀ d : Nat → Nat, EsGradual d → NoDecrece d := fun d hd a b hab => by
    rcases Nat.lt_or_eq_of_le hab with h | h
    · exact Nat.le_of_lt (hd.2 a b h)
    · rw [h]
      exact Nat.le_refl _
  refine ⟨⟨fun u x => ?_, fun u hu => ?_, fun u x y hxy hy => ?_⟩,
    fun d hd => ⟨fun x => ⟨fun h => ?_, fun h => by rw [h]; exact hd.1⟩,
      positivo d hd 1 (by omega),
      fun n q q' hn hq => hd.2 _ _ (Nat.mul_lt_mul_of_pos_left hq hn),
      fun x hx => ⟨0, d x, positivo d hd x hx, ?_, decide_eq_true (Nat.le_refl _)⟩⟩,
    ⟨fun u a b hab => ?_, noDecrece, fun d hd n q c h => hd _ _ h, fun d hd t ht => ?_⟩⟩
  · simp [danoUmbral, Estudio43.colapsa]
    omega
  · show 1 - u = 0
    omega
  · show x - u = y - u
    omega
  · rcases Nat.eq_zero_or_pos x with h0 | h0
    · exact h0
    · have := positivo d hd x h0
      omega
  · have := positivo d hd x hx
    exact decide_eq_false (by omega)
  · show a - u ≤ b - u
    omega
  · have h1 : d 1 ≤ t := of_decide_eq_true ht
    have h2 := positivo d hd 1 (by omega)
    have h3 := crece d hd (t + 1)
    exact ⟨t + 1, by omega, decide_eq_false (by omega)⟩

end Estudio57
