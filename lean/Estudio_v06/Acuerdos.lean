import Estudio_v04

namespace Estudio06.Acuerdos

-- A presta hoy y B promete corresponder mañana. Rechazar al principio vale 0
-- para cada parte. Los números sólo se comparan dentro de una misma persona.
def saldoA (cumpleB : Bool) : Int := if cumpleB then 4 else -2

-- B ya recibió 4. Corresponder cuesta 2 y conserva un valor futuro v.
-- Incumplir pierde esa relación y tiene un coste efectivo k para B.
def saldoB (v k : Nat) (cumpleB : Bool) : Int :=
  if cumpleB then 4 - 2 + (v : Int) else 4 - (k : Int)

theorem umbral_de_cumplimiento (v k : Nat) :
    (saldoB v k false < saldoB v k true ↔ 2 < v + k) ∧
    (saldoB v k false = saldoB v k true ↔ v + k = 2) ∧
    (saldoB v k true < saldoB v k false ↔ v + k < 2) := by
  simp only [saldoB, Bool.false_eq_true, if_false, if_true]
  constructor
  · omega
  · constructor <;> omega

-- Premisa normativa local: en un acuerdo válido de intercambio secuencial,
-- haber recibido la primera prestación funda una pretensión a la segunda
-- mientras siga pendiente. Sin dispensa ni otras causas de extinción.
abbrev DebeCorresponder (valido recibida saldada : Prop) := valido ∧ recibida ∧ ¬ saldada

def consentimientoLibre : Estudio.Consent := ⟨True, True, True, True⟩
abbrev Bilateral (c : Bool → Estudio.Consent) (reglas terceros : Prop) :=
  Estudio.ContractValid (fun _ : Bool => True) c reglas terceros

-- A cuenta con dos tipos de B equiprobables. Según su propio interés, el de
-- v=3 cumple y el de v=0 rompe. La suma duplica la esperanza de A.
theorem interes_inicial_y_ruptura :
    0 < saldoA true + saldoA false ∧
    0 < saldoB 3 0 true ∧ 0 < saldoB 0 0 false ∧
    saldoB 3 0 false < saldoB 3 0 true ∧
    saldoB 0 0 true < saldoB 0 0 false ∧
    DebeCorresponder (Bilateral (fun _ => consentimientoLibre) True True) True False := by
  unfold DebeCorresponder Bilateral Estudio.ContractValid Estudio.Valid consentimientoLibre
  decide

-- La oferta, aun ventajosa, carece de fuerza contractual si B no aceptó.
theorem falta_aceptacion_o_terceros (c : Bool → Estudio.Consent) (reglas terceros : Prop) :
    (¬ (c true).accepted ∨ ¬ terceros) → ¬ Bilateral c reglas terceros := by
  intro defecto valido
  rcases defecto with rechazo | lesion
  · exact rechazo ((valido.2.2 true trivial).2.2.1)
  · exact lesion valido.2.1

inductive Curso where
  | continuar | salirConAviso | salirSinAviso
  deriving DecidableEq

-- Caso con cláusula de preaviso: ambas partes pueden terminar la relación.
-- Las prestaciones ya vencidas deben saldarse aunque se termine el acuerdo.
abbrev RespetaPacto (curso : Curso) (vencida saldada : Bool) :=
  curso ≠ .salirSinAviso ∧ (vencida = true → saldada = true)

theorem salida_y_deuda :
    RespetaPacto .salirConAviso true true ∧
    ¬ RespetaPacto .salirConAviso true false ∧
    ¬ RespetaPacto .salirSinAviso true true ∧
    ¬ RespetaPacto .continuar true false := by decide

-- Dos desenlaces que B considera equiprobables. Los costes diferenciales del
-- juicio social y de la reclamación son propios de B y se cuentan una sola vez.
-- m es el valor personal de honrar la palabra. No mide la validez de la deuda.
def margenDoble (v m : Nat) (social reclamacion : Bool → Nat) : Int :=
  let diferencia := fun s =>
    saldoB v 0 true + (m : Int) - saldoB v (social s + reclamacion s) false
  diferencia false + diferencia true

theorem desglose_del_juicio (v m : Nat) (social reclamacion : Bool → Nat) :
    margenDoble v m social reclamacion =
      2 * ((v : Int) + m - 2) + social false + social true +
        reclamacion false + reclamacion true := by
  simp [margenDoble, saldoB]
  omega

-- Con la misma deuda, una revisión posible inclina la deliberación en grados.
-- El signo del margen señala ruptura, indiferencia o cumplimiento preferido.
theorem revision_posible_y_preferencia :
    DebeCorresponder (Bilateral (fun _ => consentimientoLibre) True True) True False ∧
    margenDoble 0 1 (fun _ => 0) (fun _ => 0) = -2 ∧
    margenDoble 0 1 (fun _ => 0) (fun s => if s then 1 else 0) = -1 ∧
    margenDoble 0 1 (fun _ => 0) (fun s => if s then 2 else 0) = 0 ∧
    margenDoble 0 1 (fun _ => 0) (fun s => if s then 3 else 0) = 1 ∧
    margenDoble 0 0 (fun _ => 0) (fun s => if s then 3 else 0) = -1 := by
  exact ⟨interes_inicial_y_ruptura.2.2.2.2.2, by decide⟩

-- Regla normativa candidata para este contrato. Cualquier título de ejecución
-- debe justificarse por separado. La censura social no figura como título.
abbrev EjecucionAdmisible (pendiente titulo decisionJustificada
    necesaria proporcionada : Prop) :=
  pendiente ∧ titulo ∧ decisionJustificada ∧ necesaria ∧ proporcionada

theorem limites_de_la_ejecucion (pendiente titulo decisionJustificada necesaria proporcionada : Prop)
    (falta : ¬ pendiente ∨ ¬ titulo ∨ ¬ decisionJustificada ∨ ¬ necesaria ∨ ¬ proporcionada) :
    ¬ EjecucionAdmisible pendiente titulo decisionJustificada necesaria proporcionada := by
  rintro ⟨hp, ht, hd, hn, hpr⟩
  rcases falta with h | h | h | h | h
  · exact h hp
  · exact h ht
  · exact h hd
  · exact h hn
  · exact h hpr

end Estudio06.Acuerdos
