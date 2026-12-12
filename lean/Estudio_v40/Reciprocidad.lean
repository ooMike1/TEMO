import Estudio_v37.Subsidiariedad
import Estudio_v40.Contrapesos

/-!
# Estudio v0.40 · Reciprocidad en la subsidiariedad y límite de la burocracia

Conecta el control recíproco del árbitro con la subsidiariedad de la v0.37:
1. Cuando el suelo común cuenta con contrapesos recíprocos, transparencia y
   revocación ciudadana, evita la captura por colusión y conserva el perfil
   `subsidiaria` que supera estrictamente tanto a la centralización uniforme
   como a la descentralización sin suelo.
2. Si falta transparencia o capacidad de revocación, el suelo común queda
   expuesto a la colusión (`subsidiariaCorrupta`) y pierde su ventaja.
3. Límite de la burocracia: añadir `k` capas de control con coste `c` cada una
   cuesta `k * c`. Frente a una pérdida por corrupción `d`:
   - si `k = 0` (sin control), la sociedad pierde `d`;
   - con `k ≥ 1` capas proporcionales (`k * c < d`), la pérdida total `k * c`
     mejora estrictamente respecto a no vigilar;
   - pero para cualquier pérdida `d` y cualquier coste positivo `c > 0` por
     capa, apilar demasiadas capas (`d + 1`) acaba costando estrictamente más
     que la propia corrupción que pretendía evitar.
-/

namespace Estudio40

open Estudio37

/-- Arquitectura efectiva de la subsidiariedad según si el circuito de control
    recíproco cierra la colusión (`transparente && revocable`). -/
def arquitecturaConControl (transparente revocable : Bool) : Arquitectura :=
  if transparente && revocable then subsidiaria else subsidiariaCorrupta

/-- Pérdida social total con `capas` de vigilancia (coste `c` por capa) frente
    a un daño por corrupción `d`: sin vigilancia (`0` capas) se pierde `d`; con
    `k + 1` capas se evita la corrupción pero se paga el coste burocrático
    `(k + 1) * c`. -/
def perdidaSocial (d c : Nat) : Nat → Nat
  | 0     => d
  | k + 1 => (k + 1) * c

/-- (1) Cerrar la reciprocidad (`true, true`) conserva la subsidiariedad justa,
        que supera estrictamente a ambos extremos de la v0.37.
    (2) Dejar abierto cualquiera de los dos huecos (`transparente = false` o
        `revocable = false`) expone el suelo común a la captura y hace perder
        la superioridad frente a los dos extremos.
    (3) Proporcionalidad del control: con 1 capa cuyo coste `c < d`, vigilar
        reduce estrictamente la pérdida frente a no vigilar (`0` capas), pero
        para cualquier `d` y cualquier `c > 0`, apilar `d + 1` capas cuesta
        estrictamente más que la corrupción original (`0` capas). -/
theorem reciprocidad_en_subsidiariedad :
    (Estudio33.supera (arquitecturaConControl true true) centralUniforme ∧
      Estudio33.supera (arquitecturaConControl true true) descentralSinSuelo) ∧
    (∀ t r : Bool, (t && r) = false →
      ¬ Estudio33.supera (arquitecturaConControl t r) centralUniforme ∧
      ¬ Estudio33.supera (arquitecturaConControl t r) descentralSinSuelo) ∧
    ((∀ d c : Nat, c < d → perdidaSocial d c 1 < perdidaSocial d c 0) ∧
      (∀ d c : Nat, 0 < c → perdidaSocial d c 0 < perdidaSocial d c (d + 1))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact ⟨Estudio37.subsidiariedad_supera_extremos.2.1.1,
           Estudio37.subsidiariedad_supera_extremos.2.1.2.1⟩
  · intro t r htr
    unfold arquitecturaConControl
    rw [htr]
    exact Estudio37.subsidiariedad_supera_extremos.2.2.2
  · intro d c hcd
    dsimp [perdidaSocial]
    rw [Nat.one_mul]
    exact hcd
  · intro d c hc
    dsimp [perdidaSocial]
    have h1 : d + 1 ≤ (d + 1) * c := Nat.le_mul_of_pos_right (d + 1) hc
    exact Nat.lt_of_lt_of_le (Nat.lt_succ_self d) h1

end Estudio40
