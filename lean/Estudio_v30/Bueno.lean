-- Estudio v0.30 · Bueno es mejor.
-- Después de la v0.29 se propuso un tercer axioma: «bueno es mejor». Aquí se lee como «lo bueno es
-- mejor que lo que no es bueno», para cada perspectiva, y se ve qué añade a los dos anteriores.

namespace Estudio30

/-- Lo bueno es mejor que lo que no es bueno, para cada perspectiva. -/
def BuenoEsMejor {P X : Type} (bueno : P → X → Prop) (mejor : P → X → X → Prop) : Prop :=
  ∀ p x y, bueno p x → ¬ bueno p y → mejor p x y

/-- (1) Si algo es bueno para todos y otra cosa no lo es para nadie, la primera es mejor para
todos. (2) Si «mejor» no puede ir en los dos sentidos, nada que no sea bueno es mejor que algo
bueno. (3) Los dos axiomas de la v0.29 y «bueno es mejor» pueden cumplirse sin que nada sea
bueno: conocer la verdad es mejor que ignorarla, para todos, sin que sea bueno. -/
theorem bueno_es_mejor :
    (∀ {P X : Type} (bueno : P → X → Prop) (mejor : P → X → X → Prop) (x y : X),
      BuenoEsMejor bueno mejor → (∀ p, bueno p x) → (∀ p, ¬ bueno p y) → ∀ p, mejor p x y) ∧
    (∀ {P X : Type} (bueno : P → X → Prop) (mejor : P → X → X → Prop),
      BuenoEsMejor bueno mejor → (∀ p x y, mejor p x y → ¬ mejor p y x) →
      ∀ p x y, bueno p x → ¬ bueno p y → ¬ mejor p y x) ∧
    (∃ (P S X : Type) (V : P → S → Prop) (bueno : P → X → Prop) (mejor : P → X → X → Prop)
      (conoce ignora : S → X),
      (∃ s, ∀ p, V p s) ∧ (∀ s, (∀ p, V p s) → ∀ p, mejor p (conoce s) (ignora s)) ∧
      BuenoEsMejor bueno mejor ∧ ¬ ∃ p x, bueno p x) :=
  ⟨fun _ _ x y bem bx ny p => bem p x y (bx p) (ny p),
    fun _ _ bem asim p x y bx ny m => asim p x y (bem p x y bx ny) m,
    ⟨Unit, Unit, Bool, fun _ _ => True, fun _ _ => False, fun _ x y => x = true ∧ y = false,
      fun _ => true, fun _ => false, ⟨(), fun _ => trivial⟩, fun _ _ _ => ⟨rfl, rfl⟩,
      fun _ _ _ h => False.elim h, fun ⟨_, _, h⟩ => h⟩⟩

end Estudio30
