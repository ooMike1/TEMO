import Estudio_v30.Ausencia
import Estudio_v10.Gravedad

-- Estudio v0.31 · Bueno es mejor que malo.
-- Después de la v0.30 se propuso un axioma más débil que «bueno es mejor»: lo bueno es mejor que
-- lo malo. Aquí se ve qué añade, con las definiciones de bueno y malo de la v0.30.

namespace Estudio31

/-- Lo bueno es mejor que lo malo. -/
def BuenoMejorQueMalo {X : Type} (bueno malo : X → Prop) (mejor : X → X → Prop) : Prop :=
  ∀ x y, bueno x → malo y → mejor x y

/-- Malo según Brogan: peor que su ausencia. -/
abbrev maloDia (x : Estudio30.Dia) : Prop := Estudio30.mejorDia (Estudio30.ausencia x) x

/-- (1) Si lo malo no es bueno, «bueno es mejor» implica «bueno es mejor que malo». (2) Si nada es
mejor que sí mismo, nada es a la vez bueno y malo. (3) Con un punto neutro y «mejor» transitivo,
el axioma se sigue de llamar bueno a lo que está por encima del punto y malo a lo que está por
debajo. (4) Sin medida común entre autonomía y saber, con (1, 1) como punto neutro, el axioma
vale; (1, 0) es malo y mejor que (0, 0), que también lo es; (0, 3) no es bueno ni malo, y «bueno es
mejor» falla. (5) Con los dos axiomas de la v0.29, conocer la verdad puede ser malo para todos
sin que nada sea bueno. (6) Con las definiciones de Brogan, el axioma falla: un día malo con café
es bueno, un día bueno con dolor de cabeza es malo, y el primero es peor que el segundo. -/
theorem bueno_mejor_que_malo :
    (∀ {X : Type} (bueno malo : X → Prop) (mejor : X → X → Prop),
      Estudio30.BuenoEsMejor (fun (_ : Unit) => bueno) (fun _ => mejor) →
      (∀ y, malo y → ¬ bueno y) → BuenoMejorQueMalo bueno malo mejor) ∧
    (∀ {X : Type} (bueno malo : X → Prop) (mejor : X → X → Prop),
      BuenoMejorQueMalo bueno malo mejor → (∀ x, ¬ mejor x x) → ∀ x, ¬ (bueno x ∧ malo x)) ∧
    (∀ {X : Type} (mejor : X → X → Prop) (n : X), (∀ x y z, mejor x y → mejor y z → mejor x z) →
      BuenoMejorQueMalo (mejor · n) (mejor n ·) mejor) ∧
    (BuenoMejorQueMalo (Estudio10.Domina · (1, 1)) (Estudio10.Domina (1, 1) ·) Estudio10.Domina ∧
      (Estudio10.Domina (1, 1) (1, 0) ∧ Estudio10.Domina (1, 1) (0, 0) ∧ Estudio10.Domina (1, 0) (0, 0)) ∧
      (¬ Estudio10.Domina (0, 3) (1, 1) ∧ ¬ Estudio10.Domina (1, 1) (0, 3)) ∧
      ¬ Estudio30.BuenoEsMejor (fun (_ : Unit) => (Estudio10.Domina · (1, 1))) fun _ => Estudio10.Domina) ∧
    (∃ (P S X : Type) (V : P → S → Prop) (bueno malo : P → X → Prop) (mejor : P → X → X → Prop)
      (conoce ignora : S → X),
      (∃ s, ∀ p, V p s) ∧ (∀ s, (∀ p, V p s) → ∀ p, mejor p (conoce s) (ignora s)) ∧
      (∀ p, BuenoMejorQueMalo (bueno p) (malo p) (mejor p)) ∧ (∀ p s, malo p (conoce s)) ∧
      ¬ ∃ p x, bueno p x) ∧
    (Estudio30.buenoDia .maloConCafe ∧ maloDia .buenoConDolor ∧
      ¬ BuenoMejorQueMalo Estudio30.buenoDia maloDia Estudio30.mejorDia) :=
  ⟨fun _ _ _ bem nb x y bx my => bem () x y bx (nb y my),
    fun _ _ _ bmm irr x ⟨bx, mx⟩ => irr x (bmm x x bx mx),
    fun _ _ trans x y bx my => trans x _ y bx my,
    ⟨fun x y bx my => ⟨Nat.le_trans my.1 bx.1, Nat.le_trans my.2.1 bx.2.1,
        bx.2.2.elim (fun a => .inl (Nat.lt_of_le_of_lt my.1 a))
          (fun b => .inr (Nat.lt_of_le_of_lt my.2.1 b))⟩,
      by decide, by decide,
      fun h => absurd (h () (2, 2) (0, 3) (by decide) (by decide)) (by decide)⟩,
    ⟨Unit, Unit, Bool, fun _ _ => True, fun _ _ => False, fun _ _ => True,
      fun _ x y => x = true ∧ y = false, fun _ => true, fun _ => false, ⟨(), fun _ => trivial⟩,
      fun _ _ _ => ⟨rfl, rfl⟩, fun _ _ _ h _ => False.elim h, fun _ _ => trivial,
      fun ⟨_, _, h⟩ => h⟩,
    by decide, by decide,
    fun h => absurd (h .maloConCafe .buenoConDolor (by decide) (by decide)) (by decide)⟩

end Estudio31
