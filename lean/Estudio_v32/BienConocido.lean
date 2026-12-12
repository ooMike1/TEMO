import Estudio_v30.Supremo
import Estudio_v10.Gravedad

-- Estudio v0.32 · El mejor bien conocido.
-- Después de la v0.31 se propuso esta definición: lo mejor en términos objetivos es el mejor bien
-- conocido. Aquí se ve qué arregla de la definición de la v0.31 y qué deja pendiente.

namespace Estudio32

/-- Lo mejor en términos objetivos, según la propuesta: un bien conocido que es mejor que todos los
demás bienes conocidos. -/
def MejorBienConocido {X : Type} (conocido bueno : X → Prop) (mejor : X → X → Prop) (m : X) :
    Prop :=
  conocido m ∧ bueno m ∧ ∀ y, conocido y → bueno y → y ≠ m → mejor m y

/-- (1) Lo mejor en términos objetivos es bueno por definición. (2) Si no se conoce nada bueno, no
hay nada mejor en términos objetivos. (3) Con «bueno es mejor», el mejor bien conocido es mejor que
todo lo demás que se conoce. (4) Sin medida común entre autonomía y saber, con (1, 1) como punto
neutro, (2, 2) es el mejor bien conocido entre (2, 2) y (0, 3), que no es bueno ni malo, y no es
mejor que (0, 3). (5) Si los bienes conocidos forman una lista finita, «mejor» es transitivo y
decidible, nada es mejor que sí mismo y de dos bienes distintos uno es mejor que el otro, hay un
mejor bien conocido. (6) Entre (1, 2) y (2, 1), dos bienes sin medida común, no lo hay; (7) ni
entre dos bienes igual de buenos. -/
theorem mejor_bien_conocido :
    (∀ {X : Type} (conocido bueno : X → Prop) (mejor : X → X → Prop) (m : X),
      MejorBienConocido conocido bueno mejor m → bueno m) ∧
    (∀ {X : Type} (conocido bueno : X → Prop) (mejor : X → X → Prop),
      (∀ x, conocido x → ¬ bueno x) → ∀ m, ¬ MejorBienConocido conocido bueno mejor m) ∧
    (∀ {X : Type} (conocido bueno : X → Prop) [DecidablePred bueno] (mejor : X → X → Prop)
      (m : X), Estudio30.BuenoEsMejor (fun (_ : Unit) => bueno) (fun _ => mejor) →
      MejorBienConocido conocido bueno mejor m → ∀ y, conocido y → y ≠ m → mejor m y) ∧
    (MejorBienConocido (· ∈ [((2, 2) : Nat × Nat), (0, 3)]) (Estudio10.Domina · (1, 1))
        Estudio10.Domina (2, 2) ∧ ¬ Estudio10.Domina (2, 2) (0, 3) ∧
      ¬ Estudio10.Domina (0, 3) (1, 1) ∧ ¬ Estudio10.Domina (1, 1) (0, 3)) ∧
    (∀ {X : Type} (conocido bueno : X → Prop) (mejor : X → X → Prop) [DecidableRel mejor],
      (∀ x y z, mejor x y → mejor y z → mejor x z) → (∀ x, ¬ mejor x x) →
      (∀ x y, bueno x → bueno y → x ≠ y → mejor x y ∨ mejor y x) →
      ∀ (g : X) (gs : List X), (∀ x ∈ g :: gs, conocido x ∧ bueno x) →
      (∀ y, conocido y → bueno y → y ∈ g :: gs) →
      ∃ m, MejorBienConocido conocido bueno mejor m) ∧
    (¬ ∃ m, MejorBienConocido (· ∈ [((1, 2) : Nat × Nat), (2, 1)]) (Estudio10.Domina · (1, 1))
        Estudio10.Domina m) ∧
    (¬ ∃ m, MejorBienConocido (fun (_ : Bool) => True) (fun _ => True) (fun _ _ => False) m) := by
  refine ⟨fun _ _ _ _ h => h.2.1, fun _ _ _ nb m ⟨km, bm, _⟩ => nb m km bm,
    fun _ bueno _ _ m bem ⟨_, bm, h⟩ y ky nym =>
      if hb : bueno y then h y ky hb nym else bem () m y bm hb,
    ⟨⟨.head _, by decide, by decide⟩, by decide, by decide, by decide⟩, ?_, ?_,
    fun ⟨m, _, _, h⟩ => h (!m) trivial trivial (by cases m <;> decide)⟩
  · intro X conocido bueno mejor _ trans irr rango g gs lista todos
    obtain ⟨m, hm, max⟩ := Estudio30.sin_bien_supremo.2.1 mejor trans irr g gs
    exact ⟨m, (lista m hm).1, (lista m hm).2, fun y ky by' nym =>
      (rango m y (lista m hm).2 by' fun e => nym e.symm).resolve_right (max y (todos y ky by'))⟩
  · rintro ⟨m, hm, _, h⟩
    cases hm with
    | head => exact absurd (h (2, 1) (.tail _ (.head _)) (by decide) (by decide)) (by decide)
    | tail _ hm =>
      cases hm with
      | head => exact absurd (h (1, 2) (.head _) (by decide) (by decide)) (by decide)
      | tail _ hm => nomatch hm

end Estudio32
