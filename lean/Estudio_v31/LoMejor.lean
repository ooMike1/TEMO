import Estudio_v30.Bueno

-- Estudio v0.31 · Lo mejor es bueno.
-- Después de la v0.30 se preguntó si «lo mejor es bueno» sería un buen axioma. Aquí se leen tres
-- versiones: todo lo que es mejor que algo, lo mejor de cada menú y lo mejor de todo.

namespace Estudio31

/-- Todo lo que es mejor que algo es bueno. -/
def MejorEsBueno {X : Type} (bueno : X → Prop) (mejor : X → X → Prop) : Prop :=
  ∀ x y, mejor x y → bueno x

/-- Lo mejor de cada menú admitido es bueno: lo que, en el menú, es mejor que todo lo demás. -/
def LoMejorDelMenu {X : Type} (menus : List X → Prop) (bueno : X → Prop)
    (mejor : X → X → Prop) : Prop :=
  ∀ menu, menus menu → ∀ m ∈ menu, (∀ y ∈ menu, y ≠ m → mejor m y) → bueno m

/-- (1) Si todo lo que es mejor que algo es bueno, los dos axiomas de la v0.29 dan algo bueno para
todos: conocer la verdad. (2) Pero entonces no hay males menores: nada que no sea bueno es mejor
que algo. (3) Con «bueno es mejor» y algo que no sea bueno, «bueno» pasa a significar «mejor que
algo». (4) Si lo mejor de cada menú es bueno y hay menús de una sola opción, todo es bueno; con
menús de dos opciones, es bueno todo lo que es mejor que otra cosa. (5) Con «bueno es mejor» y
asimetría, si algo es bueno, no puede ser que lo mejor de todo no lo sea. -/
theorem lo_mejor_es_bueno :
    (∀ {P S X : Type} (V : P → S → Prop) (bueno : P → X → Prop) (mejor : P → X → X → Prop)
      (conoce ignora : S → X), (∀ p, MejorEsBueno (bueno p) (mejor p)) →
      (∃ s, ∀ p, V p s) → (∀ s, (∀ p, V p s) → ∀ p, mejor p (conoce s) (ignora s)) →
      ∃ x, ∀ p, bueno p x) ∧
    (∀ {X : Type} (bueno : X → Prop) (mejor : X → X → Prop),
      MejorEsBueno bueno mejor → ¬ ∃ x y, mejor x y ∧ ¬ bueno x) ∧
    (∀ {X : Type} (bueno : X → Prop) (mejor : X → X → Prop),
      Estudio30.BuenoEsMejor (fun (_ : Unit) => bueno) (fun _ => mejor) →
      MejorEsBueno bueno mejor → (∃ y, ¬ bueno y) → ∀ x, bueno x ↔ ∃ y, mejor x y) ∧
    (∀ {X : Type} (menus : List X → Prop) (bueno : X → Prop) (mejor : X → X → Prop),
      LoMejorDelMenu menus bueno mejor →
      ((∀ x, menus [x]) → ∀ x, bueno x) ∧
      ((∀ x y, x ≠ y → menus [x, y]) → ∀ x y, x ≠ y → mejor x y → bueno x)) ∧
    (∀ {X : Type} (bueno : X → Prop) (mejor : X → X → Prop),
      Estudio30.BuenoEsMejor (fun (_ : Unit) => bueno) (fun _ => mejor) →
      (∀ x y, mejor x y → ¬ mejor y x) → (∃ g, bueno g) →
      ∀ m, (∀ y, y ≠ m → mejor m y) → ¬ ¬ bueno m) := by
  refine ⟨fun _ _ _ conoce _ meb ⟨s, hs⟩ ax => ⟨conoce s, fun p => meb p _ _ (ax s hs p)⟩,
    fun _ _ meb ⟨x, y, m, nb⟩ => nb (meb x y m),
    fun _ _ bem meb ⟨y, ny⟩ x => ⟨fun bx => ⟨y, bem () x y bx ny⟩, fun ⟨z, m⟩ => meb x z m⟩,
    ?_,
    fun _ _ bem asim ⟨g, bg⟩ m mejorQue nbm =>
      asim g m (bem () g m bg nbm) (mejorQue g fun e => nbm (e ▸ bg))⟩
  intro X menus bueno mejor lmm
  refine ⟨fun uno x => lmm [x] (uno x) x (.head _) fun y hy nyx => ?_,
    fun dos x y nxy m => lmm [x, y] (dos x y nxy) x (.head _) fun z hz nzx => ?_⟩
  · cases hy with
    | head => exact absurd rfl nyx
    | tail _ h => nomatch h
  · cases hz with
    | head => exact absurd rfl nzx
    | tail _ h =>
      cases h with
      | head => exact m
      | tail _ h => nomatch h

end Estudio31
