-- Estudio v0.27 · Dios como verdad y como bien.
-- Tomás de Aquino distinguió que haya verdad en general de que exista la Verdad primera. El
-- dilema de Eutifrón pregunta si algo es bueno porque Dios lo aprueba o Dios lo aprueba
-- porque es bueno.

namespace Estudio27

-- Un ser cuya mente o naturaleza es la medida de lo verdadero, o de lo bueno.
def Primero {B P : Type} (es : P → Prop) (mide : B → P → Prop) : Prop :=
  ∃ b, ∀ p, es p ↔ mide b p

-- (1) Con la premisa de Tomás, que las cosas son como Dios las piensa, hay un primero. (2) Que
-- haya verdades, o bienes, no basta: hay modelos sin ningún ser que sea su medida. (3) Ni
-- aunque haya seres, si ninguno es la medida. (4) También es coherente que lo haya.
theorem lo_general_y_lo_primero :
    (∀ {B P : Type} (es : P → Prop) (mide : B → P → Prop) (dios : B),
      (∀ p, es p ↔ mide dios p) → Primero es mide) ∧
    (∃ (B P : Type) (es : P → Prop) (mide : B → P → Prop), (∃ p, es p) ∧ ¬ Primero es mide) ∧
    (∃ (B P : Type) (es : P → Prop) (mide : B → P → Prop),
      Nonempty B ∧ (∃ p, es p) ∧ ¬ Primero es mide) ∧
    (∃ (B P : Type) (es : P → Prop) (mide : B → P → Prop), (∃ p, es p) ∧ Primero es mide) :=
  ⟨fun _ _ dios h => ⟨dios, h⟩,
    ⟨Empty, Unit, fun _ => True, fun _ _ => True, ⟨(), trivial⟩, fun ⟨b, _⟩ => nomatch b⟩,
    ⟨Unit, Unit, fun _ => True, fun _ _ => False, ⟨()⟩, ⟨(), trivial⟩,
      fun ⟨_, h⟩ => (h ()).mp trivial⟩,
    ⟨Unit, Unit, fun _ => True, fun _ _ => True, ⟨(), trivial⟩, ⟨(), fun _ => Iff.rfl⟩⟩⟩

-- El bien depende de la aprobación si cambia cuando cambia lo que Dios aprueba.
def Depende {S A : Type} (bueno : S → A → Bool) : Prop := ∃ s s' a, bueno s a ≠ bueno s' a

-- Escenario real (true) y otro en que la aprobación fuera la contraria (false). El acto true
-- es ayudar y el false, dañar. En las dos lecturas, lo bueno es lo que Dios aprueba.
-- Voluntarismo: lo bueno es lo que Dios aprueba, y pudo aprobar lo contrario.
def apruebaVol (s a : Bool) : Bool := s == a
-- Dios aprueba lo que es bueno por sí, y no puede aprobar otra cosa.
def apruebaNat (_ a : Bool) : Bool := a
-- Lo que recoge un testimonio: qué aprueba Dios y qué es bueno en el escenario real.
def datos (aprueba bueno : Bool → Bool → Bool) : List (Bool × Bool) :=
  [(aprueba true true, bueno true true), (aprueba true false, bueno true false)]

-- (1) En el voluntarismo, el bien depende de la aprobación. (2) Si Dios aprueba lo que es
-- bueno por sí, no depende. (3) Las dos lecturas dan los mismos datos en el escenario real.
-- (4) Ningún criterio sobre esos datos distingue si el bien depende de la aprobación.
theorem eutifron :
    Depende apruebaVol ∧ ¬ Depende apruebaNat ∧
    datos apruebaVol apruebaVol = datos apruebaNat apruebaNat ∧
    ¬ ∃ criterio : List (Bool × Bool) → Prop,
      (criterio (datos apruebaVol apruebaVol) ↔ Depende apruebaVol) ∧
      (criterio (datos apruebaNat apruebaNat) ↔ Depende apruebaNat) := by
  have dep : Depende apruebaVol := ⟨true, false, true, by decide⟩
  have noDep : ¬ Depende apruebaNat := fun ⟨_, _, _, h⟩ => h rfl
  have mismos : datos apruebaVol apruebaVol = datos apruebaNat apruebaNat := by decide
  refine ⟨dep, noDep, mismos, fun ⟨_, hv, hn⟩ => ?_⟩
  rw [mismos] at hv
  exact noDep (hn.mp (hv.mpr dep))

end Estudio27
