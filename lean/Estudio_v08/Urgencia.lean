import Estudio_v06.Justicia

namespace Estudio08

inductive Socorro where | sacarDelAgua | esperar

-- Sacar del agua toca el cuerpo de la víctima: es una injerencia. Esperar no.
def invade : Socorro → Prop
  | .sacarDelAgua => True
  | .esperar => False

-- Víctima inconsciente: no hay consentimiento efectivo. Si no se reconoce
-- ningún título, todo régimen compatible con el PNA de v0.6 prohíbe el rescate.
theorem pna_sin_titulo_prohibe_el_rescate (permite : Socorro → Prop)
    (pna : Estudio06.NoAgresion invade (fun _ => False) (fun _ => False) (fun _ => False) permite) :
    ¬ permite .sacarDelAgua :=
  fun p => pna _ p (Or.inl trivial) id

structure Urgencia where
  instante : Nat           -- desde cuándo se puede preguntar
  demora : Nat             -- cuánto tarda la respuesta
  cierre : Nat             -- último instante en que la ayuda llega a tiempo
  danoGrave : Bool
  negativaConocida : Bool  -- consta un rechazo previo de esta ayuda
  limitada : Bool          -- sólo lo necesario hasta poder preguntar

-- Misma condición temporal que la consulta eficaz de v0.7.
def consultaATiempo (u : Urgencia) : Prop := u.instante + u.demora ≤ u.cierre

-- Título propuesto: consentimiento presunto.
def consentimientoPresunto (u : Urgencia) : Prop :=
  ¬ consultaATiempo u ∧ u.danoGrave = true ∧ u.negativaConocida = false ∧ u.limitada = true

-- Nunca compite con preguntar: si la respuesta puede llegar a tiempo, no hay título.
theorem presuncion_solo_sin_tiempo_para_preguntar (u : Urgencia) :
    consultaATiempo u → ¬ consentimientoPresunto u :=
  fun h c => c.1 h

-- Alcance exacto: algún régimen compatible con el PNA permite el rescate
-- exactamente cuando se cumplen las cuatro condiciones.
theorem alcance_del_consentimiento_presunto (u : Urgencia) :
    (∃ permite : Socorro → Prop,
      Estudio06.NoAgresion invade (fun _ => False) (fun _ => False)
        (fun _ => consentimientoPresunto u) permite ∧ permite .sacarDelAgua) ↔
    consentimientoPresunto u := by
  constructor
  · rintro ⟨permite, pna, p⟩
    exact pna _ p (Or.inl trivial) id
  · intro c
    exact ⟨fun _ => True, fun _ _ _ _ => c, trivial⟩

-- El rescate como caso de solidaridad de v0.6: tocar a la víctima es un medio
-- legítimo sólo si hay título. Con él, la razón solidaria alcanza al rescate.
def rescateSolidario (u : Urgencia) : Estudio06.CasoSolidario where
  origen := .accidente
  vinculoPrevio := false
  puedeCorresponder := false
  necesidadGraveLimitaAutonomia := u.danoGrave = true
  ayudaFactibleYApta := True
  medioLegitimo := consentimientoPresunto u
  costeProporcionado := True

theorem solidaridad_con_y_sin_titulo (u : Urgencia) :
    (∀ razon, Estudio06.Solidaridad razon → consentimientoPresunto u → razon (rescateSolidario u)) ∧
    (¬ consentimientoPresunto u →
      ∃ razon, Estudio06.Solidaridad razon ∧ ¬ razon (rescateSolidario u)) :=
  ⟨fun _ solidaria c => solidaria _ ⟨c.2.1, trivial, c, trivial⟩,
   fun sinTitulo => ⟨Estudio06.OportunidadSolidaria, fun _ h => h, fun h => sinTitulo h.2.2.1⟩⟩

end Estudio08
