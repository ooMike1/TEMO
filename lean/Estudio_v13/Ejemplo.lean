import Estudio_v13.Riesgo
import Estudio_v11.Ejemplo

/- Estudio v0.13 · Ejemplo con los cuatro daños de la v0.11. El daño menor es el dolor intenso
   pasajero (2) y la clase alta es la muerte (3). En la población hay dos actitudes ante el
   riesgo, con umbrales 10 y 1000. Si se sabe quién morirá, esa persona nunca prefiere la
   política que la deja morir: su actitud no tiene umbral. -/
namespace Estudio13

open Estudio11

-- Sin saber a quién le tocará, el Pareto antes del daño obliga a preferir A a partir de 1001
-- dolores intensos, y entonces choca con la relevancia de clase. Con una víctima conocida, calla.
theorem el_ejemplo_del_riesgo :
    (∀ m, 0 < m → ((∀ u ∈ [some 10, some 1000], porUmbral u m) ↔ 1000 < m)) ∧
    (¬ ∃ peor : Nat × Fin 4 → Nat × Fin 4 → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad graveTotal peor ∧ RelevanciaDeClase (· = 3) peor ∧
      ParetoExAnte [some 10, some 1000] porUmbral 2 3 peor) ∧
    ∃ peor : Nat × Fin 4 → Nat × Fin 4 → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad graveTotal peor ∧ RelevanciaDeClase (· = 3) peor ∧
      ParetoExAnte [some 10, some 1000, none] porUmbral 2 3 peor := by
  have tt : ∀ a b c : Fin 4, graveTotal a b → graveTotal b c → graveTotal a c := by decide
  have s : Separadas graveTotal (· = 3) := by decide
  have c : Creciente porUmbral := fun _ _ _ h ⟨T, hu, hT⟩ => ⟨T, hu, by omega⟩
  have p := fun pob =>
    pareto_ex_ante_y_clase graveTotal (· = 3) tt s 3 2 rfl (by decide) pob porUmbral c
  refine ⟨fun m hm => ?_, fun h => ?_, (p _).2 ⟨none, by simp, fun _ ⟨_, h, _⟩ => nomatch h⟩⟩
  · rw [la_mas_reacia_fija_el_numero _ m hm]
    simp only [mayorUmbral, List.foldr, Option.getD_some]
    simp
    exact ⟨fun h => Nat.lt_of_le_of_lt (Nat.le_max_right _ _) h,
      fun h => Nat.max_lt.mpr ⟨by omega, h⟩⟩
  · obtain ⟨a, ha, hn⟩ := (p _).1 h
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at ha
    rcases ha with rfl | rfl
    · exact hn 11 ⟨10, rfl, by decide⟩
    · exact hn 1001 ⟨1000, rfl, by decide⟩

end Estudio13
