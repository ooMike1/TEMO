import Estudio_v53.TensionEntrePilaresYLimites
import Estudio_v58.GapAndNeededPower

/-!
# Study v0.58 · The power that closes the gap opens another one

A power `s` large enough to cover every case tempts whoever holds it. Abusing it would
bring them `tienta s`, and recall, courts, press, or exit hold them back by `control`
(v0.40, v0.57). This module asks when a society can have both things: every case covered
and its power under control.

1. **The smallest sufficient power is the test.** If temptation grows with power, some
   sufficient power can be controlled if and only if the smallest one can. Without that
   assumption the claim fails.
2. **Where the healthy band comes from.** The floor of the band of v0.53 is the largest
   gap left by voluntary means. Its ceiling is the largest power that can be controlled.
3. **Three situations.** Either no compulsory power is needed, or it is needed and can be
   controlled, or every arrangement leaves something uncovered: a victim, or the ruler.
4. **If power displaces voluntary restraint** one for one or more, helping a little does
   not help. The power must replace that restraint entirely.
-/

namespace Estudio58

/-- Whoever holds a power `s` does not gain by abusing it. -/
def Controlable (tienta : Nat → Nat) (control s : Nat) : Prop := tienta s < control

instance (tienta : Nat → Nat) (control s : Nat) : Decidable (Controlable tienta control s) :=
  inferInstanceAs (Decidable (tienta s < control))

/-- Voluntary restraint left when each unit of power displaces `e` units of it. -/
def frenoDesplazado (e s : Nat) (c : Caso) : Nat := freno c - e * s

/-- Every case is covered and the power itself is under control. -/
def Completo (tienta : Nat → Nat) (control s : Nat) (cs : List Caso) : Prop :=
  (∀ c ∈ cs, Cubierto s c) ∧ Controlable tienta control s

/-- (1) If temptation does not decrease with power, a complete arrangement exists if and
        only if the smallest sufficient power is controllable. If it may decrease, a
        larger power can be controllable when the smallest is not.
    (2) If moreover some power is controllable and some is not, there is a ceiling `K`
        such that the complete arrangements of every society are exactly the healthy band
        of v0.53 between its largest gap and `K`.
    (3) With one and the same temptation and control there are societies in each of the
        three situations.
    (4) If each unit of power displaces `e ≥ 1` units of voluntary restraint, a case with
        a gap is covered if and only if the power alone exceeds the whole gain. -/
theorem poder_y_su_guardian :
    ((∀ (tienta : Nat → Nat) (control : Nat) (cs : List Caso),
        (∀ a b, a ≤ b → tienta a ≤ tienta b) →
        ((∃ s, Completo tienta control s cs) ↔
          Controlable tienta control (poderNecesario cs))) ∧
      (∃ (tienta : Nat → Nat) (control : Nat) (cs : List Caso),
        ¬ Controlable tienta control (poderNecesario cs) ∧
        ∃ s, Completo tienta control s cs)) ∧
    (∀ (tienta : Nat → Nat) (control : Nat), (∀ a b, a ≤ b → tienta a ≤ tienta b) →
      tienta 0 < control → (∃ s, control ≤ tienta s) →
      ∃ K, ∀ (cs : List Caso) (s : Nat),
        Completo tienta control s cs ↔
          Estudio53.enCorredorSano (poderNecesario cs) s K) ∧
    (∃ (control : Nat) (cs₁ cs₂ cs₃ : List Caso),
      (poderNecesario cs₁ = 0) ∧
      (0 < poderNecesario cs₂ ∧ ∃ s, Completo id control s cs₂) ∧
      (0 < poderNecesario cs₃ ∧ ¬ ∃ s, Completo id control s cs₃)) ∧
    (∀ (e s : Nat) (c : Caso), 1 ≤ e → freno c ≤ c.ganancia →
      (c.ganancia < frenoDesplazado e s c + s ↔ c.ganancia < s)) := by
  have cubre := hueco_y_poder_necesario.1.1
  have prueba : ∀ (tienta : Nat → Nat) (control : Nat) (cs : List Caso),
      (∀ a b, a ≤ b → tienta a ≤ tienta b) →
      ((∃ s, Completo tienta control s cs) ↔
        Controlable tienta control (poderNecesario cs)) := by
    intro tienta control cs mono
    constructor
    · rintro ⟨s, hs, hc⟩
      exact Nat.lt_of_le_of_lt (mono _ _ ((cubre s cs).mp hs)) hc
    · exact fun h => ⟨_, (cubre _ cs).mpr (Nat.le_refl _), h⟩
  refine ⟨⟨prueba, ⟨fun s => if s < 5 then 9 else 1, 4, [⟨3, 0, 1, 0⟩], ?_, 5, ?_⟩⟩,
    fun tienta control mono h0 ⟨w, hw⟩ => ?_,
    ⟨5, [⟨1, 2, 0, 0⟩], [⟨5, 2, 1, 0⟩], [⟨9, 1, 0, 0⟩], by decide, ⟨by decide, ?_⟩,
      ⟨by decide, ?_⟩⟩, fun e s c he hg => ?_⟩
  · decide
  · exact ⟨by decide, by decide⟩
  · have corte : ∃ K, tienta K < control ∧ control ≤ tienta (K + 1) := by
      induction w with
      | zero => omega
      | succ w ih =>
        by_cases h : control ≤ tienta w
        · exact ih h
        · exact ⟨w, by omega, hw⟩
    obtain ⟨K, hK, hK'⟩ := corte
    refine ⟨K, fun cs s => ?_⟩
    have tope : Controlable tienta control s ↔ s ≤ K := by
      constructor
      · intro h
        refine Nat.le_of_not_lt fun hs => ?_
        have := mono (K + 1) s hs
        unfold Controlable at h; omega
      · exact fun h => Nat.lt_of_le_of_lt (mono s K h) hK
    unfold Completo
    rw [cubre, tope]
    simp [Estudio53.enCorredorSano, Estudio51.preservaSueloMinimo,
      Estudio46.transparenciaEfectiva]
  · exact (prueba id 5 _ fun _ _ h => h).mpr (by decide)
  · exact fun h => absurd ((prueba id 5 _ fun _ _ h => h).mp h) (by decide)
  · have : s ≤ e * s := Nat.le_mul_of_pos_left s he
    unfold frenoDesplazado; omega

end Estudio58
