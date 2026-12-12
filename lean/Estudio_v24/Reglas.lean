import Estudio_v21.Compromiso
import Estudio_v22.Suma

/- Estudio v0.24 · ¿Obliga la confianza? Quien confía adelanta x a otro: dinero, trabajo o un bien.
   Quien lo recibe gana v con ello y después devuelve r. Frente a no haber confiado, quien recibe
   queda en v − r y quien confió, en r − x. Cada devolución es una opción de quien recibe: da
   v − r a quien elige y r − x al otro, como las opciones de la v0.22. -/
namespace Estudio24
open Estudio19 Estudio21 Estudio22

abbrev devolver (x v r : Int) : Int × Int := (v - r, r - x)

-- Todas las devoluciones suman lo mismo, así que ni la suma ni la regla de no desperdiciar
-- distinguen entre devolver y quedárselo. La vía personal aprueba haber confiado con la
-- devolución r si y sólo si r cubre lo adelantado, no pasa de lo ganado y lo ganado supera lo
-- adelantado: es la promesa rota pagando de la v0.21 con otros nombres. La suma lo aprueba si lo
-- ganado supera lo adelantado, se devuelva lo que se devuelva.
theorem las_reglas_no_ven_la_devolucion (x v : Int) (hx : 0 ≤ x) (hv : 0 < v)
    (ops : List (Int × Int)) (h : ∀ o ∈ ops, ∃ r, o = devolver x v r) :
    (∀ o ∈ ops, Permitida ops o ∧ DebidaSuma ops o) ∧
    (∀ r, Personal (romper v x r) [] ↔ x ≤ r ∧ r ≤ v ∧ x < v) ∧
    (∀ r, SumaSube (romper v x r) [] ↔ x < v) := by
  have fija : ∀ o ∈ ops, o.1 + o.2 = v - x := by
    intro o ho
    obtain ⟨r, rfl⟩ := h o ho
    show (v - r) + (r - x) = v - x
    omega
  refine ⟨fun o ho => ⟨⟨ho, fun y hy d => ?_⟩, ⟨ho, fun y hy => ?_⟩⟩,
    (romper_pagando v x hv hx).1, (romper_pagando v x hv hx).2.2.2⟩
  · have a := fija o ho
    have b := fija y hy
    obtain ⟨d1, d2, d3⟩ := d
    omega
  · have a := fija o ho
    have b := fija y hy
    show y.1 + y.2 ≤ o.1 + o.2
    omega

end Estudio24
