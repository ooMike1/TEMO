import Estudio_v30.Bueno
import Estudio_v10.Gravedad

-- Estudio v0.30 · El bien supremo.
-- Anselmo definió a Dios como algo mayor que lo cual nada puede pensarse. Leibniz sostuvo que, si
-- no hubiera un mundo mejor que todos los posibles, Dios no habría creado ninguno. Aquí se separa
-- lo que nada supera de lo que es mejor que todo lo demás.

namespace Estudio30

/-- (1) Todo puede ser bueno, con «bueno es mejor», cada cosa mejor que la anterior y nada sin
superar. (2) En una lista finita, si «mejor» es transitivo y nada es mejor que sí mismo, algo de
la lista no es superado por nada de ella. (3) Con dos bienes sin medida común, autonomía y saber,
ni (1, 2) ni (2, 1) son superados por nada de la lista que forman, y ninguno es mejor que el
otro: no hay en ella nada mejor que todo lo demás. -/
theorem sin_bien_supremo :
    (∃ (bueno : Unit → Nat → Prop) (mejor : Unit → Nat → Nat → Prop),
      BuenoEsMejor bueno mejor ∧ (∀ x, bueno () x) ∧ (∀ x, mejor () (x + 1) x) ∧
      ¬ ∃ x, ∀ y, ¬ mejor () y x) ∧
    (∀ {X : Type} (mejor : X → X → Prop) [DecidableRel mejor],
      (∀ x y z, mejor x y → mejor y z → mejor x z) → (∀ x, ¬ mejor x x) →
      ∀ (a : X) (t : List X), ∃ m ∈ a :: t, ∀ y ∈ a :: t, ¬ mejor y m) ∧
    ((∀ y ∈ [((1, 2) : Nat × Nat), (2, 1)], ¬ Estudio10.Domina y (1, 2)) ∧
      (∀ y ∈ [((1, 2) : Nat × Nat), (2, 1)], ¬ Estudio10.Domina y (2, 1)) ∧
      ¬ ∃ x ∈ [((1, 2) : Nat × Nat), (2, 1)],
        ∀ y ∈ [((1, 2) : Nat × Nat), (2, 1)], y ≠ x → Estudio10.Domina x y) := by
  refine ⟨⟨fun _ _ => True, fun _ x y => y < x, fun _ _ _ _ n => False.elim (n trivial),
      fun _ => trivial, fun x => Nat.lt_succ_self x,
      fun ⟨x, h⟩ => h (x + 1) (Nat.lt_succ_self x)⟩, ?_, by decide⟩
  intro X mejor _ trans irr a t
  induction t generalizing a with
  | nil =>
    refine ⟨a, .head _, fun y hy => ?_⟩
    cases hy with
    | head => exact irr a
    | tail _ h => nomatch h
  | cons b t ih =>
    obtain ⟨m, hm, max⟩ := ih b
    exact if h : mejor a m then
      ⟨a, .head _, fun y hy => by
        cases hy with
        | head => exact irr a
        | tail _ hy => exact fun hya => max y hy (trans y a m hya h)⟩
    else
      ⟨m, .tail _ hm, fun y hy => by
        cases hy with
        | head => exact h
        | tail _ hy => exact max y hy⟩

end Estudio30
