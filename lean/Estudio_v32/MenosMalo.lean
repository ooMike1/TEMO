import Estudio_v32.BienConocido
import Estudio_v31.Absoluto

-- Estudio v0.32 · El menos malo.
-- Después se añadió: el menos malo es objetivamente el mejor conocido hasta que se conozca algo
-- objetivamente mejor. Aquí «lo mejor conocido» es lo que nada de lo conocido supera, y se separa
-- de lo mejor en términos objetivos, que es el mejor bien conocido.

namespace Estudio32

/-- Lo mejor conocido, hasta que se conozca algo mejor: nada de lo conocido es mejor que ello. -/
def MejorConocido {X : Type} (conocido : X → Prop) (mejor : X → X → Prop) (m : X) : Prop :=
  conocido m ∧ ∀ y, conocido y → ¬ mejor y m

/-- El menos malo: un mal conocido que ningún otro mal conocido supera. -/
def MenosMalo {X : Type} (conocido malo : X → Prop) (mejor : X → X → Prop) (m : X) : Prop :=
  conocido m ∧ malo m ∧ ∀ y, conocido y → malo y → ¬ mejor y m

/-- (1) Si sólo se conocen males, el menos malo es lo mejor conocido. (2) Deja de serlo en cuanto
se conoce algo mejor y, si no se olvida nada, no vuelve a serlo. (3) Con «bueno es mejor que
malo», basta conocer un bien para que ningún mal sea lo mejor conocido. (4) Entre opciones finitas,
si «mejor» es transitivo y decidible y nada es mejor que sí mismo, siempre hay algo mejor conocido,
aunque haya empates o falte una medida común; (5) pero puede haber varios, como (1, 2) y (2, 1),
(6) y un mal puede compartir el puesto con algo neutro: (1, 0) y (0, 3). (7) Leído como «mejor que
todo lo conocido», el puesto se pierde sin conocer nada mejor: basta conocer algo con lo que no se
puede comparar. (8) Si lo mejor conocido tuviera que ser bueno, con sólo males conocidos sería
bueno y malo a la vez. Con «bueno es mejor»: (9) si se conoce algún bien, no puede ser que lo
mejor conocido no sea bueno; (10) si «mejor» no va en los dos sentidos, el mejor bien conocido es lo
mejor conocido; (11) si se conoce algún bien y, de dos bienes distintos, uno es mejor que el otro,
lo mejor conocido es el mejor bien conocido. -/
theorem el_menos_malo :
    (∀ {X : Type} (conocido malo : X → Prop) (mejor : X → X → Prop) (m : X),
      (∀ y, conocido y → malo y) → MenosMalo conocido malo mejor m →
      MejorConocido conocido mejor m) ∧
    (∀ {X : Type} (conocido conocido' : X → Prop) (mejor : X → X → Prop) (m y : X),
      (∀ x, conocido x → conocido' x) → conocido y → mejor y m →
      ¬ MejorConocido conocido mejor m ∧ ¬ MejorConocido conocido' mejor m) ∧
    (∀ {X : Type} (conocido bueno malo : X → Prop) (mejor : X → X → Prop) (m g : X),
      Estudio31.BuenoMejorQueMalo bueno malo mejor → conocido g → bueno g → malo m →
      ¬ MejorConocido conocido mejor m) ∧
    (∀ {X : Type} (mejor : X → X → Prop) [DecidableRel mejor],
      (∀ x y z, mejor x y → mejor y z → mejor x z) → (∀ x, ¬ mejor x x) →
      ∀ (a : X) (t : List X), ∃ m, MejorConocido (· ∈ a :: t) mejor m) ∧
    (MejorConocido (· ∈ [((1, 2) : Nat × Nat), (2, 1)]) Estudio10.Domina (1, 2) ∧
      MejorConocido (· ∈ [((1, 2) : Nat × Nat), (2, 1)]) Estudio10.Domina (2, 1)) ∧
    (MejorConocido (· ∈ [((1, 0) : Nat × Nat), (0, 3)]) Estudio10.Domina (1, 0) ∧
      MejorConocido (· ∈ [((1, 0) : Nat × Nat), (0, 3)]) Estudio10.Domina (0, 3) ∧
      Estudio10.Domina (1, 1) (1, 0) ∧ ¬ Estudio10.Domina (1, 1) (0, 3) ∧
      ¬ Estudio10.Domina (0, 3) (1, 1)) ∧
    (Estudio31.MejorAbsoluto (· ∈ [((1, 0) : Nat × Nat)]) (fun _ _ => True) (fun _ => False)
        Estudio10.Domina (1, 0) ∧
      ¬ Estudio31.MejorAbsoluto (· ∈ [((1, 0) : Nat × Nat), (0, 3)]) (fun _ _ => True)
        (fun _ => False) Estudio10.Domina (1, 0) ∧ ¬ Estudio10.Domina (0, 3) (1, 0)) ∧
    (∀ {X : Type} (conocido bueno malo : X → Prop) (mejor : X → X → Prop) (m : X),
      (∀ x, MejorConocido conocido mejor x → bueno x) → (∀ y, conocido y → malo y) →
      MejorConocido conocido mejor m → bueno m ∧ malo m) ∧
    (∀ {X : Type} (conocido bueno : X → Prop) (mejor : X → X → Prop) (m g : X),
      Estudio30.BuenoEsMejor (fun (_ : Unit) => bueno) (fun _ => mejor) → conocido g → bueno g →
      MejorConocido conocido mejor m → ¬ ¬ bueno m) ∧
    (∀ {X : Type} (conocido bueno : X → Prop) [DecidablePred bueno] (mejor : X → X → Prop)
      (m : X), Estudio30.BuenoEsMejor (fun (_ : Unit) => bueno) (fun _ => mejor) →
      (∀ x y, mejor x y → ¬ mejor y x) →
      MejorBienConocido conocido bueno mejor m → MejorConocido conocido mejor m) ∧
    (∀ {X : Type} (conocido bueno : X → Prop) [DecidablePred bueno] (mejor : X → X → Prop)
      (m g : X), Estudio30.BuenoEsMejor (fun (_ : Unit) => bueno) (fun _ => mejor) →
      (∀ x y, bueno x → bueno y → x ≠ y → mejor x y ∨ mejor y x) → conocido g → bueno g →
      MejorConocido conocido mejor m → MejorBienConocido conocido bueno mejor m) := by
  refine ⟨fun _ _ _ _ todos ⟨k, _, h⟩ => ⟨k, fun y ky => h y ky (todos y ky)⟩,
    fun _ _ _ _ _ sub ky hy => ⟨fun ⟨_, h⟩ => h _ ky hy, fun ⟨_, h⟩ => h _ (sub _ ky) hy⟩,
    fun _ _ _ _ m g bmm kg bg mm ⟨_, h⟩ => h g kg (bmm g m bg mm),
    fun mejor _ trans irr a t => (Estudio30.sin_bien_supremo.2.1 mejor trans irr a t).elim
      fun m ⟨hm, max⟩ => ⟨m, hm, max⟩,
    ⟨⟨.head _, by decide⟩, ⟨.tail _ (.head _), by decide⟩⟩,
    ⟨⟨.head _, by decide⟩, ⟨.tail _ (.head _), by decide⟩, by decide, by decide, by decide⟩,
    ⟨⟨.head _, fun _ hy _ hne => by
        cases hy with
        | head => exact absurd rfl hne
        | tail _ h => nomatch h⟩,
      fun ⟨_, h⟩ => (h (0, 3) (.tail _ (.head _)) trivial (by decide)).elim id (by decide),
      by decide⟩,
    fun _ _ _ _ _ ax todos hm => ⟨ax _ hm, todos _ hm.1⟩,
    fun _ _ _ m g bem kg bg ⟨_, h⟩ nbm => h g kg (bem () g m bg nbm), ?_,
    fun _ bueno _ _ m g bem rango kg bg ⟨k, h⟩ =>
      have bm : bueno m := if hb : bueno m then hb else absurd (bem () g m bg hb) (h g kg)
      ⟨k, bm, fun y ky by' nym => (rango m y bm by' fun e => nym e.symm).resolve_right (h y ky)⟩⟩
  intro X conocido bueno _ mejor m bem asim ⟨k, bm, h⟩
  refine ⟨k, fun y ky hy => ?_⟩
  have ne : y ≠ m := fun e => by subst e; exact asim _ _ hy hy
  exact if hb : bueno y then asim m y (h y ky hb ne) hy else asim m y (bem () m y bm hb) hy

end Estudio32
