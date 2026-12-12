import Estudio_v19.Poblacion
import Estudio_v20.Saber

/- Estudio v0.20 · La verdad, la mentira y el silencio. Quien habla cambia lo que cree quien
   escucha. Decir la verdad es hacerle creer el efecto real de cada opción; callar, dejarle lo
   que ya creía; mentir, hacerle creer otra cosa. -/
namespace Estudio20
open Estudio19

-- Una mentira: hacer creer que la opción de efecto real t tendrá el efecto a, y las demás, b.
def mentira (a b t : Int) (reales : List Int) : List Opcion :=
  reales.map fun r => (if r = t then a else b, r)

-- Si el fin de quien escucha distingue dos efectos, para cada opción hay una mentira con la que
-- la elige, y sólo a ella: mentir es decidir por el otro. Con toda la verdad, en cambio, nunca
-- acaba en algo peor para su propio fin que aquello a lo que una mentira le llevaría.
theorem la_mentira_decide_por_el_otro (fin : Int → Int) (a b : Int) (h : fin b < fin a)
    (reales : List Int) (t : Int) (ht : t ∈ reales) :
    Elige fin (mentira a b t reales) (a, t) ∧
    (∀ x, Elige fin (mentira a b t reales) x → x.2 = t) ∧
    (∀ x, Elige fin (verdad (mentira a b t reales)) x → fin t ≤ fin x.2) := by
  have objetivo : (a, t) ∈ mentira a b t reales := List.mem_map.mpr ⟨t, ht, by simp⟩
  refine ⟨⟨objetivo, fun y hy => ?_⟩, fun x ⟨hx, hmax⟩ => ?_, fun x hx =>
    el_saber_sirve_a_quien_lo_tiene.1 fin _ x hx (a, t) objetivo⟩
  · obtain ⟨r, _, rfl⟩ := List.mem_map.mp hy
    by_cases e : r = t
    · simp [e]
    · simp only [e, if_false]; exact Int.le_of_lt h
  · obtain ⟨r, _, rfl⟩ := List.mem_map.mp hx
    have := hmax (a, t) objetivo
    by_cases e : r = t
    · exact e
    · simp only [e, if_false] at this; omega

-- El agresor quiere dañar a la víctima. Si la busca en casa, la encuentra (−10); si la busca en
-- el mercado, no (0). Con la mentira cree que está en el mercado; con el silencio no sabe dónde
-- está. Dicha a quien quiere dañar, la verdad lleva al daño y la mentira lo evita. Frente a la
-- verdad, la mentira es mejor para la víctima y no peor para nadie: lo que pierde el agresor es
-- la ocasión de dañar, no su nivel de vida, que el modelo fija en 0.
def conMentira : List Opcion := mentira (-10) 0 0 [-10, 0]
def conSilencio : List Opcion := [(-5, -10), (-5, 0)]

theorem la_verdad_al_agresor :
    (∀ x ∈ verdad conMentira, Elige quiereDanar (verdad conMentira) x → x.2 = -10) ∧
    (∀ x ∈ conMentira, Elige quiereDanar conMentira x → x.2 = 0) ∧
    (Elige quiereDanar conSilencio (-5, -10) ∧ Elige quiereDanar conSilencio (-5, 0)) ∧
    (∀ x ∈ verdad conMentira, Elige quiereDanar (verdad conMentira) x →
      ∀ y ∈ conMentira, Elige quiereDanar conMentira y → Personal [(x.2, y.2), (0, 0)] []) :=
  ⟨by decide, by decide, by decide, by decide⟩

end Estudio20
