import Estudio_v39.Respaldo

/-!
# Estudio v0.52 · Escudo de persona jurídica aislada frente a operador con respaldo real

Analiza la propuesta de constituir todo sistema autónomo dirigido por IA como
una persona jurídica aparte (Müller 2026, § 2.7, citando a Bryson, Diamantis y
Grant 2017; Nissenbaum vía Noorman 2023, § 3.2) frente a exigir un operador
identificable con capacidad real de reparación o fondo compartido (`Estudio39`):
1. **Escudo de impunidad por infracapitalización:** si una entidad IA aparte
   tiene capital `capIA < dano` y limita la responsabilidad de quien la
   despliega, la víctima recibe `topePago dano capIA < dano` (reparación
   incompleta) y el operador ahorra `dano - capIA` a costa de la víctima
   («propiedad sin responsabilidad»).
2. **Solvencia real del operador o fondo compartido (`Estudio39`):** exigir un
   operador identificable con respaldo suficiente (`respaldoConRecobro`) repara
   íntegramente el daño material (`recibeVictima = dano`) sin exonerar la deuda
   material del responsable (`CumpleRespaldoJusto`).
3. **Irreductibilidad del daño moral (`Estudio38` y `Estudio39`):** incluso si
   una persona jurídica IA estuviera plenamente capitalizada (`dano ≤ capIA`),
   ningún pago puramente monetario sin reconocimiento personal humano repara el
   daño moral (`¬ reparadoMoral d.moral ⟨pago, false⟩`).
4. **Irrelevancia de la etiqueta formal frente a la solvencia exigible:** cuando
   una garantía patrimonial o seguro obligatorio cubre íntegramente el daño
   (`dano ≤ garantia`), la reparación material vale `dano` con independencia de
   que exista o no personalidad jurídica aparte; lo decisivo es impedir la
   infracapitalización exoneradora, no crear personas jurídicas ficticias.
-/

namespace Estudio52

/-- Resultado de atribuir responsabilidad exclusiva a una persona jurídica IA
    aparte con capital `capIA`, exonerando al operador detrás de ella. -/
def personaJuridicaAislada (dano capIA : Nat) : Estudio39.Liquidacion :=
  { recibeVictima          := Estudio39.topePago dano capIA
  , pagaCulpableHoy        := Estudio39.topePago dano capIA
  , deudaPendienteCulpable := 0
  , adelantaFondo          := 0 }

/-- (1) Escudo de impunidad: si `capIA < dano`, la persona jurídica IA aislada
        deja a la víctima con daño sin reparar (`recibeVictima < dano`), borra
        toda deuda remanente del operador (`deudaPendienteCulpable = 0`), falla
        `Estudio39.CumpleRespaldoJusto` y reduce el coste asumido por debajo del
        daño real (`capIA < dano`).
    (2) Operador identificable con fondo de respaldo (`Estudio39`): cuando
        `recursos < dano`, `respaldoConRecobro` repara íntegramente a la víctima
        (`= dano`), cumple `CumpleRespaldoJusto` y conserva deuda positiva del
        responsable.
    (3) Límite ante el daño moral: ningún desembolso automático `pago` sin
        reconocimiento personal (`false`) repara el daño moral (`Estudio38`).
    (4) Lo decisivo es la garantía solvente, no la etiqueta: para todo
        `dano ≤ garantia`, la cobertura material alcanza exactamente `dano`. -/
theorem escudo_persona_juridica_y_operador :
    (∀ dano capIA : Nat, capIA < dano →
      (personaJuridicaAislada dano capIA).recibeVictima < dano ∧
      (personaJuridicaAislada dano capIA).deudaPendienteCulpable = 0 ∧
      ¬ Estudio39.CumpleRespaldoJusto dano capIA (personaJuridicaAislada dano capIA) ∧
      (personaJuridicaAislada dano capIA).pagaCulpableHoy < dano) ∧
    (∀ dano recursos : Nat, recursos < dano →
      Estudio39.CumpleRespaldoJusto dano recursos (Estudio39.respaldoConRecobro dano recursos) ∧
      (Estudio39.respaldoConRecobro dano recursos).recibeVictima = dano ∧
      0 < (Estudio39.respaldoConRecobro dano recursos).deudaPendienteCulpable) ∧
    (∀ (d : Estudio38.Dano) (pago : Nat),
      ¬ Estudio38.reparadoMoral d.moral ⟨pago, false⟩) ∧
    (∀ dano garantia : Nat, dano ≤ garantia →
      Estudio39.topePago dano garantia = dano) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro dano capIA hlt
    have htope : Estudio39.topePago dano capIA = capIA := by
      unfold Estudio39.topePago
      split
      · next hle => exact absurd hlt (Nat.not_lt_of_ge hle)
      · rfl
    refine ⟨?_, rfl, ?_, ?_⟩
    · dsimp [personaJuridicaAislada]; rw [htope]; exact hlt
    · intro h
      have h1 := h.1
      dsimp [personaJuridicaAislada] at h1
      rw [htope] at h1
      rw [h1] at hlt
      exact Nat.lt_irrefl _ hlt
    · dsimp [personaJuridicaAislada]; rw [htope]; exact hlt
  · intro dano recursos hlt
    have h := Estudio39.respaldo_sin_perdon.2.2.1 dano recursos hlt
    exact ⟨h.1, rfl, h.2⟩
  · intro d pago
    exact Estudio39.respaldo_sin_perdon.2.2.2 d pago
  · intro dano garantia hle
    unfold Estudio39.topePago
    exact if_pos hle

end Estudio52
