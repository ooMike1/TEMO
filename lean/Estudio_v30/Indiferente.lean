import Estudio_v30.Bueno
import Estudio_v10.Gravedad

-- Estudio v0.30 · Mejor que lo indiferente.
-- Chisholm y Sosa definieron en 1966 «bueno» como «mejor que algún estado indiferente». Aquí los
-- estados indiferentes se dan de antemano, y se ve si de esa definición sale «bueno es mejor».

namespace Estudio30

/-- Bueno según Chisholm y Sosa: mejor que algún estado indiferente. -/
def BuenoSobre {X : Type} (indiferente : X → Prop) (mejor : X → X → Prop) (x : X) : Prop :=
  ∃ q, indiferente q ∧ mejor x q

/-- (1) Con una medida común, si es bueno lo que es mejor que algún estado indiferente, lo bueno
es mejor que lo que no es bueno, sean cuales sean los estados indiferentes. (2) Sin medida común
entre autonomía y saber, no: si el estado indiferente es (1, 1), (2, 2) es bueno, (0, 3) no lo es
y (2, 2) no es mejor que (0, 3). -/
theorem mejor_que_lo_indiferente :
    (∀ {X : Type} (valor : X → Nat) (indiferente : X → Prop),
      BuenoEsMejor (fun (_ : Unit) => BuenoSobre indiferente fun x y => valor y < valor x)
        fun _ x y => valor y < valor x) ∧
    (BuenoSobre (· = ((1, 1) : Nat × Nat)) Estudio10.Domina (2, 2) ∧
      ¬ BuenoSobre (· = ((1, 1) : Nat × Nat)) Estudio10.Domina (0, 3) ∧
      ¬ Estudio10.Domina (2, 2) (0, 3)) :=
  ⟨fun _ _ _ _ _ ⟨q, iq, hq⟩ ny => Nat.lt_of_le_of_lt (Nat.not_lt.mp fun h => ny ⟨q, iq, h⟩) hq,
    ⟨(1, 1), rfl, by decide⟩, fun ⟨_, rfl, h⟩ => absurd h (by decide), by decide⟩

end Estudio30
