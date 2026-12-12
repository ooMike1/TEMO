import Estudio_v33.Juez
import Estudio_v37.Mayoria
import Estudio_v37.Centralizado
import Estudio_v37.FalloLocal

-- Estudio v0.37 · Subsidiariedad: combinar decisión local con un suelo común mínimo.
-- Compara tres arquitecturas sobre las tres pruebas de esta versión (asuntos separables, efectos
-- sobre terceros y minorías atrapadas sin salida): la subsidiariedad supera estrictamente tanto a
-- la centralización uniforme como a la descentralización sin suelo común, pero depende de que el
-- suelo común respete la justicia y no se corrompa.

namespace Estudio37

/-- Perfil de acierto en las tres pruebas: (1) respeta asuntos locales separables sin imponer una
regla uniforme, (2) frena daños a terceros en bienes compartidos, y (3) protege a minorías sin
salida frente a tiranías locales. -/
abbrev Arquitectura := Estudio33.Regla

/-- Centralización uniforme justa: frena daños a terceros y tiranías locales, pero impone una
regla uniforme en asuntos separables. -/
abbrev centralUniforme : Arquitectura := (false, true, true)

/-- Descentralización sin suelo común: respeta lo separable, pero falla ante daños a terceros y
minorías atrapadas. -/
abbrev descentralSinSuelo : Arquitectura := (true, false, false)

/-- Subsidiariedad justa: decide en local lo separable y aplica un suelo común mínimo ante daños a
terceros y abuso a quien no puede salir. -/
abbrev subsidiaria : Arquitectura := (true, true, true)

/-- Subsidiariedad con centro corrupto (falla el suelo común): conserva la decisión local, pero
deja de proteger frente a terceros y abusos locales. -/
abbrev subsidiariaCorrupta : Arquitectura := (true, false, false)

/-- Regla subsidiaria concreta sobre las tres situaciones de la v0.37:
- en asuntos separables adopta la necesidad local `necesidadOpuesta`;
- en el río compartido exige depurar (`false`, evitando dañar a Aguas Abajo);
- en la comunidad local con minoría sin salida bloquea el abuso (`false`). -/
def subsidiariaLocal (k : Bool) : Bool := necesidadOpuesta k
def subsidiariaRio : Bool := false
def subsidiariaMinoria (c : ComunidadLocal) : Prop := apruebaLocal c ∧ c.puedeSalir = true

/-- (1) La regla subsidiaria concreta acierta a la vez en los tres escenarios: coincide con cada
necesidad local en asuntos separables, evita contaminar el río protegiendo a Aguas Abajo y
bloquea el abuso contra una minoría sin salida (mientras permite la decisión local cuando sí hay
salida). (2) Sobre los tres perfiles de acierto, la subsidiariedad justa supera estrictamente
tanto a la centralización uniforme como a la descentralización sin suelo común (usando la noción
`supera` de la v0.33), y es el mejor bien conocido del conjunto de las tres. (3) Entre los dos
extremos solos, ninguno supera al otro. (4) Límite de la subsidiariedad: si el suelo común se
corrompe, pierde su ventaja y vuelve al perfil de la descentralización sin suelo. -/
theorem subsidiariedad_supera_extremos :
    ((∀ k : Bool, subsidiariaLocal k = necesidadOpuesta k) ∧
      bienAbajo true < bienAbajo subsidiariaRio ∧
      ¬ subsidiariaMinoria tiraniaLocal ∧
      subsidiariaMinoria ⟨2, 1, true⟩) ∧
    (Estudio33.supera subsidiaria centralUniforme ∧
      Estudio33.supera subsidiaria descentralSinSuelo ∧
      Estudio32.MejorBienConocido
        (· ∈ [centralUniforme, descentralSinSuelo, subsidiaria])
        (fun _ => True) Estudio33.supera subsidiaria) ∧
    (¬ Estudio33.supera centralUniforme descentralSinSuelo ∧
      ¬ Estudio33.supera descentralSinSuelo centralUniforme) ∧
    (¬ Estudio33.supera subsidiariaCorrupta centralUniforme ∧
      ¬ Estudio33.supera subsidiariaCorrupta descentralSinSuelo) := by
  refine ⟨⟨fun _ => rfl, by decide, fun ⟨_, h⟩ => (nomatch h), ⟨by decide, rfl⟩⟩,
    ⟨by decide, by decide,
      ⟨.tail _ (.tail _ (.head _)), trivial, fun y hy _ hne => ?_⟩⟩,
    ⟨by decide, by decide⟩,
    ⟨by decide, by decide⟩⟩
  cases hy with
  | head => decide
  | tail _ hy =>
    cases hy with
    | head => decide
    | tail _ hy =>
      cases hy with
      | head => exact absurd rfl hne
      | tail _ hy => nomatch hy

end Estudio37
