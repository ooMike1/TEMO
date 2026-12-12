/-!
# Estudio v0.41 · Límites frente a terceros y la objeción distributiva (Scheffler)

Analiza dos choques entre el cariño a los cercanos y los terceros ajenos:
1. **Muro negativo (N3):** los vínculos especiales añaden razones de cuidado
   hacia los cercanos, pero nunca autorizan dañar a un tercero inocente, aunque
   el beneficio para el cercano supere el daño infligido al tercero.
2. **Objeción distributiva (Scheffler 1994, 1997):** al elegir a quién ayudar
   con un recurso escaso entre un cercano ya a salvo y un desconocido en
   urgencia extrema, se abre un trilema exacto:
   - la **parcialidad absoluta** prioriza al cercano incluso dejando al
     desconocido en urgencia extrema;
   - la **imparcialidad maximizadora estricta** prohíbe priorizar al cercano
     incluso en situaciones comparables sin urgencia extrema;
   - la **parcialidad acotada por umbral de urgencia** preserva los vínculos en
     situaciones normales y atiende la urgencia extrema del desconocido, al
     precio de fijar un umbral de urgencia (zona de propuesta, igual que v0.22).
-/

namespace Estudio41

/-- Acción privada a favor de un cercano: beneficio obtenido por el cercano y
    daño causado a un tercero inocente. -/
structure ActoPrivado where
  beneficioCercano : Nat
  danoTercero : Nat
  deriving DecidableEq, Repr

/-- Admisibilidad bajo el límite negativo de N3: no dañar a terceros inocentes. -/
abbrev AdmisibleN3 (a : ActoPrivado) : Prop :=
  a.danoTercero = 0

/-- Escenario de ayuda con recurso escaso entre un cercano (nivel inicial
    `nivelC`, ganancia si se le ayuda `ganC`) y un desconocido (`nivelA`,
    `ganA`). -/
structure EscenarioAyuda where
  nivelC : Nat
  ganC : Nat
  nivelA : Nat
  ganA : Nat
  deriving DecidableEq, Repr

/-- Regla 1: parcialidad absoluta (ayuda siempre al cercano). -/
def parcialidadAbsoluta (_ : EscenarioAyuda) : Bool := true

/-- Regla 2: imparcialidad maximizadora estricta (ayuda al cercano sólo si su
    ganancia supera estrictamente la del desconocido; en empate o inferior,
    no le da preferencia por vínculo). -/
def imparcialidadEstricta (e : EscenarioAyuda) : Bool :=
  decide (e.ganA < e.ganC)

/-- Regla 3: parcialidad acotada por umbral de urgencia `umbral`: cede ante el
    desconocido cuando éste está por debajo de `umbral` y el cercano está a
    salvo (`umbral ≤ nivelC`); en los demás casos permite priorizar al cercano. -/
def parcialidadAcotada (umbral : Nat) (e : EscenarioAyuda) : Bool :=
  if e.nivelA < umbral && umbral ≤ e.nivelC then false else true

/-- Caso 1 (urgencia extrema ajena): cercano a salvo (`nivelC = 5`, ganancia `1`),
    desconocido en peligro (`nivelA = 0`, ganancia `4`). -/
def casoUrgenciaAjena : EscenarioAyuda := ⟨5, 1, 0, 4⟩

/-- Caso 2 (situación comparable sin urgencia extrema): ambos a salvo (`5` y `5`)
    y ganancias iguales (`2` y `2`). -/
def casoComparable : EscenarioAyuda := ⟨5, 2, 5, 2⟩

/-- Una regla respeta la urgencia extrema si en `casoUrgenciaAjena` ayuda al
    desconocido (`false`). -/
abbrev RespetaUrgencia (r : EscenarioAyuda → Bool) : Prop :=
  r casoUrgenciaAjena = false

/-- Una regla preserva vínculos cercanos si en `casoComparable` permite ayudar
    al cercano (`true`). -/
abbrev PreservaVinculos (r : EscenarioAyuda → Bool) : Prop :=
  r casoComparable = true

/-- (1) Muro negativo de N3: cuidar sin dañar (`danoTercero = 0`) es admisible,
        mientras cualquier acto con `danoTercero > 0` queda vetado aunque el
        beneficio para el cercano sea arbitrariamente mayor que el daño.
    (2) La parcialidad absoluta preserva vínculos pero falla ante la urgencia
        extrema ajena.
    (3) La imparcialidad maximizadora estricta atiende la urgencia pero borra
        la preferencia hacia el cercano incluso en casos comparables.
    (4) La parcialidad acotada (con umbral `2`) satisface ambas condiciones a
        la vez, pero depende de elegir el umbral: dos umbrales distintos (`1`
        frente a `3`) deciden al revés en un caso intermedio (`nivelA = 2`). -/
theorem limites_frente_a_terceros :
    ((∀ b : Nat, AdmisibleN3 ⟨b, 0⟩) ∧
      (∀ b d : Nat, 0 < d → ¬ AdmisibleN3 ⟨b, d⟩) ∧
      (let abuso : ActoPrivado := ⟨100, 1⟩;
        abuso.danoTercero < abuso.beneficioCercano ∧ ¬ AdmisibleN3 abuso)) ∧
    (PreservaVinculos parcialidadAbsoluta ∧ ¬ RespetaUrgencia parcialidadAbsoluta) ∧
    (RespetaUrgencia imparcialidadEstricta ∧ ¬ PreservaVinculos imparcialidadEstricta) ∧
    (RespetaUrgencia (parcialidadAcotada 2) ∧
      PreservaVinculos (parcialidadAcotada 2) ∧
      let intermedio : EscenarioAyuda := ⟨5, 2, 2, 3⟩;
      parcialidadAcotada 1 intermedio = true ∧
      parcialidadAcotada 3 intermedio = false) := by
  refine ⟨⟨fun _ => rfl, ?_, ⟨by decide, by decide⟩⟩, ?_, ?_, ?_⟩
  · intro b d hd hadm
    dsimp [AdmisibleN3] at hadm
    rw [hadm] at hd
    exact Nat.lt_irrefl 0 hd
  · exact ⟨rfl, by decide⟩
  · exact ⟨rfl, by decide⟩
  · exact ⟨rfl, rfl, rfl, rfl⟩

end Estudio41
