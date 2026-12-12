-- Estudio v0.28 · Las primeras premisas.
-- Si todo lo que se sabe tuviera que deducirse de algo sabido que va antes, y lo anterior no
-- retrocediera sin fin, no se sabría nada. Aristóteles concluyó que las primeras premisas se
-- conocen de otra manera. Carroll mostró que la regla de deducir no puede ser una premisa más.

namespace Estudio28

/-- (1) Si lo anterior no retrocede sin fin y todo lo sabido se deduce de algo sabido anterior,
no se sabe nada. (2) Si todo lo sabido es una primera premisa o se deduce de algo sabido
anterior, todo saber descansa en alguna primera premisa sabida. (3) Un círculo, en el que cada
cosa se deduce de la otra, evita la conclusión de (1). (4) Una cadena sin fin, también. -/
theorem las_primeras_premisas :
    (∀ {α : Type} (antes : α → α → Prop) (sabe : α → Prop), WellFounded antes →
      (∀ a, sabe a → ∃ b, antes b a ∧ sabe b) → ∀ a, ¬ sabe a) ∧
    (∀ {α : Type} (antes : α → α → Prop) (sabe primera : α → Prop), WellFounded antes →
      (∀ a, sabe a → primera a ∨ ∃ b, antes b a ∧ sabe b) →
      ∀ a, sabe a → ∃ b, primera b ∧ sabe b) ∧
    (∃ sabe : Bool → Prop, (∀ a, sabe a → ∃ b, b ≠ a ∧ sabe b) ∧ ∃ a, sabe a) ∧
    (∃ sabe : Nat → Prop, (∀ a, sabe a → ∃ b, b = a + 1 ∧ sabe b) ∧ ∃ a, sabe a) :=
  ⟨fun _ sabe bien deduce a => bien.induction (C := fun x => ¬ sabe x) a
      (fun x previo h => match deduce x h with
        | ⟨b, hb, sb⟩ => previo b hb sb),
    fun _ sabe primera bien paso a => bien.induction
      (C := fun x => sabe x → ∃ b, primera b ∧ sabe b) a
      (fun x previo h => match paso x h with
        | .inl p => ⟨x, p, h⟩
        | .inr ⟨b, hb, sb⟩ => previo b hb sb),
    ⟨fun _ => True, fun a _ => ⟨!a, by cases a <;> decide, trivial⟩, ⟨true, trivial⟩⟩,
    ⟨fun _ => True, fun a _ => ⟨a + 1, rfl, trivial⟩, ⟨0, trivial⟩⟩⟩

-- Frases de la discusión entre Aquiles y la tortuga.
inductive Frase where
  | a
  | z
  | y : Frase → Frase → Frase
  | si : Frase → Frase → Frase

-- Lo que se acepta aplicando la regla: si se acepta «si A, entonces B» y se acepta A, se acepta B.
inductive Deriva (premisas : List Frase) : Frase → Prop where
  | premisa {f : Frase} : f ∈ premisas → Deriva premisas f
  | regla {f g : Frase} : Deriva premisas (.si f g) → Deriva premisas f → Deriva premisas g

-- La tortuga acepta A y «si A, entonces Z», pero no Z. Cada vez que se le pide aceptar Z, añade
-- como premisa «si todo lo anterior, entonces Z».
def tortuga : Nat → List Frase
  | 0 => [.a, .si .a .z]
  | n + 1 => .si ((tortuga n).foldr .y .a) .z :: tortuga n

/-- Por muchas premisas que la tortuga añada, Z nunca está entre ellas; con la regla, Z se
acepta en cada paso, también en el primero. -/
theorem la_regla_no_es_premisa :
    (∀ n, Frase.z ∉ tortuga n) ∧ (∀ n, Deriva (tortuga n) .z) := by
  have noEsta : ∀ n, Frase.z ∉ tortuga n := by
    intro n
    induction n with
    | zero =>
      intro h
      cases h with
      | tail _ h =>
        cases h with
        | tail _ h => cases h
    | succ n previo =>
      intro h
      cases h with
      | tail _ h => exact previo h
  have estan : ∀ n, Frase.a ∈ tortuga n ∧ Frase.si .a .z ∈ tortuga n := by
    intro n
    induction n with
    | zero => exact ⟨.head _, .tail _ (.head _)⟩
    | succ n previo => exact ⟨.tail _ previo.1, .tail _ previo.2⟩
  exact ⟨noEsta, fun n => .regla (.premisa (estan n).2) (.premisa (estan n).1)⟩

end Estudio28
