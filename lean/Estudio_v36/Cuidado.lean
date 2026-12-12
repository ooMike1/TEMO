import Estudio_v35.Acuerdo

-- Estudio v0.36 · Qué aporta el amor: cooperación estable sin fuerza y ayuda más allá del deber.
-- En la v0.35 el pacto (false, false) del dilema de esferas privadas era inestable sin vínculo
-- exigible. Aquí se muestra que el cuidado mutuo (incorporar el bien del otro como fin propio)
-- convierte (false, false) en el único equilibrio estable y concilia N3 con «no desperdiciar» sin
-- fuerza; en cambio, el cuidado unilateral deja al que cuida expuesto a la explotación.

namespace Estudio36

/-- Valoración con cuidado mutuo sobre el perfil entrometido de la v0.35: cada persona valora por
igual su propio bienestar y el de la otra. -/
def valorCuidadoMutuo (s : Bool × Bool) : Nat :=
  Estudio35.valorEntrometido true s + Estudio35.valorEntrometido false s

/-- Preferencias estrictas bajo cuidado mutuo. -/
abbrev prefCuidadoMutuo (_ : Bool) (x y : Bool × Bool) : Prop :=
  valorCuidadoMutuo y < valorCuidadoMutuo x

/-- Preferencias bajo cuidado unilateral: Ana (`true`) cuida de Bruno y valora ambos bienestares,
mientras Bruno (`false`) mantiene sus preferencias entrometidas de la v0.35. -/
abbrev prefCuidadoUnilateral : Bool → (Bool × Bool) → (Bool × Bool) → Prop
  | true,  x, y => valorCuidadoMutuo y < valorCuidadoMutuo x
  | false, x, y => Estudio35.prefEntrometido false x y

/-- (1) Con cuidado mutuo, `(false, false)` es el único equilibrio de Nash, es óptimo de Pareto y
queda sin superar en `Estudio35.mejorMinimo`: disuelve el choque de Sen de la v0.35 y estabiliza el
acuerdo sin fuerza ni castigo. (2) Con cuidado unilateral (sólo Ana cuida de Bruno), el único
equilibrio es `(false, true)`, donde Bruno obtiene su máximo propio (`3`) y Ana su mínimo propio
(`0`): el cuidado sin reciprocidad ni límites queda expuesto a la explotación. (3) Ayuda más allá
del deber (v0.22): ante cualquier coste propio `c > 0` menor que la ganancia ajena `g`, ayudar
empeora el pago propio (así que «no desperdiciar» no obliga), pero quien ama al beneficiario
prefiere estrictamente ayudar. -/
theorem alcance_del_cuidado :
    (Estudio35.Equilibrio prefCuidadoMutuo (false, false) ∧
      (∀ s, Estudio35.Equilibrio prefCuidadoMutuo s → s = (false, false)) ∧
      Estudio35.OptimoPareto prefCuidadoMutuo (false, false) ∧
      Estudio32.MejorConocido (fun _ => True) (Estudio35.mejorMinimo prefCuidadoMutuo) (false, false)) ∧
    (Estudio35.Equilibrio prefCuidadoUnilateral (false, true) ∧
      (∀ s, Estudio35.Equilibrio prefCuidadoUnilateral s → s = (false, true)) ∧
      Estudio35.valorEntrometido false (false, true) = 3 ∧
      Estudio35.valorEntrometido true (false, true) = 0) ∧
    (∀ (base c g : Nat), 0 < c → c < g →
      base < base + c ∧ base + c < base + g) := by
  have eqFF : Estudio35.Equilibrio prefCuidadoMutuo (false, false) :=
    ⟨fun a' => by cases a' <;> decide, fun b' => by cases b' <;> decide⟩
  have unicoFF : ∀ s, Estudio35.Equilibrio prefCuidadoMutuo s → s = (false, false) := by
    rintro ⟨a, b⟩ ⟨hA, hB⟩
    cases a <;> cases b
    · rfl
    · exact absurd (by decide : prefCuidadoMutuo false (false, false) (false, true)) (hB false)
    · exact absurd (by decide : prefCuidadoMutuo true (false, false) (true, false)) (hA false)
    · exact absurd (by decide : prefCuidadoMutuo true (false, true) (true, true)) (hA false)
  have parFF : Estudio35.OptimoPareto prefCuidadoMutuo (false, false) := by
    rintro ⟨a, b⟩ hall
    cases a <;> cases b <;> exact absurd (hall true) (by decide)
  have nsFF : Estudio32.MejorConocido (fun _ => True)
      (Estudio35.mejorMinimo prefCuidadoMutuo) (false, false) := by
    refine ⟨trivial, fun y _ h => ?_⟩
    rcases y with ⟨a, b⟩
    rcases h with hall | ⟨_, hA⟩ | ⟨_, hB⟩
    · exact parFF (a, b) hall
    · cases a <;> cases b <;> exact absurd hA (by decide)
    · cases a <;> cases b <;> exact absurd hB (by decide)
  have eqFT : Estudio35.Equilibrio prefCuidadoUnilateral (false, true) :=
    ⟨fun a' => by cases a' <;> decide, fun b' => by cases b' <;> decide⟩
  have unicoFT : ∀ s, Estudio35.Equilibrio prefCuidadoUnilateral s → s = (false, true) := by
    rintro ⟨a, b⟩ ⟨hA, hB⟩
    cases a <;> cases b
    · exact absurd (by decide : prefCuidadoUnilateral false (false, true) (false, false)) (hB true)
    · rfl
    · exact absurd (by decide : prefCuidadoUnilateral true (false, false) (true, false)) (hA false)
    · exact absurd (by decide : prefCuidadoUnilateral true (false, true) (true, true)) (hA false)
  exact ⟨⟨eqFF, unicoFF, parFF, nsFF⟩, ⟨eqFT, unicoFT, rfl, rfl⟩,
    fun base c g hc hcg => ⟨Nat.lt_add_of_pos_right hc, Nat.add_lt_add_left hcg base⟩⟩

end Estudio36
