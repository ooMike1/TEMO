import Estudio_v20.Saber

/- Estudio v0.21 · ¿Es irracional mantener una preferencia ante información nueva?
   Saber lo mejor y no elegirlo. Las opciones son las de la v0.20: de cada una, quien elige cree
   un efecto y tiene uno real, y su fin los puntúa. Juzgar qué es lo mejor es elegir con lo que se
   cree; mantener la preferencia es quedarse con la opción que se tenía, se sepa lo que se sepa. -/
namespace Estudio21
open Estudio20

-- Con toda la verdad, quedarse con una opción v nunca es mejor para el propio fin que lo que se
-- juzga mejor, y es peor exactamente cuando v no es de las mejores.
theorem mantener_con_toda_la_verdad (fin : Int → Int) (ops : List Opcion) (x v : Opcion)
    (hx : Elige fin (verdad ops) x) (hv : v ∈ ops) :
    fin v.2 ≤ fin x.2 ∧ (fin v.2 < fin x.2 ↔ ¬ Elige fin (verdad ops) (v.2, v.2)) := by
  have le := el_saber_sirve_a_quien_lo_tiene.1 fin ops x hx v hv
  have igual : fin x.1 = fin x.2 := by
    obtain ⟨o, _, rfl⟩ := List.mem_map.mp hx.1
    rfl
  have hvv : (v.2, v.2) ∈ verdad ops := List.mem_map.mpr ⟨v, hv, rfl⟩
  refine ⟨le, fun lt ⟨_, h⟩ => ?_, fun no => ?_⟩
  · have : fin x.1 ≤ fin v.2 := h x hx.1
    omega
  · by_cases lt : fin v.2 < fin x.2
    · exact lt
    · refine absurd ⟨hvv, fun y hy => ?_⟩ no
      have : fin y.1 ≤ fin x.1 := hx.2 y hy
      show fin y.1 ≤ fin v.2
      omega

-- Cada opción vale algo en dos aspectos, como el sueldo y la cercanía a la familia. Un fin es
-- monótono si nunca prefiere una opción a otra que no es peor en ningún aspecto.
abbrev Monotono (fin : Int × Int → Int) : Prop :=
  ∀ a b : Int × Int, a.1 ≤ b.1 → a.2 ≤ b.2 → fin a ≤ fin b

-- Quien pesa por igual los dos aspectos.
abbrev ambos : Int × Int → Int := fun o => o.1 + o.2

-- Un trabajo nuevo paga más que el que se tiene, pero está lejos de la familia.
def trabajoViejo : Int × Int := (2, 3)
def trabajoNuevo : Int × Int := (3, 0)

-- Todo fin monótono prefiere, o iguala, la otra opción si y sólo si no es peor en ningún aspecto.
-- Si es peor en alguno, el fin que sólo mira ese aspecto prefiere la vieja. Saber que el trabajo
-- nuevo paga más no obliga a quien pesa por igual el sueldo y la cercanía.
theorem solo_obliga_lo_mejor_en_todo :
    (∀ x y : Int × Int, (∀ fin, Monotono fin → fin x ≤ fin y) ↔ x.1 ≤ y.1 ∧ x.2 ≤ y.2) ∧
    (Monotono ambos ∧ trabajoViejo.1 < trabajoNuevo.1 ∧ ambos trabajoNuevo < ambos trabajoViejo) := by
  refine ⟨fun x y => ⟨fun h => ⟨h Prod.fst fun _ _ h1 _ => h1, h Prod.snd fun _ _ _ h2 => h2⟩,
    fun ⟨h1, h2⟩ _ m => m x y h1 h2⟩, fun a b h1 h2 => ?_, by decide⟩
  show a.1 + a.2 ≤ b.1 + b.2
  omega

end Estudio21
