-- Estudio v0.27 · El mal.
-- Mackie sostuvo que un Dios todopoderoso y del todo bueno no puede convivir con el mal.
-- Plantinga respondió que sí puede si Dios no puede hacer que criaturas libres elijan siempre
-- el bien. Aquí Dios hace real uno de los mundos a su alcance, y es bueno si ninguno de los
-- mundos a su alcance vale más que el real.

namespace Estudio27

def Bueno {W : Type} (alcance : W → Prop) (valor : W → Nat) (real : W) : Prop :=
  alcance real ∧ ∀ w, alcance w → valor w ≤ valor real

-- Tres mundos: sin criaturas libres, con criaturas libres que siempre eligen el bien y con
-- criaturas libres que a veces eligen el mal.
inductive Mundo where
  | sinLibres
  | libresSinMal
  | libresConMal

def malEn : Mundo → Prop
  | .libresConMal => True
  | _ => False

def valorDe : Mundo → Nat
  | .sinLibres => 1
  | .libresSinMal => 3
  | .libresConMal => 2

-- Plantinga: Dios no puede hacer real el mundo en que todos eligen libremente el bien.
def alcanceDe : Mundo → Prop
  | .libresSinMal => False
  | _ => True

-- (1) Mackie: si está al alcance de Dios un mundo sin mal que vale más que cualquier mundo con
-- mal, un Dios bueno no hace real un mundo con mal. (2) Plantinga: un modelo en que Dios es
-- bueno y hay mal. El mundo sin mal que valdría más existe, pero no está a su alcance, y el
-- mundo sin mal que sí lo está vale menos que el real. (3) Con un alcance sin límites, un Dios
-- bueno haría real el mundo sin mal, y no el mundo con mal.
theorem el_problema_del_mal :
    (∀ {W : Type} (alcance : W → Prop) (valor : W → Nat) (mal : W → Prop) (real : W),
      Bueno alcance valor real →
      (∃ w, alcance w ∧ ¬ mal w ∧ ∀ v, mal v → valor v < valor w) → ¬ mal real) ∧
    (Bueno alcanceDe valorDe .libresConMal ∧ malEn .libresConMal ∧
      (¬ malEn .libresSinMal ∧ (∀ v, malEn v → valorDe v < valorDe .libresSinMal) ∧
        ¬ alcanceDe .libresSinMal) ∧
      (alcanceDe .sinLibres ∧ ¬ malEn .sinLibres ∧ valorDe .sinLibres < valorDe .libresConMal)) ∧
    (Bueno (fun _ => True) valorDe .libresSinMal ∧
      ¬ Bueno (fun _ => True) valorDe .libresConMal) := by
  refine ⟨fun _ _ _ real ⟨_, mejor⟩ ⟨w, hw, _, supera⟩ hmal =>
      Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (supera real hmal) (mejor w hw)),
    ⟨⟨trivial, fun w h => ?_⟩, trivial, ⟨fun h => h, fun v h => ?_, fun h => h⟩,
      ⟨trivial, fun h => h, by decide⟩⟩,
    ⟨⟨trivial, fun w _ => ?_⟩, fun ⟨_, mejor⟩ => absurd (mejor .libresSinMal trivial) (by decide)⟩⟩
  · cases w
    · decide
    · exact False.elim h
    · decide
  · cases v
    · exact False.elim h
    · exact False.elim h
    · decide
  · cases w <;> decide

end Estudio27
