import Estudio_v18.Precaucion

/-!
# Study v0.63 · Passing the Turing test and feeling

In the test that Alan Turing proposed in 1950, somebody holds a written conversation with a person
and with a machine, and has to say which is which. The machine passes if it cannot be told apart.

Two questions are kept apart here. Is passing a proof that one feels? Is failing a proof that one
does not? They are the two halves of v0.18: the rule «only whoever passes feels» is *exact*
(`Estudio18.Exacta`) when every passer feels, and *safe* (`Estudio18.Segura`) when everyone who
feels passes. A world is a complete way for things to be; `obs w` is what can be seen in it, the
result of the test included.
-/

namespace Estudio63

open Estudio18 (Exacta Segura Caso Indicios casos indicios precaucion)

variable {W O : Type}

/-- Who passes the test among the seven cases of v0.18. Stipulated: the two who can converse. -/
def supera : Caso → Bool
  | .adulto | .programa => true
  | _ => false

/-- (1) Passing is a proof exactly when nobody could pass without feeling.
    (2) Failing is a proof of absence exactly when nobody who feels could fail.
    (3) Neither follows from the other: the four combinations are possible, each with somebody who
        passes and somebody who fails.
    (4) If what can be seen never settles whether the other one feels (the symmetry of v0.18), then
        passing is no proof as soon as somebody passes, and failing is none as soon as somebody
        fails. It holds for every test that looks only at what can be seen, not just for Turing's.
    (5) The seven cases. Whoever looks only at the test gives the adult and the program the same
        answer. Protecting only those who pass leaves out the baby, the patient, the dog, the
        octopus and the robot, all protected by the precaution of v0.18. Each sign other than
        speech tells the adult from the program, and so does whether the speech was imitated. -/
theorem superar_no_es_sentir :
    (∀ (obs : W → O) (siente : W → Prop) (pasa : O → Prop),
      (Exacta obs siente pasa ↔ ¬ ∃ w, pasa (obs w) ∧ ¬ siente w) ∧
      (Segura obs siente pasa ↔ ¬ ∃ w, siente w ∧ ¬ pasa (obs w))) ∧
    (∀ prueba descarta : Bool, ∃ siente pasa : Bool → Prop,
      (∃ w, pasa w) ∧ (∃ w, ¬ pasa w) ∧
      (Exacta id siente pasa ↔ prueba = true) ∧ (Segura id siente pasa ↔ descarta = true)) ∧
    (∀ (obs : W → O) (siente : W → Prop) (pasa : O → Prop),
      (∀ w, ∃ v, obs v = obs w ∧ (siente v ↔ ¬ siente w)) →
      ((∃ w, pasa (obs w)) → ¬ Exacta obs siente pasa) ∧
      ((∃ w, ¬ pasa (obs w)) → ¬ Segura obs siente pasa)) ∧
    ((∀ k : Bool → Bool, k (supera .adulto) = k (supera .programa)) ∧
      casos.filter (fun c => precaucion (indicios c) && !supera c) =
        [.bebe, .paciente, .perro, .pulpo, .robot] ∧
      [Indicios.humano, Indicios.corteza, Indicios.nervios, Indicios.conducta, Indicios.imita].all
        fun k => k (indicios .adulto) != k (indicios .programa)) := by
  refine ⟨fun obs siente pasa => ⟨?_, ?_⟩, fun a b => ?_, fun obs siente pasa sim => ⟨?_, ?_⟩,
    fun _ => rfl, by decide, by decide⟩
  · exact ⟨fun h ⟨w, p, n⟩ => n (h w p), fun h w p => Classical.byContradiction fun n => h ⟨w, p, n⟩⟩
  · exact ⟨fun h ⟨w, s, n⟩ => n (h w s), fun h w s => Classical.byContradiction fun n => h ⟨w, s, n⟩⟩
  · refine ⟨fun w => (if w then a else !b) = true, fun w => w = true, ⟨true, rfl⟩,
      ⟨false, Bool.false_ne_true⟩, ?_, ?_⟩ <;> cases a <;> cases b <;> decide
  · rintro ⟨w, p⟩ h
    obtain ⟨v, e, giro⟩ := sim w
    exact giro.mp (h v (e ▸ p)) (h w p)
  · rintro ⟨w, p⟩ h
    obtain ⟨v, e, giro⟩ := sim w
    exact p (h w (Classical.byContradiction fun n => p (e ▸ h v (giro.mpr n))))

end Estudio63
