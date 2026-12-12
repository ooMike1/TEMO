import Estudio_v36.Cuidado
import Estudio_v36.Parcialidad
import Estudio_v36.Limites

-- Estudio v0.36 · Propuesta integrada: amor universal bajo los límites de la justicia (N3–N4).
-- Aquí se comprueba que la propuesta adoptada es consistente y no vacía: dentro de las opciones
-- justas (que respetan el consentimiento y no fuerzan a nadie), orienta la voluntad hacia el mayor
-- bien de todos de forma anónima; cuando una intervención exige forzar sin consentimiento, la
-- justicia la bloquea aunque persiga un fin bueno.

namespace Estudio36

/-- Opción de actuación descrita por si exige forzar sin consentimiento (`fuerza`) y por el
bienestar resultante para Bruno (`true`) y Carla (`false`). -/
structure Opcion where
  fuerza : Bool
  bien : Bool → Nat

/-- Admisibilidad por justicia (N3–N4): no forzar sin consentimiento. -/
def justa (o : Opcion) : Prop := o.fuerza = false

/-- Elección bajo la propuesta «amor universal delimitado por justicia»: la opción debe ser justa
y ninguna otra opción justa del menú produce mayor bien universal (`valUniversal`). -/
def elegible (menu : List Opcion) (o : Opcion) : Prop :=
  o ∈ menu ∧ justa o ∧ ∀ o' ∈ menu, justa o' → valUniversal o'.bien ≤ valUniversal o.bien

/-- (1) Anti-paternalismo efectivo: entre imponer sin consentimiento `(fuerza = true, bien = (5, 5))`
y respetar a Carla ayudándola voluntariamente `(fuerza = false, bien = (1, 2))`, sólo la opción
justa es elegible, pese a que la imposición produce mayor suma. (2) Imparcialidad del cuidado:
entre dos ayudas justas sin imposición (`(1, 4)` y `(2, 0)`), es elegible la de mayor bien universal
(`(1, 4)`), y el criterio es anónimo al permutar Bruno y Carla. (3) En la cooperación libre de la
v0.35, el cuidado mutuo hace estable el óptimo `(false, false)` sin recurrir a la fuerza. -/
theorem amor_bajo_justicia :
    (let imponer : Opcion := ⟨true, perfil 5 5⟩;
      let acordar : Opcion := ⟨false, perfil 1 2⟩;
      ¬ elegible [imponer, acordar] imponer ∧ elegible [imponer, acordar] acordar) ∧
    (let ayudarMas : Opcion := ⟨false, perfil 1 4⟩;
      let favorecerUno : Opcion := ⟨false, perfil 2 0⟩;
      elegible [ayudarMas, favorecerUno] ayudarMas ∧
      ¬ elegible [ayudarMas, favorecerUno] favorecerUno) ∧
    (∀ (σ : Estudio34.Perm Bool) (m : List Opcion) (o : Opcion),
      (∀ o' ∈ m, justa o' → valUniversal o'.bien ≤ valUniversal o.bien) ↔
      (∀ o' ∈ m, justa o' →
        valUniversal (Estudio34.renombraF σ o'.bien) ≤ valUniversal (Estudio34.renombraF σ o.bien))) ∧
    (Estudio35.Equilibrio prefCuidadoMutuo (false, false) ∧
      Estudio35.OptimoPareto prefCuidadoMutuo (false, false)) := by
  refine ⟨⟨fun ⟨_, hf, _⟩ => (nomatch hf),
      ⟨.tail _ (.head _), rfl, fun o' ho' hj => ?_⟩⟩,
    ⟨⟨.head _, rfl, fun o' ho' _ => ?_⟩,
      fun ⟨_, _, h⟩ => absurd (h ⟨false, perfil 1 4⟩ (.head _) rfl) (by decide)⟩,
    fun σ m o => ⟨fun h o' ho' hj => by
        rw [valUniversal_perm σ o'.bien, valUniversal_perm σ o.bien]; exact h o' ho' hj,
      fun h o' ho' hj => by
        have := h o' ho' hj
        rw [valUniversal_perm σ o'.bien, valUniversal_perm σ o.bien] at this
        exact this⟩,
    ⟨alcance_del_cuidado.1.1, alcance_del_cuidado.1.2.2.1⟩⟩
  · cases ho' with
    | head => exact nomatch hj
    | tail _ ho' =>
      cases ho' with
      | head => exact Nat.le_refl _
      | tail _ ho' => nomatch ho'
  · cases ho' with
    | head => exact Nat.le_refl _
    | tail _ ho' =>
      cases ho' with
      | head => decide
      | tail _ ho' => nomatch ho'

end Estudio36
