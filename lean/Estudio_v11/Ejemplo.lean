import Estudio_v11.Clase
import Estudio_v10.Gravedad

/- Estudio v0.11 · Un ejemplo con cuatro daños: 0 una molestia, 1 una restricción breve de la
   capacidad de decidir, 2 un dolor intenso pasajero y 3 la muerte. Afectan a un bien básico
   (continuidad, autonomía o integridad) el 1 y el 3. -/
namespace Estudio11

abbrev basicoEj (d : Fin 4) : Prop := d = 1 ∨ d = 3

-- Gravedad completa: cada daño es más grave que los anteriores.
abbrev graveTotal (d e : Fin 4) : Prop := e < d

-- Gravedad parcial: igual, salvo que el dolor intenso y la restricción breve no se comparan.
abbrev graveParcial (d e : Fin 4) : Prop := e < d ∧ ¬ (d = 2 ∧ e = 1)

-- Con la gravedad completa, clasificar por el bien afectado no separa las clases y ningún
-- régimen con gravedad tiene relevancia de clase. La mayor clase separada es la muerte, y
-- la relevancia de clase se reduce entonces al par del dolor intenso y la muerte.
theorem el_bien_afectado_no_basta :
    ¬ Separadas graveTotal basicoEj ∧
    (∀ peor, Gravedad graveTotal peor → ¬ RelevanciaDeClase basicoEj peor) ∧
    (∀ d, mayorSeparada graveTotal basicoEj d ↔ d = 3) ∧
    ∀ peor, Transitiva peor → Gravedad graveTotal peor →
      (RelevanciaDeClase (mayorSeparada graveTotal basicoEj) peor ↔
        ∀ m, 0 < m → ¬ peor (m, 2) (1, 3)) := by
  have ns : ¬ Separadas graveTotal basicoEj := fun s => s 1 2 (.inl rfl) (by decide) (by decide)
  have clase : ∀ d, mayorSeparada graveTotal basicoEj d ↔ d = 3 := by decide
  have bajo : ∀ e : Fin 4, ¬ mayorSeparada graveTotal basicoEj e → e = 2 ∨ e < 2 := by decide
  refine ⟨ns, fun peor g r => ns (separacion_necesaria _ _ peor g r), clase, ?_⟩
  intro peor t g
  constructor
  · intro r m hm
    exact r 3 2 m hm ((clase 3).2 rfl) (by decide)
  · intro r d e m hm hd he
    exact relevancia_monotona graveTotal peor t g d 3 e 2 (.inl ((clase d).1 hd)) (bajo e he) r m hm

-- Si el dolor intenso y la restricción breve no se comparan, la clasificación por el bien
-- afectado separa las clases y admite un régimen con relevancia de clase. El precio: no
-- puede decirse cuál de los dos es más grave.
theorem con_gravedad_parcial :
    (∀ a b c, graveParcial a b → graveParcial b c → graveParcial a c) ∧
    Separadas graveParcial basicoEj ∧
    (∃ peor : Nat × Fin 4 → Nat × Fin 4 → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad graveParcial peor ∧ RelevanciaDeClase basicoEj peor) ∧
    ¬ graveParcial 2 1 ∧ ¬ graveParcial 1 2 := by
  have tg : ∀ a b c, graveParcial a b → graveParcial b c → graveParcial a c := by decide
  have s : Separadas graveParcial basicoEj := by decide
  exact ⟨tg, s, (alcance_de_la_clase graveParcial basicoEj tg).2 s, by decide, by decide⟩

-- Si la clase alta empieza en el nivel 4 de la escala de la v0.10 (por ejemplo, 4 una
-- postración permanente y 5 la muerte), el umbral en 3 conserva la transitividad y da a la
-- vez dos juicios de Voorhoeve: tres postraciones permanentes son peores que una muerte, y
-- una muerte es peor que cualquier número de daños de nivel 1.
theorem dos_juicios_sin_ciclo :
    Transitiva (Estudio10.umbral 3) ∧ Numero (Estudio10.umbral 3) ∧
      Gravedad (fun k j : Nat => j < k) (Estudio10.umbral 3) ∧
      Separadas (fun k j : Nat => j < k) (fun k => 4 ≤ k) ∧
      RelevanciaDeClase (fun k => 4 ≤ k) (Estudio10.umbral 3) ∧
      Estudio10.umbral 3 (3, 4) (1, 5) ∧ ∀ m, Estudio10.umbral 3 (1, 5) (m, 1) := by
  refine ⟨Estudio10.porClave_transitiva _ _, fun d m n _ h => ?_, fun n d e _ (h : e < d) => ?_,
    fun _ _ hd he h => he (Nat.le_trans hd (Nat.le_of_lt h)),
    fun d e m _ (hd : 4 ≤ d) (he : ¬ 4 ≤ e) h => ?_, ?_, fun m => ?_⟩ <;>
    simp only [Estudio10.umbral, Estudio10.porClave, true_and] at * <;> omega

end Estudio11
