import Estudio_v24.Exigir
import Estudio_v24.Reglas
import Estudio_v22.Mineros

/- Estudio v0.24 · Quién responde de la dependencia. Los granjeros de Hume, la regla de cumplir o
   avisar y la gestión de urgencia del Código Civil. -/
namespace Estudio24
open Estudio19 Estudio21 Estudio22

-- Los granjeros de Hume. Quien confía adelanta x > 0 y quien recibe gana v > 0, que no se ve.
-- Si quien recibe sólo cumple lo exigible, una confianza sin promesa previa hace perder lo
-- adelantado, aunque haya un cambio que la vía personal aprueba en cuanto v > x. Con una promesa
-- aceptada antes de confiar, los dos ganan con alguna devolución si y sólo si x + 1 < v.
-- Cuidar de quien confió le repone lo adelantado, pero nunca le hace ganar.
theorem el_deber_va_antes (x v : Int) (hx : 0 < x) (hv : 0 < v) :
    (∀ e : Int → Int, (∀ x' v', 0 ≤ v' → e x' ≤ v') → max 0 (e x) - x < 0) ∧
    ((∃ r, Personal (romper v x r) []) ↔ x < v) ∧
    ((∃ r, x < r ∧ r < v ∧ pactado r (acepta r v) = r) ↔ x + 1 < v) ∧
    cuidar x v - x ≤ 0 := by
  refine ⟨fun e he => ?_, (romper_pagando v x hv (Int.le_of_lt hx)).2.2.1,
    ⟨fun ⟨_, h1, h2, _⟩ => Int.lt_of_le_of_lt h1 h2, fun h => ⟨x + 1, by omega, h, ?_⟩⟩, ?_⟩
  · have := he x 0 (Int.le_refl 0)
    omega
  · rw [show acepta (x + 1) v = true from decide_eq_true (by omega)]
    rfl
  · show min x v - x ≤ 0
    omega

-- Quien depende de otro tenía una alternativa que vale w. Si confió, renunció a ella. Quien
-- indujo la dependencia puede cumplir (quien depende recibe u), abandonar sin avisar (si confió,
-- se queda sin nada) o avisar (si aún hay tiempo, recupera la alternativa).
inductive Salida | cumplir | abandonar | avisar

def recibe (w u : Int) : Bool → Bool → Salida → Int
  | _, _, .cumplir => u
  | true, _, .abandonar => 0
  | false, _, .abandonar => w
  | true, false, .avisar => 0
  | true, true, .avisar => w
  | false, _, .avisar => w

-- Regla de la dependencia: no dejar a quien depende por debajo de su alternativa.
abbrev NoDejaPeor (w u : Int) (confio aTiempo : Bool) (s : Salida) : Prop :=
  w ≤ recibe w u confio aTiempo s

-- Si confió y aún hay tiempo, avisar basta y abandonar sin avisar no. Pasado el plazo, sólo
-- cumplir. Si no confió, ninguna salida le deja peor: sin dependencia, esta regla no pide nada.
theorem cumplir_o_avisar (w u : Int) (hw : 0 < w) (hu : w ≤ u) :
    (NoDejaPeor w u true true .avisar ∧ ¬ NoDejaPeor w u true true .abandonar) ∧
    (∀ s, NoDejaPeor w u true false s ↔ s = .cumplir) ∧
    (∀ a s, NoDejaPeor w u false a s) := by
  refine ⟨⟨Int.le_refl w, fun h => ?_⟩, fun s => ?_, fun a s => ?_⟩
  · have : w ≤ 0 := h
    omega
  · cases s with
    | cumplir => exact ⟨fun _ => rfl, fun _ => hu⟩
    | abandonar =>
      exact ⟨fun h => absurd (show w ≤ 0 from h) (by omega), fun h => nomatch h⟩
    | avisar =>
      exact ⟨fun h => absurd (show w ≤ 0 from h) (by omega), fun h => nomatch h⟩
  · cases a <;> cases s
    all_goals first | exact hu | exact Int.le_refl w

-- La urgencia. Alguien actúa sin encargo para evitar al dueño una pérdida L inminente; le
-- cuesta x y sale bien en k de cada n casos. El dueño le reembolsa x salga bien o no, como en el
-- artículo 1893 del Código Civil. Frente a que nadie actuara, el dueño gana L − x si sale bien y
-- pierde x si sale mal. Con la media de la v0.22, reembolsar no le deja peor según lo que se
-- sabía si y sólo si n·x ≤ k·L. Con la garantía, que mira el peor desenlace, siempre le deja peor.
theorem la_urgencia_segun_lo_sabido (x L k n : Int) (hx : 0 < x) (hL : 0 ≤ L) :
    (0 ≤ media k n (L - x, -x) ↔ n * x ≤ k * L) ∧ garantia (L - x, -x) < 0 := by
  have e : media k n (L - x, -x) = k * L - n * x := by
    show k * (L - x) + (n - k) * -x = k * L - n * x
    rw [Int.mul_sub, Int.mul_neg, Int.sub_mul]
    omega
  refine ⟨?_, ?_⟩
  · rw [e]
    constructor <;> intro <;> omega
  · show min (L - x) (-x) < 0
    omega

end Estudio24
