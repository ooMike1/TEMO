-- Estudio v0.27 · ¿Basta pensarlo?
-- La versión modal del argumento ontológico: un ser que no puede faltar existe si es posible.
-- Y el esquema de Anselmo, que Gaunilo aplicó a una isla.

namespace Estudio27

-- Un ser que, si existe en algún mundo posible, existe en todos.
def NoPuedeFaltar {W : Type} (G : W → Prop) : Prop := ∀ w v, G w → G v

def Posible {W : Type} (F : W → Prop) : Prop := ∃ w, F w

-- (1) Si no puede faltar y es posible, existe en todos los mundos, también en el real. (2) Si
-- no puede faltar y es posible que falte, falta en todos. (3) Las dos posibilidades no caben a
-- la vez. (4) Si todo lo pensable fuera posible y se pudieran pensar las dos cosas, habría
-- contradicción. (5) Hume: si además todo lo que se piensa existente puede pensarse no
-- existente, un ser que no puede faltar no puede pensarse como posible. (6) Hay modelos de las
-- dos respuestas: en uno existe en todos los mundos y en otro en ninguno.
theorem basta_pensarlo :
    (∀ {W : Type} (G : W → Prop), NoPuedeFaltar G → Posible G → ∀ w, G w) ∧
    (∀ {W : Type} (G : W → Prop), NoPuedeFaltar G → Posible (fun w => ¬ G w) → ∀ w, ¬ G w) ∧
    (∀ {W : Type} (G : W → Prop), NoPuedeFaltar G → ¬ (Posible G ∧ Posible (fun w => ¬ G w))) ∧
    (∀ {W : Type} (G : W → Prop) (pensable : (W → Prop) → Prop), NoPuedeFaltar G →
      (∀ F, pensable F → Posible F) → pensable G → pensable (fun w => ¬ G w) → False) ∧
    (∀ {W : Type} (G : W → Prop) (pensable : (W → Prop) → Prop), NoPuedeFaltar G →
      (∀ F, pensable F → Posible F) → (pensable G → pensable (fun w => ¬ G w)) → ¬ pensable G) ∧
    (NoPuedeFaltar (fun _ : Bool => True) ∧ Posible (fun _ : Bool => True)) ∧
    (NoPuedeFaltar (fun _ : Bool => False) ∧ Posible (fun _ : Bool => ¬ False)) := by
  have dos : ∀ {W : Type} (G : W → Prop), NoPuedeFaltar G →
      ¬ (Posible G ∧ Posible (fun w => ¬ G w)) :=
    fun _ nf ⟨⟨w, hw⟩, ⟨v, hv⟩⟩ => hv (nf w v hw)
  have cuatro : ∀ {W : Type} (G : W → Prop) (pensable : (W → Prop) → Prop), NoPuedeFaltar G →
      (∀ F, pensable F → Posible F) → pensable G → pensable (fun w => ¬ G w) → False :=
    fun G _ nf todo pG pN => dos G nf ⟨todo G pG, todo _ pN⟩
  exact ⟨fun _ nf ⟨w, hw⟩ v => nf w v hw, fun _ nf ⟨w, hw⟩ v hv => hw (nf v w hv), dos, cuatro,
    fun G pensable nf todo hume pG => cuatro G pensable nf todo pG (hume pG),
    ⟨fun _ _ _ => trivial, ⟨true, trivial⟩⟩, ⟨fun _ _ h => h, ⟨true, fun h => h⟩⟩⟩

-- Anselmo: algo mayor que lo cual nada puede pensarse.
def Maximo {O : Type} (mayor : O → O → Prop) (o : O) : Prop := ∀ o', ¬ mayor o' o

-- (1) El esquema de Anselmo vale para cualquier clase de cosas: si de todo lo que no existe
-- puede pensarse algo mayor, lo máximo no puede no existir. (2) En una clase sin máximo, como
-- unas islas que siempre pueden mejorarse, no hay nada máximo y el esquema no concluye nada.
-- (3) La premisa de Anselmo es coherente: hay un modelo en que se cumple. (4) Kant: si existir
-- no hace mayor una cosa, algo máximo puede no existir.
theorem la_isla_de_gaunilo :
    (∀ {O : Type} (mayor : O → O → Prop) (existe : O → Prop),
      (∀ o, ¬ existe o → ∃ o', mayor o' o) → ∀ o, Maximo mayor o → ¬ ¬ existe o) ∧
    (∀ {O : Type} (mayor : O → O → Prop), (∀ o, ∃ o', mayor o' o) → ∀ o, ¬ Maximo mayor o) ∧
    (∃ (mayor : Bool → Bool → Prop) (existe : Bool → Prop),
      (∀ o, ¬ existe o → ∃ o', mayor o' o) ∧ Maximo mayor true ∧ existe true) ∧
    (∃ (mayor : Unit → Unit → Prop) (existe : Unit → Prop), Maximo mayor () ∧ ¬ existe ()) := by
  refine ⟨fun _ _ prem o max no => ?_, fun _ sinmax o max => ?_,
    ⟨fun a b => a = true ∧ b = false, fun o => o = true, fun o h => ?_,
      fun _ ⟨_, h⟩ => Bool.noConfusion h, rfl⟩,
    ⟨fun _ _ => False, fun _ => False, fun _ h => h, fun h => h⟩⟩
  · obtain ⟨o', h⟩ := prem o no
    exact max o' h
  · obtain ⟨o', h⟩ := sinmax o
    exact max o' h
  · cases o
    · exact ⟨true, rfl, rfl⟩
    · exact absurd rfl h

end Estudio27
