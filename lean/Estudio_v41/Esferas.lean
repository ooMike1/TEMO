import Estudio_v40.JuezPropio

/-!
# Estudio v0.41 · Esfera privada frente a cargo común (cuidado personal frente a nepotismo)

Distingue dos contextos donde aparece un vínculo cercano:
1. En la **esfera privada** (tiempo y recursos propios, sin dañar a terceros),
   priorizar a un ser querido respeta las reglas imparciales comunes y no
   perjudica a ningún tercero.
2. En un **cargo común** (árbitro, juez o gestor de fondos y plazas públicas,
   v0.40), favorecer a un allegado por encima de un candidato con más mérito
   viola el mandato del cargo y perjudica directamente al tercero con más
   mérito (nepotismo).
3. La **recusación** (abstenerse cuando hay vínculo cercano y ceder el caso a
   un árbitro independiente sin vínculo) resuelve el conflicto de interés en
   línea con «nadie es juez en su propia causa» (v0.40).
-/

namespace Estudio41

/-- Esfera en la que se toma la decisión: recursos propios o cargo común. -/
inductive Esfera where
  | privada
  | comun
  deriving DecidableEq, Repr

/-- Decisión ante dos candidatos: `cercano` (mérito `mCercano`) y `ajeno`
    (mérito `mAjeno`), eligiendo `eligeCercano`. -/
structure CasoSeleccion where
  esfera : Esfera
  mCercano : Nat
  mAjeno : Nat
  eligeCercano : Bool
  deriving DecidableEq, Repr

/-- Una decisión respeta el criterio de su esfera cuando:
    - en esfera privada, no requiere mérito superior para ayudar con recursos propios;
    - en cargo común, si elige al cercano, éste no puede tener menos mérito que el ajeno. -/
def RespetaEsfera (c : CasoSeleccion) : Prop :=
  match c.esfera with
  | .privada => True
  | .comun   => c.eligeCercano = true → c.mAjeno ≤ c.mCercano

/-- Perjuicio objetivo al tercero en un cargo común por nepotismo: el tercero
    tenía más mérito (`mCercano < mAjeno`) y aun así se eligió al cercano. -/
def HayNepotismo (c : CasoSeleccion) : Prop :=
  c.esfera = .comun ∧ c.eligeCercano = true ∧ c.mCercano < c.mAjeno

/-- Regla de recusación ante conflicto de interés en cargo común: un árbitro
    sólo puede decidir el caso si no tiene vínculo cercano (`esCercano = false`). -/
def puedeDecidirEnCargo (esCercano : Bool) : Bool := !esCercano

/-- Selección imparcial ejecutada por un árbitro sin vínculo: elige al de mayor
    mérito (`mAjeno ≤ mCercano`). -/
def seleccionImparcial (mCercano mAjeno : Nat) : CasoSeleccion :=
  { esfera := .comun
  , mCercano := mCercano
  , mAjeno := mAjeno
  , eligeCercano := decide (mAjeno ≤ mCercano) }

/-- (1) En esfera privada, favorecer al cercano con recursos propios respeta la
        esfera y nunca constituye nepotismo, cualesquiera que sean los méritos.
    (2) En cargo común, si el ajeno tiene mayor mérito (`mCercano < mAjeno`),
        elegir al cercano constituye nepotismo y viola `RespetaEsfera`.
    (3) La recusación excluye al árbitro con vínculo (`false`) y habilita al
        independiente (`true`), cuya selección imparcial respeta siempre el
        cargo común y nunca incurre en nepotismo.
    (4) Enlace con la v0.40: bajo un régimen recíproco (`g < s`), un árbitro
        sometido a la misma norma tiene incentivo estricto a cumplir en lugar
        de favorecer ilícitamente a los suyos. -/
theorem esfera_privada_y_nepotismo :
    (∀ mC mA : Nat,
      RespetaEsfera ⟨.privada, mC, mA, true⟩ ∧
      ¬ HayNepotismo ⟨.privada, mC, mA, true⟩) ∧
    (∀ mC mA : Nat, mC < mA →
      HayNepotismo ⟨.comun, mC, mA, true⟩ ∧
      ¬ RespetaEsfera ⟨.comun, mC, mA, true⟩) ∧
    (puedeDecidirEnCargo true = false ∧
      puedeDecidirEnCargo false = true ∧
      ∀ mC mA : Nat,
        RespetaEsfera (seleccionImparcial mC mA) ∧
        ¬ HayNepotismo (seleccionImparcial mC mA)) ∧
    (∀ g s : Nat, g < s →
      Estudio40.beneficioNetoDominaCumplir (Estudio40.regimenReciproco s) .arbitro g) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro mC mA
    exact ⟨trivial, fun ⟨h, _⟩ => nomatch h⟩
  · intro mC mA hlt
    refine ⟨⟨rfl, rfl, hlt⟩, ?_⟩
    intro hresp
    exact Nat.not_le_of_gt hlt (hresp rfl)
  · refine ⟨rfl, rfl, ?_⟩
    intro mC mA
    refine ⟨?_, ?_⟩
    · intro hsel
      exact of_decide_eq_true hsel
    · intro ⟨_, hsel, hlt⟩
      exact Nat.not_le_of_gt hlt (of_decide_eq_true hsel)
  · intro g s hgs
    exact (Estudio40.nadie_juez_en_propia_causa.2.1 g s hgs).2 .arbitro

end Estudio41
