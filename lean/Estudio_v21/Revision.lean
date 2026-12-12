import Estudio_v20.Saber

/- Estudio v0.21 · Un dato suelto. Tras una información, quien elige compara la opción que tenía, x,
   tal como ahora la ve, con la que elige con lo que ahora cree, y. Una opción está sobrestimada
   si cree que vale para su fin más de lo que vale, y subestimada si cree que vale menos. -/
namespace Estudio21
open Estudio20

-- Pasar a una opción peor que la que se tenía exige un error que siga en pie: la nueva está
-- sobrestimada o la vieja, subestimada. Los errores sobre las demás opciones no bastan.
theorem cambiar_a_peor_exige_un_error (fin : Int → Int) (ops : List Opcion) (x y : Opcion)
    (hx : x ∈ ops) (hy : Elige fin ops y) (peor : fin y.2 < fin x.2) :
    fin y.2 < fin y.1 ∨ fin x.1 < fin x.2 := by
  have := hy.2 x hx
  by_cases h : fin y.2 < fin y.1
  · exact Or.inl h
  · exact Or.inr (by omega)

-- Quien descubre que la opción elegida valía para su fin menos de lo que creía puede suponer que
-- todas sus creencias se equivocaban en lo mismo. Entonces ninguna otra pasa a parecerle mejor:
-- suponer un error común es mantener la preferencia. Y si el error es de verdad común, la opción
-- elegida es ya la mejor de verdad, así que cambiar nunca gana.
theorem el_error_comun_no_da_razon_para_cambiar (fin : Int → Int) (ops : List Opcion) (x : Opcion)
    (hx : Elige fin ops x) :
    (∀ y ∈ ops, fin y.1 - (fin x.1 - fin x.2) ≤ fin x.2) ∧
    (∀ d, (∀ o ∈ ops, fin o.1 = fin o.2 + d) → ∀ y ∈ ops, fin y.2 ≤ fin x.2) := by
  refine ⟨fun y hy => ?_, fun d comun y hy => ?_⟩
  · have := hx.2 y hy
    omega
  · have := hx.2 y hy
    have := comun y hy
    have := comun x hx.1
    omega

-- Quien quiere el bien cree que A hará 10 y B, 8, y elige A. Se entera de que A hace 5. Si B hace
-- de verdad 8, cambiar gana. Si B hace 3, porque se equivocaba en lo mismo con las dos, cambiar
-- pierde y mantener gana. Ninguna de las dos reglas gana siempre.
def errorPropio : List Opcion := [(5, 5), (8, 8)]
def errorComun : List Opcion := [(5, 5), (8, 3)]

theorem ni_cambiar_ni_mantener_ganan_siempre :
    (Elige quiereBien [(10, 5), (8, 8)] (10, 5) ∧ Elige quiereBien errorPropio (8, 8) ∧
      ∀ x ∈ errorPropio, Elige quiereBien errorPropio x → x.2 = 8) ∧
    (Elige quiereBien [(10, 5), (8, 3)] (10, 5) ∧ Elige quiereBien errorComun (8, 3) ∧
      ∀ x ∈ errorComun, Elige quiereBien errorComun x → x.2 = 3) := by
  decide

end Estudio21
