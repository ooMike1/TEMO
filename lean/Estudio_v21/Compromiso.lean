import Estudio_v19.Poblacion

/- Estudio v0.21 · Un compromiso. Quien prometió algo a otro descubre una opción mejor para él:
   romper la promesa le da g más que cumplirla, y quita l a quien confió en ella. Puede pagarle
   una compensación c. Cumplir deja a los dos en 0; romper, en g − c y c − l. Se evalúa con la vía
   personal y con la suma de la v0.19. -/
namespace Estudio21
open Estudio19

def romper (g l c : Int) : Existentes := [(0, g - c), (0, c - l)]

-- La vía personal aprueba romper la promesa si la compensación cubre el daño de quien confió y
-- no supera la ganancia, y alguno de los dos gana: hace falta que la ganancia supere al daño. Sin
-- compensación, sólo si quien confió no pierde nada. La suma aprueba romper si la ganancia
-- supera al daño, pague o no.
theorem romper_pagando (g l : Int) (hg : 0 < g) (hl : 0 ≤ l) :
    (∀ c, Personal (romper g l c) [] ↔ l ≤ c ∧ c ≤ g ∧ l < g) ∧
    (Personal (romper g l 0) [] ↔ l = 0) ∧
    ((∃ c, Personal (romper g l c) []) ↔ l < g) ∧
    (∀ c, SumaSube (romper g l c) [] ↔ l < g) := by
  have personal : ∀ c, Personal (romper g l c) [] ↔ l ≤ c ∧ c ≤ g ∧ l < g := by
    intro c
    constructor
    · intro ⟨nadie, ⟨p, hp, gana⟩, _⟩
      have h1 : (0 : Int) ≤ g - c := nadie (0, g - c) (List.mem_cons_self ..)
      have h2 : (0 : Int) ≤ c - l := nadie (0, c - l) (List.mem_cons_of_mem _ (List.mem_cons_self ..))
      refine ⟨by omega, by omega, ?_⟩
      simp only [romper, List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl
      · simp only at gana; omega
      · simp only at gana; omega
    · intro ⟨h1, h2, h3⟩
      refine ⟨fun p hp => ?_, ?_, fun _ m => nomatch m⟩
      · simp only [romper, List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl
        · show (0 : Int) ≤ g - c; omega
        · show (0 : Int) ≤ c - l; omega
      · by_cases lt : c < g
        · exact ⟨(0, g - c), List.mem_cons_self .., show (0 : Int) < g - c by omega⟩
        · exact ⟨(0, c - l), List.mem_cons_of_mem _ (List.mem_cons_self ..),
            show (0 : Int) < c - l by omega⟩
  refine ⟨personal, ?_, ?_, fun c => ?_⟩
  · constructor
    · intro h
      exact Int.le_antisymm ((personal 0).mp h).1 hl
    · intro h
      exact (personal 0).mpr ⟨by omega, by omega, by omega⟩
  · constructor
    · intro ⟨c, h⟩
      exact ((personal c).mp h).2.2
    · intro h
      exact ⟨l, (personal l).mpr ⟨Int.le_refl l, by omega, h⟩⟩
  · show antes _ < despues _ + llegan [] ↔ _
    simp only [romper, antes, despues, llegan]
    exact ⟨fun _ => by omega, fun _ => by omega⟩

end Estudio21
