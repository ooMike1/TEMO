/- Estudio v0.22 · No desperdiciar. Cada opción da un nivel a quien elige y otro a una persona
   distinta. La regla de no desperdiciar prohíbe una opción si otra disponible no es peor para
   nadie y es mejor para alguien: es la comparación de la vía personal de la v0.19 convertida en
   deber. -/
namespace Estudio22

abbrev Domina (y x : Int × Int) : Prop := x.1 ≤ y.1 ∧ x.2 ≤ y.2 ∧ (x.1 < y.1 ∨ x.2 < y.2)

abbrev Permitida (ops : List (Int × Int)) (x : Int × Int) : Prop :=
  x ∈ ops ∧ ∀ y ∈ ops, ¬ Domina y x

abbrev suma : Int × Int → Int := fun o => o.1 + o.2

-- En toda lista no vacía hay una opción que ninguna otra supera según f.
theorem hay_maximo (f : Int × Int → Int) (ops : List (Int × Int)) (h : ops ≠ []) :
    ∃ x ∈ ops, ∀ y ∈ ops, f y ≤ f x := by
  induction ops with
  | nil => exact absurd rfl h
  | cons a resto ih =>
    cases resto with
    | nil =>
      refine ⟨a, List.mem_cons_self .., fun y hy => ?_⟩
      rcases List.mem_cons.mp hy with rfl | hy
      · exact Int.le_refl _
      · nomatch hy
    | cons b r =>
      obtain ⟨m, hm, max⟩ := ih (List.cons_ne_nil b r)
      by_cases c : f m ≤ f a
      · refine ⟨a, List.mem_cons_self .., fun y hy => ?_⟩
        rcases List.mem_cons.mp hy with rfl | hy
        · exact Int.le_refl _
        · exact Int.le_trans (max y hy) c
      · refine ⟨m, List.mem_cons_of_mem _ hm, fun y hy => ?_⟩
        rcases List.mem_cons.mp hy with rfl | hy
        · omega
        · exact max y hy

-- Lo que más suma nunca desperdicia, así que la regla siempre puede cumplirse.
theorem siempre_se_puede_no_desperdiciar :
    (∀ ops x, x ∈ ops → (∀ y ∈ ops, suma y ≤ suma x) → Permitida ops x) ∧
    (∀ ops, ops ≠ [] → ∃ x, Permitida ops x) := by
  have maxima : ∀ ops x, x ∈ ops → (∀ y ∈ ops, suma y ≤ suma x) → Permitida ops x := by
    intro ops x hx max
    refine ⟨hx, fun y hy ⟨h1, h2, h3⟩ => ?_⟩
    have : y.1 + y.2 ≤ x.1 + x.2 := max y hy
    rcases h3 with h3 | h3 <;> omega
  refine ⟨maxima, fun ops h => ?_⟩
  obtain ⟨x, hx, max⟩ := hay_maximo suma ops h
  exact ⟨x, maxima ops x hx max⟩

end Estudio22
