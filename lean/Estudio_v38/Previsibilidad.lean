-- Estudio v0.38 · Previsibilidad, suerte moral (Nagel / Williams) y separación de culpa y reparación.
-- Si la evaluación moral depende sólo de lo que el agente controla y puede prever (principio de
-- control), mientras la reparación depende del daño efectivo ocurrido, una sola vara no puede
-- cumplir ambas condiciones a la vez. Desdoblar culpa y deber de reparar resuelve la paradoja de
-- la suerte moral sin contradicción.

namespace Estudio38

/-- Episodio de acción: `previsible` mide cuánto podía prever o buscaba el agente dañar
(0 = imprevisible, 1 = descuido, 2 = imprudencia grave, 3 = daño buscado), y `dano` mide el daño
efectivo ocurrido (por ejemplo, según el azar). -/
structure Episodio where
  previsible : Nat
  dano : Nat

/-- Principio de control (Nagel 1979; Williams 1976): dos episodios con exactamente la misma
previsibilidad y control reciben la misma evaluación, pase lo que pase por azar. -/
def DependeDeControl (j : Episodio → Nat) : Prop :=
  ∀ e1 e2, e1.previsible = e2.previsible → j e1 = j e2

/-- Principio de reparación efectiva: la medida coincide con el daño efectivo ocurrido. -/
def MideDanoEfectivo (j : Episodio → Nat) : Prop :=
  ∀ e, j e = e.dano

/-- Culpa (reproche moral): depende de la previsibilidad/control del agente. -/
def culpa (e : Episodio) : Nat := e.previsible

/-- Deber de reparación: depende del daño efectivo ocurrido. -/
def reparacion (e : Episodio) : Nat := e.dano

/-- Gravedad combinada para agravar o mitigar la sanción/reproche ante un mismo daño efectivo
según cuánto era previsible. -/
def reprocheAgravado (e : Episodio) : Nat := e.dano * (1 + e.previsible)

/-- (1) Paradoja de la suerte moral: ninguna función única `j : Episodio → Nat` puede cumplir a la
vez el principio de control y medir el daño efectivo. (2) Solución sin contradicción: `culpa`
cumple el principio de control y `reparacion` mide el daño efectivo. (3) Dos imprudentes iguales
(`previsible = 2`), uno con mala suerte (`dano = 5`) y otro sin daño (`dano = 0`), tienen la misma
culpa pero distinto deber de reparación; y en un accidente imprevisible (`previsible = 0`,
`dano = 5`), la culpa es nula aunque exista un daño objetivo real. (4) A igual daño efectivo
positivo `d > 0`, aumentar la previsibilidad (`p1 < p2`) agrava estrictamente `reprocheAgravado`. -/
theorem culpa_y_reparacion :
    (¬ ∃ j, DependeDeControl j ∧ MideDanoEfectivo j) ∧
    (DependeDeControl culpa ∧ MideDanoEfectivo reparacion) ∧
    (let imprudenteConDano : Episodio := ⟨2, 5⟩;
      let imprudenteSinDano : Episodio := ⟨2, 0⟩;
      let accidente : Episodio := ⟨0, 5⟩;
      culpa imprudenteConDano = culpa imprudenteSinDano ∧
      reparacion imprudenteSinDano < reparacion imprudenteConDano ∧
      culpa accidente = 0 ∧ 0 < reparacion accidente) ∧
    (∀ (d p1 p2 : Nat), 0 < d → p1 < p2 →
      reprocheAgravado ⟨p1, d⟩ < reprocheAgravado ⟨p2, d⟩) := by
  refine ⟨fun ⟨j, hc, hd⟩ => ?_,
    ⟨fun _ _ h => h, fun _ => rfl⟩,
    ⟨rfl, by decide, rfl, by decide⟩,
    fun d p1 p2 hd hp => ?_⟩
  · have h1 : j ⟨2, 5⟩ = j ⟨2, 0⟩ := hc ⟨2, 5⟩ ⟨2, 0⟩ rfl
    rw [hd ⟨2, 5⟩, hd ⟨2, 0⟩] at h1
    exact nomatch h1
  · unfold reprocheAgravado
    exact Nat.mul_lt_mul_of_pos_left (Nat.add_lt_add_left hp 1) hd

end Estudio38
