import Estudio_v34.Poder
import Estudio_v34.NoForzar
import Estudio_v61.WordsWithSeveralSenses
import Estudio_v61.Dictionary

/-!
# Study v0.61 · Can, may, and command

In v0.34, «can» means «able»: some possible world where one does it (`Estudio34.Puede`). From
«ought implies can» it follows that a being unable to follow norms has no duties, so it is not a
moral agent (`Estudio34.jerarquia_del_poder`, part 3; `Estudio43.proteccion_de_no_cooperantes`,
part 3). The word of that sentence (`Concepto.can`) also means «be allowed» (`Estudio34.Permite`)
in five of the seven languages; the dictionaries define the Spanish *poder* and the Chinese 能
only as «able». The sentence «being able to do
something does not give a right to do it» uses its own word (`Concepto.able`), which in English,
Chinese and Japanese is a different word.

1. **Coherence is enough.** If «can» covers «be allowed», every coherent morality satisfies «ought
   implies can»: whoever must do something has no duty to do the contrary.
2. **Only «able» rules out impossible duties.** For each sense, «ought implies can» read with that
   sense implies «whoever is unable has no duty» if and only if the sense is «able».
3. **Broad reading.** With any word that covers «be allowed», a coherent morality with an impossible
   duty satisfies «ought implies can» read broadly. With a word that means only «able», the broad
   reading still rules out impossible duties. English, Catalan, French, German and Japanese are in
   the first case; Spanish and Chinese in the second. Everyday Spanish also uses *poder* to give
   permission, a sense the Real Academia does not list for the verb; counting it, Spanish moves to
   the first case.
4. **«Being able does not give a right».** In no language does every sense of the word for «able»
   belong to the word for «right», and in every language the broad reading can hold. Where the two
   words share a sense (all languages but Spanish and Chinese) the choice that gives both that sense
   makes the sentence false; in Spanish and Chinese every choice can hold. If the Catalan *dret* also
   meant ability, as one may read «Poder de fer el que un vol», the Catalan sentence would be false
   in every model.
-/

namespace Estudio61

/-- The senses of «can» on (person, act): «able» and «be allowed» are those of v0.34; any other
sense is left open as `otro`. -/
def poderSentido {M P A : Type} (cumple : M → P → A → Prop) (debe : P → A → Prop)
    (contraria : A → A) (otro : Sentido → P → A → Prop) : Sentido → P × A → Prop
  | .able, (j, x) => Estudio34.Puede cumple j x
  | .permitted, (j, x) => Estudio34.Permite debe contraria j x
  | s, (j, x) => otro s j x

/-- «Ought implies can», with «can» read broadly over the senses `c`. -/
def DeberImplicaSegun {M P A : Type} (cumple : M → P → A → Prop) (debe : P → A → Prop)
    (contraria : A → A) (otro : Sentido → P → A → Prop) (c : Sentido → Prop) : Prop :=
  ∀ j x, debe j x → Amplia (poderSentido cumple debe contraria otro) c (j, x)

/-- One person, a duty to do `true` that no world fulfils, and every open sense true. -/
private theorem deber_imposible (s : Sentido) (hs : s ≠ .able) :
    DeberImplicaSegun (fun (_ : Unit) (_ : Unit) (_ : Bool) => False) (fun _ x => x = true) (!·)
      (fun _ _ _ => True) (· = s) := by
  intro j x hx
  subst hx
  refine ⟨s, rfl, ?_⟩
  cases s <;> first | exact absurd rfl hs | exact trivial | exact (by decide : ¬ ((!true) = true))

theorem poder_por_sentido :
    (∀ {M P A : Type} (cumple : M → P → A → Prop) (debe : P → A → Prop) (contraria : A → A)
        (otro : Sentido → P → A → Prop) (c : Sentido → Prop),
      c .permitted → Estudio33.Coherente debe contraria →
        DeberImplicaSegun cumple debe contraria otro c) ∧
    (∀ s : Sentido,
      (∀ {M P A : Type} (cumple : M → P → A → Prop) (debe : P → A → Prop) (contraria : A → A)
          (otro : Sentido → P → A → Prop) (j : P) (x : A),
        DeberImplicaSegun cumple debe contraria otro (· = s) →
          ¬ Estudio34.Puede cumple j x → ¬ debe j x) ↔ s = .able) ∧
    ((∀ c : Sentido → Prop, c .permitted → ∃ (cumple : Unit → Unit → Bool → Prop)
        (debe : Unit → Bool → Prop) (otro : Sentido → Unit → Bool → Prop),
        Estudio33.Coherente debe (!·) ∧ DeberImplicaSegun cumple debe (!·) otro c ∧
        ¬ Estudio34.Puede cumple () true ∧ debe () true) ∧
     (∀ {M P A : Type} (cumple : M → P → A → Prop) (debe : P → A → Prop) (contraria : A → A)
        (otro : Sentido → P → A → Prop) (c : Sentido → Prop) (j : P) (x : A),
        (∀ s, c s → s = .able) → DeberImplicaSegun cumple debe contraria otro c →
          ¬ Estudio34.Puede cumple j x → ¬ debe j x) ∧
     (∀ l : Lengua, Cubre .can l .permitted ↔ (l ≠ .es ∧ l ≠ .zh)) ∧
     ∀ l : Lengua, (∀ s, Cubre .can l s → s = .able) ↔ (l = .es ∨ l = .zh)) ∧
    ((∀ l : Lengua, ¬ ∀ s, Cubre .able l s → Cubre .right l s) ∧
     (∀ l : Lengua,
        ∃ s : Sentido → Sentido → Prop, NoDa (Amplia s (Cubre .able l)) (Amplia s (Cubre .right l))) ∧
     (∀ l : Lengua, (∃ i, Cubre .able l i ∧ Cubre .right l i) ↔ (l ≠ .es ∧ l ≠ .zh)) ∧
     (∀ l : Lengua, (l ≠ .es ∧ l ≠ .zh) → ∀ {X : Type} (s : Sentido → X → Prop),
        ¬ EnTodaEleccion (Cubre .able l)
          (fun i => EnTodaEleccion (Cubre .right l) (fun j => NoDa (s i) (s j)))) ∧
     (∀ l : Lengua, (l = .es ∨ l = .zh) → ∃ s : Sentido → Sentido → Prop, EnTodaEleccion (Cubre .able l)
        (fun i => EnTodaEleccion (Cubre .right l) (fun j => NoDa (s i) (s j)))) ∧
     ∀ {X : Type} (s : Sentido → X → Prop),
        ¬ NoDa (Amplia s (Cubre .able .ca)) (Amplia s (fun i => Cubre .right .ca i ∨ i = .able))) := by
  obtain ⟨-, -, -, ⟨sub, shared, -⟩, -⟩ := palabras_con_varios_sentidos
  have coh : Estudio33.Coherente (fun (_ : Unit) x => x = true) (!·) := by
    intro j x hx
    subst hx
    exact (by decide : ¬ ((!true) = true))
  have np : ¬ Estudio34.Puede (fun (_ : Unit) (_ : Unit) (_ : Bool) => False) () true :=
    fun ⟨_, h⟩ => h
  have within : ∀ l : Lengua, ¬ ∀ s, Cubre .able l s → Cubre .right l s := by
    intro l h
    have key : (∀ s, Cubre .able l s → Cubre .right l s) ↔
        (junta .able l).all (fun s => decide (Cubre .right l s)) = true := by
      simp [List.all_eq_true, Cubre]
    have := key.1 h
    revert this
    cases l <;> decide
  have share : ∀ l : Lengua, (∃ i, Cubre .able l i ∧ Cubre .right l i) ↔ (l ≠ .es ∧ l ≠ .zh) := by
    intro l
    have key : (∃ i, Cubre .able l i ∧ Cubre .right l i) ↔
        (junta .able l).any (fun s => decide (Cubre .right l s)) = true := by
      simp [List.any_eq_true, Cubre]
    rw [key]
    cases l <;> decide
  refine ⟨fun _ debe contraria _ _ hc coh j x hd => ⟨.permitted, hc, coh j x hd⟩,
    fun s => ⟨fun h => ?_, ?_⟩, ⟨fun c hc => ?_, ?_, fun l => by cases l <;> decide, fun l => ?_⟩,
    within, fun l => ?_, share, fun l hl {_} s => shared s _ _ ((share l).2 hl), ?_,
    fun {_} s => sub s _ _ (fun i h => by revert h; cases i <;> decide)⟩
  · by_cases hs : s = .able
    · exact hs
    · exact absurd rfl (h _ _ (!·) _ () true (deber_imposible s hs) np)
  · rintro rfl _ _ _ _ _ _ _ _ _ h np hd
    obtain ⟨i, rfl, hi⟩ := h _ _ hd
    exact np hi
  · refine ⟨_, _, fun _ _ _ => True, coh, fun j x hd => ?_, np, rfl⟩
    obtain ⟨i, rfl, hi⟩ := deber_imposible .permitted (by decide) j x hd
    exact ⟨.permitted, hc, hi⟩
  · intro _ _ _ _ _ _ _ _ _ _ solo h np hd
    obtain ⟨i, hi, hp⟩ := h _ _ hd
    obtain rfl := solo i hi
    exact np hp
  · have key : (∀ s, Cubre .can l s → s = .able) ↔
        (junta .can l).all (fun s => decide (s = .able)) = true := by
      simp [List.all_eq_true, Cubre]
    rw [key]
    cases l <;> decide
  · refine ⟨fun i x => x = i, .able, ⟨.able, by cases l <;> decide, rfl⟩, ?_⟩
    rintro ⟨i, h, rfl⟩
    revert h
    cases l <;> decide
  · refine fun l hl => ⟨fun i x => x = i, fun i hi j hj => ⟨i, rfl, fun h => ?_⟩⟩
    subst h
    obtain ⟨h₁, h₂⟩ := (share l).1 ⟨i, hi, hj⟩
    exact hl.elim h₁ h₂

end Estudio61
