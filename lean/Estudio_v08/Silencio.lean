import Estudio_v07.NoAgresion

namespace Estudio08

-- Propuesta, plazo y participantes fijos. «fiable p» vale si, para este uso,
-- toda falta de aceptación por p, incluido dejar la decisión pendiente,
-- produciría una objeción observable antes del cierre. Alcance exacto: el
-- silencio de todos acredita la aceptación de todos exactamente cuando cada
-- participante es fiable. El asentimiento es un dato distinto.
theorem cuando_el_silencio_acredita_acuerdo {P : Type} (fiable : P → Bool) :
    (∀ acepta objeta : P → Bool,
      (∀ p, fiable p = true → acepta p = false → objeta p = true) →
      (∀ p, objeta p = false) → ∀ p, acepta p = true) ↔
    ∀ p, fiable p = true := by
  constructor
  · intro acredita
    exact acredita fiable (fun _ => false)
      (fun _ si no => Bool.noConfusion (si.symm.trans no)) (fun _ => rfl)
  · intro todos acepta objeta regla silencio p
    cases h : acepta p with
    | true => rfl
    | false => exact Bool.noConfusion ((silencio p).symm.trans (regla p (todos p) h))

-- Contenido propuesto para la fiabilidad, inspirado en Simmons (1976).
structure CondicionesDelSilencio where
  sabeQueCallarCuenta : Bool   -- sabe que su silencio se tomará como aceptación
  plazoConocido : Bool         -- conoce hasta cuándo puede oponerse
  mediosParaObjetar : Bool     -- tiene una vía efectiva para objetar
  objetarSinCastigo : Bool     -- objetar no le acarrea un perjuicio grave

def CondicionesDelSilencio.todas (c : CondicionesDelSilencio) : Bool :=
  c.sabeQueCallarCuenta && c.plazoConocido && c.mediosParaObjetar && c.objetarSinCastigo

-- Saber, tener plazo y tener medios no basta si objetar se castiga: con esas
-- condiciones como fiabilidad, el silencio no acredita la aceptación.
theorem informacion_y_medios_no_bastan :
    ¬ ∀ acepta objeta : Unit → Bool,
      (∀ p, CondicionesDelSilencio.todas ⟨true, true, true, false⟩ = true →
        acepta p = false → objeta p = true) →
      (∀ p, objeta p = false) → ∀ p, acepta p = true :=
  fun h => Bool.noConfusion ((cuando_el_silencio_acredita_acuerdo _).mp h ())

-- Dos calendarios compatibles con lo observado hoy. Bruno conoce la propuesta
-- y puede objetar hoy. En un calendario acepta; en el otro espera a la sesión
-- de mañana para decidir. Para los turnos de agua hay una práctica asentada de
-- objetar a tiempo los turnos rechazados; para cercar el manantial no la hay.
inductive UsoDelAgua where | turno | cercado

theorem silencio_ante_el_turno_y_el_cercado :
    let aceptaBruno := fun (_ : UsoDelAgua) (decideManana : Bool) => !decideManana
    let objetaHoy := fun (uso : UsoDelAgua) (decideManana : Bool) =>
      match uso with
      | .turno => decideManana
      | .cercado => false
    -- Propuesta conocida, canal disponible y objeción efectivamente vista.
    let observa := fun uso h => (true, true, objetaHoy uso h)
    (∀ uso, observa uso false = (true, true, false)) ∧
      Estudio07.PNA.Certifica (observa .turno) (fun h => aceptaBruno .turno h = true) false ∧
      ¬ Estudio07.PNA.Certifica (observa .cercado) (fun h => aceptaBruno .cercado h = true) false ∧
      ¬ Estudio07.PNA.Certifica (observa .cercado) (fun h => aceptaBruno .cercado h = false) false := by
  dsimp only
  exact ⟨fun uso => by cases uso <;> rfl, by unfold Estudio07.PNA.Certifica; decide,
    fun h => Bool.noConfusion (h true rfl), fun h => Bool.noConfusion (h false rfl)⟩

-- Frecuencias de una muestra pertinente, con la aceptación comprobada por otra
-- vía. Callar eleva la proporción de aceptación exactamente cuando lo indican
-- los productos cruzados. La desigualdad estricta exige que haya muestra y
-- grupo silencioso. Es un indicio, no una acreditación del caso individual.
theorem cuando_el_silencio_favorece_la_aceptacion
    (aceptaCalla aceptaHabla dudaCalla dudaHabla : Nat) :
    (aceptaCalla + aceptaHabla) * (aceptaCalla + dudaCalla) <
      aceptaCalla * (aceptaCalla + aceptaHabla + dudaCalla + dudaHabla) ↔
    aceptaHabla * dudaCalla < aceptaCalla * dudaHabla := by
  simp only [Nat.add_mul, Nat.mul_add]
  rw [Nat.mul_comm aceptaHabla aceptaCalla]
  omega

end Estudio08
