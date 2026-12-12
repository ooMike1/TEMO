import Estudio_v35.Acuerdo

-- Estudio v0.37 · Cuándo falla la descentralización por sí sola.
-- Sin un suelo común mínimo, decidir por separado falla en tres situaciones: (1) efectos sobre
-- terceros sin voto (contaminar aguas arriba), (2) bienes compartidos o dilemas de cooperación
-- (el equilibrio descentralizado desperdicia, como en la v0.35), y (3) tiranías locales sobre
-- minorías que no pueden salir.

namespace Estudio37

/-- Río compartido entre Aguas Arriba (`true`) y Aguas Abajo (`false`). Aguas Arriba elige si
verter residuos (`true`) o depurar (`false`): verter le ahorra coste (`2` frente a `1`) pero daña
gravemente a Aguas Abajo (`0` frente a `4`). -/
def bienArriba : Bool → Nat
  | true  => 2
  | false => 1

def bienAbajo : Bool → Nat
  | true  => 0
  | false => 4

/-- Comunidad local con una mayoría de 2 votos (`v1`, `v2`) que aprueba cargar un coste a una
minoría vulnerable (`v3`) que no tiene salida (`puedeSalir = false`). -/
structure ComunidadLocal where
  votosAbuso : Nat
  votosContra : Nat
  puedeSalir : Bool

def tiraniaLocal : ComunidadLocal := ⟨2, 1, false⟩

/-- Regla puramente local por mayoría sin suelo común: aprueba lo que gana en votos locales,
aunque dañe a quien no puede salir. -/
abbrev apruebaLocal (c : ComunidadLocal) : Prop := c.votosContra < c.votosAbuso

/-- (1) Efectos sobre terceros: si Aguas Arriba decide mirando sólo su propio beneficio local,
elige verter (`true`), imponiendo una pérdida grave a Aguas Abajo (`0 < 4`) y reduciendo el
bienestar conjunto (`2 < 5`). (2) Bienes compartidos / cooperación (v0.35): en el dilema de
esferas privadas, decidir por separado lleva al equilibrio único `(true, true)`, que desperdicia
para ambos frente a la coordinación `(false, false)`. (3) Minoría atrapada: sin un suelo común de
justicia (N3–N4), la mayoría local aprueba someter a la minoría cuando ésta carece de salida
efectiva (`puedeSalir = false`). -/
theorem limites_descentralizacion :
    (bienArriba false < bienArriba true ∧
      bienAbajo true < bienAbajo false ∧
      bienArriba true + bienAbajo true < bienArriba false + bienAbajo false) ∧
    (Estudio35.Equilibrio Estudio35.prefEntrometido (true, true) ∧
      (∀ s, Estudio35.Equilibrio Estudio35.prefEntrometido s → s = (true, true)) ∧
      ¬ Estudio35.OptimoPareto Estudio35.prefEntrometido (true, true)) ∧
    (apruebaLocal tiraniaLocal ∧ tiraniaLocal.puedeSalir = false) := by
  exact ⟨⟨by decide, by decide, by decide⟩,
    ⟨Estudio35.juego_y_pacto.1.1, Estudio35.juego_y_pacto.1.2.1, Estudio35.juego_y_pacto.1.2.2.2⟩,
    ⟨by decide, rfl⟩⟩

end Estudio37
