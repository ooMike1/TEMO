import Estudio_v12.Reparacion
import Estudio_v11.Ejemplo

/- Estudio v0.12 · Los cuatro daños de la v0.11 (0 una molestia, 1 una restricción breve de la
   capacidad de decidir, 2 un dolor intenso pasajero y 3 la muerte) con 12 unidades de medios.
   Compensar del todo cada uno de los tres primeros cuesta 1, 2 y 4 unidades; la muerte no
   admite compensación. -/
namespace Estudio12

open Estudio11

-- Cuántos daños de cada tipo pueden compensarse del todo: 12, 6, 3 y 0.
abbrev capEj (d : Fin 4) : Nat := if d = 0 then 12 else if d = 1 then 6 else if d = 2 then 3 else 0

-- Igual, salvo que la restricción breve no puede compensarse con otros bienes.
abbrev capAut (d : Fin 4) : Nat := if d = 1 then 0 else capEj d

-- Frente a una muerte, la compensación impide sumar exactamente hasta 12 molestias, 6
-- restricciones breves o 3 dolores intensos. Si la restricción breve no admite compensación,
-- con la gravedad completa ningún régimen cumple las cuatro premisas; sin comparar el dolor
-- intenso con la restricción breve, sí.
theorem el_ejemplo_con_medios :
    (∀ m, 2 ≤ m →
      ((∀ peor : Nat × Fin 4 → Nat × Fin 4 → Prop, Transitiva peor → Numero peor →
        Gravedad graveTotal peor → Compensacion capEj peor → ¬ peor (m, 0) (1, 3)) ↔ m ≤ 12) ∧
      ((∀ peor : Nat × Fin 4 → Nat × Fin 4 → Prop, Transitiva peor → Numero peor →
        Gravedad graveTotal peor → Compensacion capEj peor → ¬ peor (m, 1) (1, 3)) ↔ m ≤ 6) ∧
      ((∀ peor : Nat × Fin 4 → Nat × Fin 4 → Prop, Transitiva peor → Numero peor →
        Gravedad graveTotal peor → Compensacion capEj peor → ¬ peor (m, 2) (1, 3)) ↔ m ≤ 3)) ∧
    (¬ ∃ peor : Nat × Fin 4 → Nat × Fin 4 → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad graveTotal peor ∧ Compensacion capAut peor) ∧
    ∃ peor : Nat × Fin 4 → Nat × Fin 4 → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad graveParcial peor ∧ Compensacion capAut peor := by
  have tt : ∀ a b c : Fin 4, graveTotal a b → graveTotal b c → graveTotal a c := by decide
  have tp : ∀ a b c : Fin 4, graveParcial a b → graveParcial b c → graveParcial a c := by decide
  have mt : Monotona graveTotal capEj := by decide
  have r := fun e m h => alcance_de_la_reparacion graveTotal capEj tt mt 3 e (by decide) m h
  exact ⟨fun m h => ⟨r 0 m h, r 1 m h, r 2 m h⟩,
    fun h => absurd ((alcance_de_la_compensacion _ _ tt).1 h 2 1 (by decide)) (by decide),
    (alcance_de_la_compensacion _ _ tp).2 (by decide)⟩

end Estudio12
