import Estudio_v23.Revelado
import Estudio_v22.Suma
import Estudio_v22.Mineros

/- Estudio v0.23 · Lo que se lee en las reglas de la v0.22. -/
namespace Estudio23
open Estudio22

-- Maximizar una valoración entera da un deber coherente, y el único «mejor» que se lee en él es
-- la propia valoración.
theorem maximizar_es_coherente {O : Type} (f : O → Int) :
    Cumplible (mejores fun x y : O => f y ≤ f x) ∧ Alfa (mejores fun x y : O => f y ≤ f x) ∧
    Beta (mejores fun x y : O => f y ≤ f x) ∧
    ∀ R, Explica R (mejores fun x y : O => f y ≤ f x) → ∀ x y, R x y ↔ f y ≤ f x := by
  obtain ⟨-, c, a, b, rev⟩ := lo_debido_sale_de_lo_mejor (fun x y : O => f y ≤ f x)
    (fun _ _ _ h1 h2 => Int.le_trans h2 h1) (fun x y => Int.le_total (f y) (f x))
  exact ⟨c, a, b, fun R e x y => (el_mejor_es_el_revelado _ c R e x y).trans (rev x y)⟩

-- La suma y lo que se garantiza, de la v0.22, son coherentes, y lo que se lee en ellas es la suma
-- y lo que se garantiza.
theorem la_suma_y_la_garantia_se_leen :
    (Alfa DebidaSuma ∧ Beta DebidaSuma ∧
      ∀ R, Explica R DebidaSuma → ∀ x y, R x y ↔ suma y ≤ suma x) ∧
    (Alfa (Mejor garantia) ∧ Beta (Mejor garantia) ∧
      ∀ R, Explica R (Mejor garantia) → ∀ x y, R x y ↔ garantia y ≤ garantia x) :=
  let ⟨_, a, b, u⟩ := maximizar_es_coherente suma
  let ⟨_, a', b', u'⟩ := maximizar_es_coherente garantia
  ⟨⟨a, b, u⟩, ⟨a', b', u'⟩⟩

-- No desperdiciar cumple alfa y gamma, y no beta. Sólo lo explica un «mejor» que no es transitivo:
-- «y no supera a x». Con él, (1, 0) vale tanto como (0, 5) y (0, 5) tanto como (2, 0), pero
-- (2, 0) supera a (1, 0).
theorem no_desperdiciar_a_medias :
    Alfa Permitida ∧ Gamma Permitida ∧ ¬ Beta Permitida ∧
    ¬ (∃ R, Transitiva R ∧ Explica R Permitida) ∧
    (∀ R, Explica R Permitida → ∀ x y, R x y ↔ ¬ Domina y x) ∧
    ¬ Domina (0, 5) (1, 0) ∧ ¬ Domina (2, 0) (0, 5) ∧ Domina (2, 0) (1, 0) := by
  have d : Dentro Permitida := fun _ _ h => h.1
  have c : Cumplible Permitida := siempre_se_puede_no_desperdiciar.2
  have e₀ : Explica (fun x y => ¬ Domina y x) Permitida := fun _ _ => Iff.rfl
  obtain ⟨a, g⟩ := (hay_mejor_si_alfa_y_gamma Permitida d).1 ⟨_, e₀⟩
  have nb : ¬ Beta Permitida := fun b => absurd
    (b [(1, 0), (0, 5)] [(1, 0), (0, 5), (2, 0)] (0, 5) (1, 0) (by decide) (by decide) (by decide)
      (by decide)) (by decide)
  refine ⟨a, g, nb, fun h => nb ((lo_mejor_sale_de_lo_debido Permitida d c).1.1 h).2,
    fun R e x y => (el_mejor_es_el_revelado _ c R e x y).trans
      (el_mejor_es_el_revelado _ c _ e₀ x y).symm, by decide, by decide, by decide⟩

-- Sin saber. Dos «mejores» coinciden en los actos de los mineros si ordenan igual cada par.
abbrev Coinciden (R S : Acto → Acto → Prop) : Prop :=
  ∀ x ∈ mineros, ∀ y ∈ mineros, (R x y ↔ S x y)

-- Lo que se lee en el deber de elegir lo que más se garantiza no coincide con lo mejor si están en
-- A ni con lo mejor si están en B. Lo que se lee en el de elegir lo que más vale en la media
-- coincide con lo mejor si están en A si y sólo si la probabilidad de A pasa de 9/10, y con lo
-- mejor si están en B si y sólo si no llega a 1/10.
theorem lo_que_se_lee_sin_saber :
    ¬ Coinciden (fun x y => garantia y ≤ garantia x) (fun x y => y.1 ≤ x.1) ∧
    ¬ Coinciden (fun x y => garantia y ≤ garantia x) (fun x y => y.2 ≤ x.2) ∧
    ∀ k n : Int, 0 < n →
      (Coinciden (fun x y => media k n y ≤ media k n x) (fun x y => y.1 ≤ x.1) ↔ 9 * n < 10 * k) ∧
      (Coinciden (fun x y => media k n y ≤ media k n x) (fun x y => y.2 ≤ x.2) ↔ 10 * k < n) := by
  refine ⟨by decide, by decide, fun k n hn => ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩⟩⟩
  · have := (h ninguno (by decide) tapaA (by decide)).1
    dsimp only [media, tapaA, ninguno] at this
    by_cases c : 9 * n < 10 * k
    · exact c
    · exact absurd (this (by omega)) (by decide)
  · intro x hx y hy
    simp only [mineros, List.mem_cons, List.not_mem_nil, or_false] at hx hy
    rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;>
      dsimp only [media, tapaA, tapaB, ninguno] <;> exact ⟨fun _ => by omega, fun _ => by omega⟩
  · have := (h ninguno (by decide) tapaB (by decide)).1
    dsimp only [media, tapaB, ninguno] at this
    by_cases c : 10 * k < n
    · exact c
    · exact absurd (this (by omega)) (by decide)
  · intro x hx y hy
    simp only [mineros, List.mem_cons, List.not_mem_nil, or_false] at hx hy
    rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;>
      dsimp only [media, tapaA, tapaB, ninguno] <;> exact ⟨fun _ => by omega, fun _ => by omega⟩

end Estudio23
