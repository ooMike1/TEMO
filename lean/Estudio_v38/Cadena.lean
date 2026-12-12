-- Estudio v0.38 · Responsabilidad en cadena (v0.20): causalidad, previsibilidad y tercero libre.
-- A entrega una herramienta o un saber a B, y B decide libremente dañar a C. Se contrastan tres
-- reglas para la responsabilidad de A: causalidad pura, ruptura total por intervención de un
-- tercero libre (versión extrema de Hart y Honoré), y responsabilidad por abuso previsible.

namespace Estudio38

/-- Transmisión de un medio o saber de A a B, seguida de una acción de B sobre C. -/
structure Transmision where
  causaNecesaria : Bool
  abusoPrevisible : Bool
  abusaB : Bool
  libreB : Bool

/-- Responsabilidad directa de B: B responde siempre que daña libremente a C. -/
abbrev respondeB (t : Transmision) : Prop := t.abusaB = true ∧ t.libreB = true

/-- Regla 1 (causalidad pura): A responde siempre que su entrega sea causa necesaria del daño,
aunque el abuso de B fuera imprevisible. -/
abbrev soloCausa (t : Transmision) : Prop := t.causaNecesaria = true ∧ t.abusaB = true

/-- Regla 2 (ruptura total por tercero libre): si B actúa libremente, A nunca responde, aunque el
abuso de B fuera previsible. -/
abbrev cortePorTercero (t : Transmision) : Prop :=
  t.causaNecesaria = true ∧ t.abusaB = true ∧ t.libreB = false

/-- Regla 3 (responsabilidad por previsibilidad): A responde cuando su entrega es causa necesaria
y el abuso de B era previsible al entregar el medio. -/
abbrev responsabilidadPrevisible (t : Transmision) : Prop :=
  t.causaNecesaria = true ∧ t.abusaB = true ∧ t.abusoPrevisible = true

/-- (1) Fallo de la causalidad pura: responsabiliza al transmisor prudente ante un abuso
imprevisible de un tercero libre. (2) Fallo de la ruptura total por tercero libre: absuelve a quien
entrega el medio pese a que el abuso de B era previsible. (3) La responsabilidad por previsibilidad
absuelve al transmisor prudente y responsabiliza al imprudente o cómplice, (4) y nunca libera a B:
en todo abuso libre de B, B sigue siendo responsable aunque A también lo sea (responsabilidad
compartida, no sustitutiva). -/
theorem responsabilidad_en_cadena :
    (let prudente : Transmision := ⟨true, false, true, true⟩;
      soloCausa prudente ∧ ¬ responsabilidadPrevisible prudente) ∧
    (let complice : Transmision := ⟨true, true, true, true⟩;
      ¬ cortePorTercero complice ∧ responsabilidadPrevisible complice) ∧
    (∀ t, responsabilidadPrevisible t → t.libreB = true → respondeB t) ∧
    (∀ t, soloCausa t → t.abusoPrevisible = false → ¬ responsabilidadPrevisible t) := by
  exact ⟨⟨⟨rfl, rfl⟩, fun ⟨_, _, h⟩ => (nomatch h)⟩,
    ⟨fun ⟨_, _, h⟩ => (nomatch h), ⟨rfl, rfl, rfl⟩⟩,
    fun _ ⟨_, hab, _⟩ hlib => ⟨hab, hlib⟩,
    fun _ _ hnp ⟨_, _, hp⟩ => by rw [hnp] at hp; exact nomatch hp⟩

end Estudio38
