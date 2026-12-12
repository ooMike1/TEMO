-- Estudio v0.28 · Del bien a la moral.
-- En la revisión se preguntó si del axioma de que el bien es objetivo se desprende una moral
-- objetiva. Aquí cada perspectiva juzga qué actos son buenos, y una regla convierte lo bueno en
-- debido. Un juicio es objetivo si no cambia con quien juzga, como en la v0.4.

namespace Estudio28

def Objetivo {P A : Type} (juicio : P → A → Prop) : Prop := ∀ p q a, juicio p a ↔ juicio q a

-- La regla sólo mira qué actos son buenos.
def SoloMiraElBien {P A : Type} (regla : P → (A → Prop) → A → Prop) : Prop :=
  ∀ p F G, (∀ a, F a ↔ G a) → ∀ a, regla p F a ↔ regla p G a

-- La regla es la misma para todos.
def Comun {P A : Type} (regla : P → (A → Prop) → A → Prop) : Prop :=
  ∀ p q F a, regla p F a ↔ regla q F a

def deber {P A : Type} (regla : P → (A → Prop) → A → Prop) (bien : P → A → Prop) :
    P → A → Prop :=
  fun p a => regla p (bien p) a

/-- (1) Con un bien objetivo y una regla común que sólo mira el bien, el deber es objetivo.
(2) Con un bien objetivo y una regla que cambia con quien juzga, el deber no es objetivo.
(3) Un bien objetivo sin ningún deber es coherente. (4) Un bien que no es objetivo puede dar
un deber objetivo si la regla no depende de él. -/
theorem del_bien_al_deber :
    (∀ {P A : Type} (bien : P → A → Prop) (regla : P → (A → Prop) → A → Prop),
      Objetivo bien → SoloMiraElBien regla → Comun regla → Objetivo (deber regla bien)) ∧
    (∃ (P A : Type) (bien : P → A → Prop) (regla : P → (A → Prop) → A → Prop),
      Objetivo bien ∧ (∃ a, ∀ p, bien p a) ∧ SoloMiraElBien regla ∧
      ¬ Objetivo (deber regla bien)) ∧
    (∃ (P A : Type) (bien : P → A → Prop) (regla : P → (A → Prop) → A → Prop),
      Objetivo bien ∧ (∃ a, ∀ p, bien p a) ∧ SoloMiraElBien regla ∧ Comun regla ∧
      ∀ p a, ¬ deber regla bien p a) ∧
    (∃ (P A : Type) (bien : P → A → Prop) (regla : P → (A → Prop) → A → Prop),
      ¬ Objetivo bien ∧ SoloMiraElBien regla ∧ Comun regla ∧ Objetivo (deber regla bien) ∧
      ∃ a, ∀ p, deber regla bien p a) :=
  ⟨fun bien _ objetivo mira comun p q a =>
      (mira p (bien p) (bien q) (objetivo p q) a).trans (comun p q (bien q) a),
    ⟨Bool, Unit, fun _ _ => True, fun p F a => p = true ∧ F a, fun _ _ _ => Iff.rfl,
      ⟨(), fun _ => trivial⟩,
      fun _ _ _ h a => ⟨fun ⟨e, f⟩ => ⟨e, (h a).mp f⟩, fun ⟨e, g⟩ => ⟨e, (h a).mpr g⟩⟩,
      fun h => Bool.noConfusion ((h true false ()).mp ⟨rfl, trivial⟩).1⟩,
    ⟨Unit, Unit, fun _ _ => True, fun _ _ _ => False, fun _ _ _ => Iff.rfl, ⟨(), fun _ => trivial⟩,
      fun _ _ _ _ _ => Iff.rfl, fun _ _ _ _ => Iff.rfl, fun _ _ h => h⟩,
    ⟨Bool, Unit, fun p _ => p = true, fun _ _ _ => True,
      fun h => Bool.noConfusion ((h true false ()).mp rfl), fun _ _ _ _ _ => Iff.rfl,
      fun _ _ _ _ => Iff.rfl, fun _ _ _ => Iff.rfl, ⟨(), fun _ => trivial⟩⟩⟩

end Estudio28
