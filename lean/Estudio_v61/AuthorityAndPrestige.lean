import Estudio_v34.NoForzar
import Estudio_v61.WordsWithSeveralSenses
import Estudio_v61.Dictionary

/-!
# Study v0.61 · Authority and prestige

In v0.33 a title «gives authority» when whoever it addresses must obey it
(`Estudio33.DaAutoridad`), and two such titles for contrary things make the morality incoherent
(`Estudio33.titulos_enfrentados`, part 1). Every language's word for authority also means
prestige: influence and standing from merit, expertise or tradition. The German *Autorität* means
only that.

1. **By sense.** Clashing titles that «give authority» make every morality incoherent if and only
   if authority means command.
2. **Broad reading.** In every language a coherent morality has clashing titles that give
   authority read broadly: prestige does not bind.
3. **German.** *Autorität* has no sense of command, so no reading of the German word gives the
   result of v0.33; the other six languages give it only when the context chooses command.
-/

namespace Estudio61

/-- The senses of «gives authority» on titles: command is that of v0.33; any other sense, such as
prestige, is open. -/
def autoridadSentido {P A : Type} (debe : P → A → Prop)
    (otro : Sentido → (P → P → A → Prop) → Prop) : Sentido → (P → P → A → Prop) → Prop
  | .command, titulo => Estudio33.DaAutoridad titulo debe
  | s, titulo => otro s titulo

/-- Two holders, each with a title over everyone for a contrary thing. -/
def titulosOpuestos (i _ x : Bool) : Prop := x = i

theorem autoridad_por_sentido :
    (∀ s : Sentido,
      (∀ {P A : Type} (titulo : P → P → A → Prop) (debe : P → A → Prop) (contraria : A → A)
          (otro : Sentido → (P → P → A → Prop) → Prop),
        autoridadSentido debe otro s titulo → Estudio33.Enfrentados titulo contraria →
          ¬ Estudio33.Coherente debe contraria) ↔ s = .command) ∧
    (∀ l : Lengua, ∃ (debe : Bool → Bool → Prop) (otro : Sentido → (Bool → Bool → Bool → Prop) → Prop),
      Amplia (autoridadSentido debe otro) (Cubre .authority l) titulosOpuestos ∧
      Estudio33.Enfrentados titulosOpuestos (!·) ∧ Estudio33.Coherente debe (!·)) ∧
    (∀ l : Lengua, Cubre .authority l .prestige) ∧
    (∀ l : Lengua, Cubre .authority l .command ↔ l ≠ .de) := by
  have enf : Estudio33.Enfrentados titulosOpuestos (!·) := ⟨true, false, true, true, rfl, rfl⟩
  have coh : Estudio33.Coherente (@Estudio34.moralVacia Bool Bool) (!·) := fun _ _ h => h.elim
  refine ⟨fun s => ⟨fun h => ?_, ?_⟩,
    fun l => ⟨Estudio34.moralVacia, fun _ _ => True, ⟨.prestige, by cases l <;> decide, trivial⟩, enf, coh⟩,
    fun l => by cases l <;> decide, fun l => by cases l <;> decide⟩
  · by_cases hs : s = .command
    · exact hs
    · refine absurd coh (h titulosOpuestos _ (!·) (fun _ _ => True) ?_ enf)
      cases s <;> first | exact absurd rfl hs | trivial
  · rintro rfl _ _ titulo debe contraria _ da en
    exact Estudio33.titulos_enfrentados.1 titulo debe contraria da en

end Estudio61
