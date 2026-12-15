import Estudio_v43.NoCooperantes
import Estudio_v61.WordsWithSeveralSenses
import Estudio_v61.Dictionary

/-!
# Study v0.61 · Consciousness and conscience

The study calls consciousness «the capacity to feel and live experiences» and adopts voluntary
care toward every conscious being (line 139 of the synthesis); for the being that feels, v0.43
gives the protection (`Estudio43.proteccion_de_no_cooperantes`, part 2). In Spanish, Catalan and
French the word of that sentence (*conciencia*, *consciència*, *conscience*) also means moral
conscience: telling right from wrong in one's own acts. In English, German, Chinese and Japanese it
means only awareness. The models represent conscience as being able to follow norms
(`Ser.puedeCumplirNormas`), which is also what makes a being a moral agent in v0.43.

1. **By sense.** Caring for every being «with consciousness» read as awareness reaches the being
   that feels and cannot follow norms. Read as conscience, a rule may leave it out.
2. **Broad reading.** In every language the broad premise reaches the being that feels. In
   Spanish, Catalan and French it also reaches a being that follows norms and feels nothing, so care by feeling alone no longer satisfies it. Caring for every being satisfies
   every reading, so the premise can always be met.
3. **«Not every being with consciousness is a moral agent».** True with awareness and false with
   conscience; read broadly, it is true in every language. The synthesis words this sentence with
   «feel», not with the word for consciousness, so as worded it does not change.
-/

namespace Estudio61

open Estudio43

/-- The senses of «consciousness» on beings: awareness is feeling, conscience is being able to
follow norms; no other sense applies. -/
def concienciaSentido : Sentido → Ser → Prop
  | .awareness, s => s.siente = true
  | .conscience, s => s.puedeCumplirNormas = true
  | _, _ => False

/-- A being that follows norms and feels nothing. -/
def soloNormas : Ser := ⟨false, false, false, true⟩

/-- «Protect every being with consciousness», with the word read over the senses `c`. -/
def ProtegeConConciencia (c : Sentido → Prop) (prot : Ser → Bool) : Prop :=
  ∀ s, Amplia concienciaSentido c s → prot s = true

/-- A moral agent, as in v0.43: a being able to follow norms. -/
def Agente (s : Ser) : Prop := s.puedeCumplirNormas = true

theorem conciencia_por_sentido :
    (ProtegeConConciencia (· = .awareness) proteccionPorSintiencia ∧
      proteccionPorSintiencia sintienteNoCooperante = true ∧
      ProtegeConConciencia (· = .conscience) Ser.puedeCumplirNormas ∧
      Ser.puedeCumplirNormas sintienteNoCooperante = false) ∧
    ((∀ l : Lengua, ∀ prot, ProtegeConConciencia (Cubre .consciousness l) prot →
        prot sintienteNoCooperante = true) ∧
     (∀ l : Lengua, ProtegeConConciencia (Cubre .consciousness l) proteccionPorSintiencia ↔
        ¬ Cubre .consciousness l .conscience) ∧
     (∀ l : Lengua, Cubre .consciousness l .conscience ↔ (l = .es ∨ l = .ca ∨ l = .fr)) ∧
     ∀ c : Sentido → Prop, ProtegeConConciencia c (fun _ => true)) ∧
    ((∀ s : Sentido, NoDa (concienciaSentido s) Agente ↔ s = .awareness) ∧
     ∀ l : Lengua, NoDa (Amplia concienciaSentido (Cubre .consciousness l)) Agente) := by
  refine ⟨⟨fun _ ⟨_, hi, h⟩ => by subst hi; exact h, rfl, fun _ ⟨_, hi, h⟩ => by subst hi; exact h, rfl⟩,
    ⟨fun l _ h => h _ ⟨.awareness, by cases l <;> decide, rfl⟩, fun l => ⟨?_, ?_⟩,
      fun l => by cases l <;> decide, fun _ _ _ => rfl⟩,
    fun s => ⟨?_, ?_⟩,
    fun l => ⟨sintienteNoCooperante, ⟨.awareness, by cases l <;> decide, rfl⟩, (by decide : ¬ (false = true))⟩⟩
  · intro h hc
    exact absurd (h soloNormas ⟨.conscience, hc, rfl⟩) (by decide)
  · rintro hn s ⟨i, hi, h⟩
    cases i <;> first | exact h | exact absurd hi hn | exact False.elim h
  · rintro ⟨b, hb, hn⟩
    cases s <;> first | rfl | exact absurd hb hn | exact False.elim hb
  · rintro rfl
    exact ⟨sintienteNoCooperante, rfl, (by decide : ¬ (false = true))⟩

end Estudio61
