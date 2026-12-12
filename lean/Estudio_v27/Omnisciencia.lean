-- Estudio v0.27 · Saberlo todo.
-- Grim usó el teorema de Cantor para sostener que no hay un conjunto de todas las verdades, y
-- que por eso nadie podría saberlas todas. Plantinga respondió que saber todas las verdades no
-- exige reunirlas en un conjunto, y que el mismo argumento probaría que no hay un conjunto de
-- todas las proposiciones.

namespace Estudio27

-- Cantor: ninguna colección tiene un elemento distinto para cada una de sus partes.
theorem cantor {A : Type} (g : (A → Prop) → A) (inyectiva : ∀ S T, g S = g T → S = T) :
    False := by
  let D : A → Prop := fun a => ∃ S, g S = a ∧ ¬ S a
  have no : ¬ D (g D) := by
    rintro ⟨S, e, h⟩
    have igual : S = D := inyectiva S D e
    subst igual
    exact h ⟨D, e, h⟩
  exact no ⟨D, rfl, no⟩

-- (1) Grim: si las verdades forman una colección A y para cada parte de A hay en A una verdad
-- distinta sobre ella, hay contradicción. (2) Plantinga: que sean verdades no interviene; lo
-- mismo vale para cualquier colección de proposiciones. (3) Saber exactamente lo verdadero de
-- cualquier colección es coherente. (4) También lo es saber exactamente lo verdadero de todas
-- las proposiciones a la vez, incluida la de que uno lo sabe todo.
theorem saber_todo_sin_conjunto :
    (∀ {A : Type} (verdadera : A → Prop), (∀ a, verdadera a) →
      ¬ ∃ g : (A → Prop) → A, ∀ S T, g S = g T → S = T) ∧
    (∀ {A : Type}, ¬ ∃ g : (A → Prop) → A, ∀ S T, g S = g T → S = T) ∧
    (∀ {A : Type} (verdadera : A → Prop), ∃ sabe : A → Prop, ∀ a, sabe a ↔ verdadera a) ∧
    (∃ sabe : Prop → Prop, (∀ p, sabe p ↔ p) ∧ sabe (∀ p, sabe p ↔ p)) :=
  ⟨fun _ _ ⟨g, h⟩ => cantor g h, fun ⟨g, h⟩ => cantor g h,
    fun verdadera => ⟨verdadera, fun _ => Iff.rfl⟩, ⟨id, fun _ => Iff.rfl, fun _ => Iff.rfl⟩⟩

end Estudio27
