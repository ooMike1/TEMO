import Estudio_v06.Juegos

namespace Estudio07
open Estudio06

-- Información perfecta sobre la política inicial. Las dos respuestas posteriores
-- se eligen simultáneamente. Se exige Nash también fuera del camino realizado.
abbrev PorEtapas (sub : Bool → Pago) (superior : Bool → Perfil → Nat)
    (respuesta : Bool → Perfil) (politica : Bool) :=
  (∀ k, Nash (sub k) (respuesta k)) ∧
  ∀ k, superior k (respuesta k) ≤ superior politica (respuesta politica)

def incentivo (k : Bool) (p : Perfil) (i : Bool) : Nat :=
  if (if i then p.2 else p.1) = k then (if k then 2 else 1) else 0
def direccion (k : Bool) (p : Perfil) := if k && p.1 && p.2 then 2 else 1
def seguir (k : Bool) : Perfil := (k,k)

theorem respuesta_unica : ∀ k x y : Bool, Nash (incentivo k) (x,y) ↔ (x,y) = seguir k := by decide

theorem etapas_unicas (r : Bool → Perfil) (k : Bool) :
    PorEtapas incentivo direccion r k ↔ (∀ j, r j = seguir j) ∧ k = true := by
  constructor
  · rintro ⟨hn, hu⟩
    have hr (j : Bool) : r j = seguir j := (respuesta_unica j (r j).1 (r j).2).mp (hn j)
    refine ⟨hr, ?_⟩
    have h := hu true
    rw [hr true, hr k] at h
    cases k <;> first | rfl | contradiction
  · rintro ⟨hr, rfl⟩
    constructor
    · intro j
      rw [hr j]
      exact (respuesta_unica j j j).mpr rfl
    · intro j
      rw [hr true, hr j]
      cases j <;> decide

-- Tres personas afectadas por la carga, con una misma unidad por periodo.
-- La dirección sólo recibe un pago estratégico; no se suma a la carga.
def cargaInterna (x : Bool) : Nat := if x then 0 else 1
def cargaExterna (p : Perfil) : Nat := if p.1 && p.2 then 4 else 0
def cargaTotal (p : Perfil) := cargaInterna p.1 + cargaInterna p.2 + cargaExterna p

theorem coste_a_terceros :
    PorEtapas incentivo direccion seguir true ∧
    (∀ i, incentivo false (seguir false) i < incentivo true (seguir true) i) ∧
    cargaInterna true < cargaInterna false ∧ cargaExterna (seguir false) < cargaExterna (seguir true) ∧
    cargaTotal (seguir false) < cargaTotal (seguir true) := by decide

-- Mismo juego y perfiles, distinto consentimiento del tercero afectado.
abbrev CompatibleConVeto (consiente : Bool) (p : Perfil) :=
  cargaExterna p = 0 ∨ consiente = true

theorem equilibrio_y_titulo_independientes :
    PorEtapas incentivo direccion seguir true ∧
    CompatibleConVeto true (seguir true) ∧ ¬ CompatibleConVeto false (seguir true) := by decide

def dilema (p : Perfil) (i : Bool) : Nat :=
  let propio := if i then p.2 else p.1
  let otro := if i then p.1 else p.2
  if propio then (if otro then 1 else 3) else (if otro then 0 else 2)

theorem estable_y_pareto_dominado :
    Nash dilema (true,true) ∧ ∀ i, dilema (true,true) i < dilema (false,false) i := by decide

end Estudio07
