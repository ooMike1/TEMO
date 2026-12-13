import Estudio_v40.Contrapesos
import Estudio_v40.Reciprocidad
import Estudio_v37.FalloLocal

/-!
# Estudio v0.49 · Verificación abierta sin árbitro único y salida creíble

Formaliza qué aportan realmente a la arquitectura de una sociedad abierta los
registros públicos verificables sin árbitro central —con Bitcoin y las cadenas
de bloques como prueba constructiva de existencia (Nakamoto 2008; Hayek 1978
[1976] vía de Bruin et al. 2023)—, enlazándolo con `Estudio_v40` y `Estudio_v37`:
1. **Reglas internas digitales verificables sin discrecionalidad:** para un
   libro de cuentas con saldo `saldo`, emisión acumulada `emitido` y tope fijo
   `tope`, la regla mecánica `transicionValida` rechaza automáticamente tanto
   el doble gasto (`saldo < gasto`) como la emisión fuera de regla
   (`tope < emitido + emisionExtra`), y aprueba las operaciones válidas sin
   depender de la buena fe de un árbitro único.
2. **Contraste con el árbitro único impune (v0.40):** mientras un árbitro único
   sin contrapeso prefiere abusar (`pagoUnico .honesto < pagoUnico .corrupto`),
   la verificación abierta junto con la capacidad real de salida/revocación
   (`true, true`) deja `(honesto, honesto)` como único equilibrio y preserva la
   superioridad de la subsidiariedad sobre ambos extremos.
3. **Salida voluntaria real frente a abuso o bloqueo financiero (v0.37):**
   mientras `Estudio37.tiraniaLocal.puedeSalir = false` deja atrapada a la
   minoría, disponer de un registro abierto sin permiso reduce estrictamente la
   pérdida siempre que el coste de migrar sea menor que la pérdida del abuso
   (`cSalida < perdidaAbuso`).
-/

namespace Estudio49

/-- Estado simplificado de una cuenta dentro de un registro digital con regla
    de emisión acotada (`tope`). -/
structure EstadoCuenta where
  saldo   : Nat
  emitido : Nat
  tope    : Nat
  deriving DecidableEq, Repr

/-- Regla mecánica verificable por cualquier participante independiente:
    prohíbe gastar más del saldo disponible (doble gasto) y emitir por encima
    del tope acordado. -/
def transicionValida (e : EstadoCuenta) (gasto emisionExtra : Nat) : Bool :=
  decide (gasto ≤ e.saldo ∧ e.emitido + emisionExtra ≤ e.tope)

/-- Pérdida sufrida por un ciudadano ante un abuso o bloqueo financiero según
    si dispone de una alternativa abierta de salida (`tieneSalida = true`,
    coste `cSalida`) o queda atrapado sin salida (`false`, pérdida
    `perdidaAbuso`). -/
def perdidaAnteAbuso (cSalida perdidaAbuso : Nat) (tieneSalida : Bool) : Nat :=
  if tieneSalida then cSalida else perdidaAbuso

/-- (1) Caracterización mecánica sin árbitro discrecional: toda transición
        válida pasa (`true`), mientras cualquier doble gasto (`e.saldo < gasto`)
        o emisión por encima del tope (`e.tope < e.emitido + emisionExtra`)
        queda rechazada automáticamente (`false`).
    (2) Contraste con árbitro único (v0.40): el árbitro único sin contrapeso
        prefiere abusar (`2 < 6`), mientras la verificación abierta con
        revocación/salida (`true, true`) deja `(honesto, honesto)` como único
        equilibrio y conserva la superioridad de la subsidiariedad.
    (3) Salida creíble (v0.37): `Estudio37.tiraniaLocal` carece de salida
        (`puedeSalir = false`), mientras contar con salida abierta a coste
        `cSalida < perdidaAbuso` reduce estrictamente el daño del abuso. -/
theorem verificacion_abierta_sin_arbitro :
    ((∀ e : EstadoCuenta, ∀ gasto emisionExtra : Nat,
        gasto ≤ e.saldo → e.emitido + emisionExtra ≤ e.tope →
        transicionValida e gasto emisionExtra = true) ∧
      (∀ e : EstadoCuenta, ∀ gasto emisionExtra : Nat,
        e.saldo < gasto → transicionValida e gasto emisionExtra = false) ∧
      (∀ e : EstadoCuenta, ∀ gasto emisionExtra : Nat,
        e.tope < e.emitido + emisionExtra →
        transicionValida e gasto emisionExtra = false)) ∧
    (Estudio40.pagoUnico .honesto < Estudio40.pagoUnico .corrupto ∧
      (∀ a b : Estudio40.Actitud,
        Estudio40.EsEquilibrioPago (Estudio40.pagoA true true) (Estudio40.pagoB true true) a b →
        a = .honesto ∧ b = .honesto) ∧
      Estudio33.supera (Estudio40.arquitecturaConControl true true) Estudio37.centralUniforme ∧
      Estudio33.supera (Estudio40.arquitecturaConControl true true) Estudio37.descentralSinSuelo) ∧
    (Estudio37.tiraniaLocal.puedeSalir = false ∧
      ∀ cSalida perdidaAbuso : Nat, cSalida < perdidaAbuso →
        perdidaAnteAbuso cSalida perdidaAbuso true <
        perdidaAnteAbuso cSalida perdidaAbuso false) := by
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · intro e g em hg hem
    simp [transicionValida, hg, hem]
  · intro e g em hlt
    simp [transicionValida]
    omega
  · intro e g em hlt
    simp [transicionValida]
    omega
  · exact ⟨Estudio40.contrapesos_y_colusion.1,
           Estudio40.contrapesos_y_colusion.2.2.2.2,
           Estudio40.reciprocidad_en_subsidiariedad.1.1,
           Estudio40.reciprocidad_en_subsidiariedad.1.2⟩
  · refine ⟨Estudio37.limites_descentralizacion.2.2.2, ?_⟩
    intro cS pA hlt
    exact hlt

end Estudio49
