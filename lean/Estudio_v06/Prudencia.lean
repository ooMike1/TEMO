import Estudio_v05

namespace Estudio06

-- Las acciones son planes legítimos y factibles cuando satisfacen F y J.
-- El parámetro k describe las posibilidades consideradas por el agente.
abbrev Prudente {A S : Type} (f j : A → Prop) (k : S → Prop)
    (perdida : S → A → Nat) (c : A) :=
  Estudio05.Admissible f j c ∧
  ∀ a, Estudio05.Admissible f j a →
    ¬ ((∀ s, k s → perdida s a ≤ perdida s c) ∧
       ∃ s, k s ∧ perdida s a < perdida s c)

-- Una mejora uniforme conocida sí alcanza al estado real si éste está en k.
theorem cota_en_el_mundo {A S : Type} {k : S → Prop} {p : S → A → Nat}
    {a b : A} {real : S} (incluido : k real)
    (uniforme : ∀ s, k s → p s a ≤ p s b) : p real a ≤ p real b :=
  uniforme real incluido

-- El daño de una sola persona se expresa en unidades cardinales del ejemplo.
-- Estado false = ordinario; true = excepción. Acción true = intervenir.
def directo (excepcion actuar : Bool) : Nat :=
  if actuar then 0 else if excepcion then 1 else 5

def indirecto (excepcion actuar : Bool) : Nat := if excepcion && actuar then 4 else 0
def perdida (s a : Bool) := directo s a + indirecto s a
abbrev disponible (_ : Bool) : Prop := True

-- Modelo de previsión incompleta: expectativa ordinaria, excepción real.
-- Incluso con ambos estados abiertos, la intervención sigue siendo no dominada.
theorem decision_y_resultado :
    Prudente disponible disponible (fun s => s = false) perdida true ∧
    Prudente disponible disponible disponible perdida true ∧
    perdida false true < perdida false false ∧
    perdida true false < perdida true true ∧ indirecto true true = 4 := by
  unfold Prudente Estudio05.Admissible
  decide

-- Criterio local de integridad prospectiva: autorización, intención declarada
-- de aliviar y elección coherente con la previsión de pérdida del paciente.
-- La intención es un supuesto descriptivo; la justificación de la previsión
-- se investiga por separado. Ambos actos están autorizados en este caso.
abbrev IntegraSegunPrevision (previsto accion : Bool) (quiereAliviar : Prop) :=
  quiereAliviar ∧ Estudio05.Admissible disponible disponible accion ∧
  Estudio05.PracticalCoherence disponible (fun a b => perdida previsto a < perdida previsto b) accion

theorem buena_intencion_y_dano_imprevisto :
    IntegraSegunPrevision false true True ∧ indirecto false true = 0 ∧
    indirecto true true > 0 ∧ perdida true true > perdida true false ∧
    perdida false false > perdida false true := by
  unfold IntegraSegunPrevision Estudio05.Admissible Estudio05.PracticalCoherence
  decide

-- Garantía ante todos los estados. Una señal fina puede imitar la política gruesa.
abbrev Garantia {S O A : Type} (senal : S → O) (plan : O → A)
    (p : S → A → Nat) (limite : Nat) :=
  ∀ s, p s (plan (senal s)) ≤ limite

theorem informacion_gratuita {S O V A : Type} {fina : S → V} {gruesa : S → O}
    {agrupar : V → O} (refina : ∀ s, agrupar (fina s) = gruesa s)
    {plan : O → A} {p : S → A → Nat} {b : Nat} (h : Garantia gruesa plan p b) :
    Garantia fina (fun v => plan (agrupar v)) p b := by
  intro s
  change p s (plan (agrupar (fina s))) ≤ b
  rw [refina]
  exact h s

def peor (plan : Bool → Bool) := max (perdida false (plan false)) (perdida true (plan true))

theorem umbral_investigar (coste : Nat) :
    (∀ a : Bool, 4 ≤ peor (fun _ => a)) ∧ peor (fun _ => true) = 4 ∧
    (∀ x y : Bool, 1 ≤ max (perdida false x) (perdida true y)) ∧
    peor Bool.not = 1 ∧
    (peor Bool.not + coste < peor (fun _ => true) ↔ coste < 3) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  change (1 + coste < 4 ↔ coste < 3)
  omega

-- Información nueva antes de ejecutar la segunda decisión. Si hubo compromiso,
-- sólo queda el plan inicial. Cambio gratuito y sin daño hundido en este ejemplo.
abbrev Alcanzable (reversible inicial final_ : Bool) :=
  reversible = true ∨ final_ = inicial

theorem corregir_con_senal :
    (∀ s : Bool, Alcanzable true true (!s)) ∧
    (∀ s : Bool, perdida s (!s) ≤ perdida s true) ∧
    perdida true false < perdida true true ∧ ¬ Alcanzable false true false := by decide

end Estudio06
