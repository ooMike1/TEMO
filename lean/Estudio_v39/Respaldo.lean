import Estudio_v38.Reparacion

/-!
# Estudio v0.39 · Respaldo social cuando el culpable no puede pagar

Cuando alguien causa un daño previsible pero carece de recursos suficientes
(`recursos < dano`), aparecen tres salidas:
1. Cobrar sólo al culpable: deja a la víctima sin reparar por completo.
2. Que el fondo pague y perdone al culpable: repara a la víctima, pero borra la
   responsabilidad material del culpable (reabriendo el abuso de `Abuso.lean`).
3. Fondo de respaldo con derecho de recobro: la víctima recibe reparación
   material íntegra de inmediato, al culpable no se le exige hoy más de lo que
   puede pagar («deber implica poder»), y su deuda pendiente con el fondo sigue
   vigente.

Además, enlazando con la v0.38, el fondo puede adelantar el dinero material,
pero no puede sustituir el reconocimiento personal del culpable ante un daño
moral.
-/

namespace Estudio39

open Estudio38

/-- Resultado de gestionar un daño material `dano` causado por un culpable con
    recursos inmediatos `recursos`. -/
structure Liquidacion where
  recibeVictima : Nat
  pagaCulpableHoy : Nat
  deudaPendienteCulpable : Nat
  adelantaFondo : Nat
  deriving DecidableEq, Repr

/-- Tope de pago inmediato: lo que quepa dentro de los recursos disponibles. -/
def topePago (dano recursos : Nat) : Nat :=
  if dano ≤ recursos then dano else recursos

/-- 1. Solo cobro directo al culpable. -/
def soloCulpable (dano recursos : Nat) : Liquidacion :=
  { recibeVictima := topePago dano recursos
  , pagaCulpableHoy := topePago dano recursos
  , deudaPendienteCulpable := dano - topePago dano recursos
  , adelantaFondo := 0 }

/-- 2. El fondo cubre todo y perdona al culpable. -/
def fondoConPerdon (dano _recursos : Nat) : Liquidacion :=
  { recibeVictima := dano
  , pagaCulpableHoy := 0
  , deudaPendienteCulpable := 0
  , adelantaFondo := dano }

/-- 3. Fondo de respaldo con recobro: cubre hoy la falta de liquidez y mantiene
    la deuda del culpable por el resto. -/
def respaldoConRecobro (dano recursos : Nat) : Liquidacion :=
  { recibeVictima := dano
  , pagaCulpableHoy := topePago dano recursos
  , deudaPendienteCulpable := dano - topePago dano recursos
  , adelantaFondo := dano - topePago dano recursos }

/-- Una liquidación cumple los cuatro requisitos de justicia reparadora cuando:
    (a) la víctima recibe el daño íntegro,
    (b) el cobro inmediato no exige al culpable más de sus recursos,
    (c) la suma de pago inmediato y deuda del culpable iguala el daño causado, y
    (d) el fondo sólo adelanta lo que el culpable no puede cubrir hoy. -/
def CumpleRespaldoJusto (dano recursos : Nat) (l : Liquidacion) : Prop :=
  l.recibeVictima = dano ∧
  l.pagaCulpableHoy ≤ recursos ∧
  l.pagaCulpableHoy + l.deudaPendienteCulpable = dano ∧
  l.adelantaFondo = dano - topePago dano recursos

/-- Ante un culpable sin recursos suficientes (`recursos < dano`), sólo el
    respaldo con recobro repara a la víctima sin borrar la deuda ni pedir lo
    imposible; y ningún pago del fondo sustituye el reconocimiento moral. -/
theorem respaldo_sin_perdon :
    -- 1. Cobrar sólo al culpable deja a la víctima con daño sin reparar.
    (∀ dano recursos : Nat, recursos < dano →
      (soloCulpable dano recursos).recibeVictima < dano ∧
      ¬ CumpleRespaldoJusto dano recursos (soloCulpable dano recursos)) ∧
    -- 2. El fondo con perdón repara a la víctima pero borra la deuda del culpable.
    (∀ dano recursos : Nat, recursos < dano →
      (fondoConPerdon dano recursos).recibeVictima = dano ∧
      (fondoConPerdon dano recursos).pagaCulpableHoy +
        (fondoConPerdon dano recursos).deudaPendienteCulpable = 0 ∧
      ¬ CumpleRespaldoJusto dano recursos (fondoConPerdon dano recursos)) ∧
    -- 3. El respaldo con recobro cumple los cuatro requisitos a la vez.
    (∀ dano recursos : Nat, recursos < dano →
      CumpleRespaldoJusto dano recursos (respaldoConRecobro dano recursos) ∧
      (respaldoConRecobro dano recursos).deudaPendienteCulpable > 0) ∧
    -- 4. Límite del dinero social ante el daño moral (v0.38): aunque el fondo
    --    pague cualquier suma `pago`, si el culpable no reconoce la falta, el
    --    daño moral sigue sin quedar reparado.
    (∀ (d : Dano) (pago : Nat),
      ¬ reparadoMoral d.moral ⟨pago, false⟩) := by
  have htope : ∀ dano recursos : Nat, recursos < dano → topePago dano recursos = recursos := by
    intro dano recursos hlt
    unfold topePago
    split
    · next hle => exact absurd hlt (Nat.not_lt_of_ge hle)
    · rfl
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro dano recursos hlt
    have hmin := htope dano recursos hlt
    refine ⟨?_, ?_⟩
    · dsimp [soloCulpable]; rw [hmin]; exact hlt
    · intro h
      have h1 := h.1
      dsimp [soloCulpable] at h1
      rw [hmin] at h1
      rw [h1] at hlt
      exact Nat.lt_irrefl _ hlt
  · intro dano recursos hlt
    refine ⟨rfl, rfl, ?_⟩
    intro h
    have h3 := h.2.2.1
    dsimp [fondoConPerdon] at h3
    rw [← h3] at hlt
    exact Nat.not_lt_zero _ hlt
  · intro dano recursos hlt
    have hmin := htope dano recursos hlt
    refine ⟨⟨rfl, ?_, ?_, rfl⟩, ?_⟩
    · dsimp [respaldoConRecobro]; rw [hmin]; exact Nat.le_refl _
    · dsimp [respaldoConRecobro]; rw [hmin]; exact Nat.add_sub_of_le (Nat.le_of_lt hlt)
    · dsimp [respaldoConRecobro]; rw [hmin]; exact Nat.sub_pos_of_lt hlt
  · intro d pago
    exact Estudio38.alcance_de_la_reparacion.2.1 d.moral pago

end Estudio39
