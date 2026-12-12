import Estudio_v31.BuenoMalo
import Estudio_v30.Supremo

-- Estudio v0.31 · Lo mejor en términos absolutos.
-- Después de la v0.30 se propuso esta definición: lo mejor en términos absolutos es aquello frente
-- a lo cual todo lo demás que se conoce y se puede comparar con ello es malo o peor. Aquí se ve
-- qué da y dónde falla, con ella, «lo mejor es bueno».

namespace Estudio31

/-- Lo mejor en términos absolutos: algo conocido frente a lo cual todo lo demás que se conoce y
se puede comparar con ello es malo o peor. -/
def MejorAbsoluto {X : Type} (conocido : X → Prop) (comparable : X → X → Prop)
    (malo : X → Prop) (mejor : X → X → Prop) (m : X) : Prop :=
  conocido m ∧ ∀ y, conocido y → comparable m y → y ≠ m → malo y ∨ mejor m y

/-- Lo mejor en términos absolutos es bueno. -/
def LoMejorAbsolutoEsBueno {X : Type} (conocido : X → Prop) (comparable : X → X → Prop)
    (bueno malo : X → Prop) (mejor : X → X → Prop) : Prop :=
  ∀ m, MejorAbsoluto conocido comparable malo mejor m → bueno m

/-- (1) Si lo conocido es una lista finita, «mejor» es transitivo y decidible, nada es mejor que sí
mismo y, de dos cosas distintas comparables, una es mejor que la otra, hay algo mejor en términos
absolutos. (2) Con muertes evitables, si se sabe que puede no morir nadie, que muera uno no es lo
mejor en términos absolutos, aunque sea lo mejor al elegir entre que mueran uno o dos. (3) Si lo
bueno es mejor que lo malo, para algo bueno la cláusula «malo» no añade nada. (4) Con asimetría
y nada bueno y malo a la vez, si se conoce algo bueno comparable con lo mejor en términos
absolutos: con «bueno es mejor», no puede ser que esto no sea bueno; con «bueno es mejor que
malo», no es malo. -/
theorem lo_mejor_absoluto :
    (∀ {X : Type} (comparable : X → X → Prop) (malo : X → Prop) (mejor : X → X → Prop)
      [DecidableRel mejor], (∀ x y z, mejor x y → mejor y z → mejor x z) → (∀ x, ¬ mejor x x) →
      (∀ x y, comparable x y → x ≠ y → mejor x y ∨ mejor y x) →
      ∀ (a : X) (t : List X), ∃ m, MejorAbsoluto (· ∈ a :: t) comparable malo mejor m) ∧
    (MejorAbsoluto (· ≤ 2) (fun _ _ => True) (0 < ·) (· < ·) 0 ∧
      ¬ MejorAbsoluto (· ≤ 2) (fun _ _ => True) (0 < ·) (· < ·) 1 ∧
      ∀ y ∈ [1, 2], y ≠ 1 → 1 < y) ∧
    (∀ {X : Type} (conocido : X → Prop) (comparable : X → X → Prop) (bueno malo : X → Prop)
      (mejor : X → X → Prop) (m : X), BuenoMejorQueMalo bueno malo mejor → bueno m →
      (MejorAbsoluto conocido comparable malo mejor m ↔
        conocido m ∧ ∀ y, conocido y → comparable m y → y ≠ m → mejor m y)) ∧
    (∀ {X : Type} (conocido : X → Prop) (comparable : X → X → Prop) (bueno malo : X → Prop)
      (mejor : X → X → Prop) (m g : X), (∀ x y, mejor x y → ¬ mejor y x) →
      (∀ x, bueno x → ¬ malo x) → MejorAbsoluto conocido comparable malo mejor m →
      conocido g → comparable m g → bueno g →
      (Estudio30.BuenoEsMejor (fun (_ : Unit) => bueno) (fun _ => mejor) → ¬ ¬ bueno m) ∧
      (BuenoMejorQueMalo bueno malo mejor → ¬ malo m)) := by
  refine ⟨?_, ⟨⟨Nat.zero_le 2, fun _ _ _ hne => .inr (Nat.pos_of_ne_zero hne)⟩,
      fun ⟨_, h⟩ => (h 0 (Nat.zero_le 2) trivial (by decide)).elim (by decide) (by decide),
      by decide⟩,
    fun _ _ _ _ _ m bmm bm =>
      ⟨fun ⟨k, h⟩ => ⟨k, fun y ky c nym => (h y ky c nym).elim (bmm m y bm) id⟩,
        fun ⟨k, h⟩ => ⟨k, fun y ky c nym => .inr (h y ky c nym)⟩⟩,
    fun _ _ _ _ _ m g asim excl ⟨_, h⟩ kg cmg bg =>
      ⟨fun bem nbm => asim g m (bem () g m bg nbm)
          ((h g kg cmg fun e => nbm (e ▸ bg)).resolve_left (excl g bg)),
        fun bmm mm => asim g m (bmm g m bg mm)
          ((h g kg cmg fun e => excl m (e ▸ bg) mm).resolve_left (excl g bg))⟩⟩
  intro X comparable malo mejor _ trans irr rango a t
  obtain ⟨m, hm, max⟩ := Estudio30.sin_bien_supremo.2.1 mejor trans irr a t
  exact ⟨m, hm, fun y hy cmy nym =>
    .inr ((rango m y cmy fun e => nym e.symm).resolve_right (max y hy))⟩

/-- (1) Si lo mejor en términos absolutos tiene que ser bueno se sepa lo que se sepa, todo es
bueno: basta con conocer una sola cosa. (2) Si sólo se conocen males, cualquiera de ellos es lo
mejor en términos absolutos, también el mayor: si sólo se sabe que pueden morir uno o dos, que
mueran dos lo es; si se sabe además que puede no morir nadie, ya no. Sin la cláusula «malo»,
lo es el mal menor. (3) Entre dos cosas igual de
buenas, ninguna es lo mejor en términos absolutos. (4) Sin medida común entre autonomía y saber,
con (1, 1) como punto neutro: si todo lo conocido cuenta como comparable, entre (1, 2) y (2, 1) no
hay nada mejor en términos absolutos; si sólo cuenta lo que se puede comparar, entre (1, 0) y
(0, 3) lo son los dos, aunque (1, 0) sea malo y ninguno sea bueno. -/
theorem limites_de_lo_mejor_absoluto :
    (∀ {X : Type} (comparable : X → X → Prop) (bueno malo : X → Prop) (mejor : X → X → Prop),
      (∀ conocido, LoMejorAbsolutoEsBueno conocido comparable bueno malo mejor) → ∀ x, bueno x) ∧
    (MejorAbsoluto (fun x => x = 1 ∨ x = 2) (fun _ _ => True) (0 < ·) (· < ·) 2 ∧
      ¬ MejorAbsoluto (· ≤ 2) (fun _ _ => True) (0 < ·) (· < ·) 2 ∧
      MejorAbsoluto (fun x => x = 1 ∨ x = 2) (fun _ _ => True) (fun _ => False) (· < ·) 1) ∧
    (¬ ∃ m, MejorAbsoluto (fun (_ : Bool) => True) (fun _ _ => True) (fun _ => False)
      (fun _ _ => False) m) ∧
    ((¬ ∃ m, MejorAbsoluto (· ∈ [((1, 2) : Nat × Nat), (2, 1)]) (fun _ _ => True)
        (Estudio10.Domina (1, 1) ·) Estudio10.Domina m) ∧
      MejorAbsoluto (· ∈ [((1, 0) : Nat × Nat), (0, 3)])
        (fun x y => Estudio10.Domina x y ∨ Estudio10.Domina y x) (Estudio10.Domina (1, 1) ·)
        Estudio10.Domina (1, 0) ∧
      MejorAbsoluto (· ∈ [((1, 0) : Nat × Nat), (0, 3)])
        (fun x y => Estudio10.Domina x y ∨ Estudio10.Domina y x) (Estudio10.Domina (1, 1) ·)
        Estudio10.Domina (0, 3) ∧
      (Estudio10.Domina (1, 1) (1, 0) ∧ ¬ Estudio10.Domina (1, 0) (1, 1)) ∧
      (¬ Estudio10.Domina (1, 1) (0, 3) ∧ ¬ Estudio10.Domina (0, 3) (1, 1))) := by
  refine ⟨fun _ _ _ _ ax x => ax (· = x) x ⟨rfl, fun _ hy _ hne => absurd hy hne⟩,
    ⟨⟨.inr rfl, fun _ hy _ _ => .inl (by rcases hy with rfl | rfl <;> decide)⟩,
      fun ⟨_, h⟩ => (h 0 (Nat.zero_le 2) trivial (by decide)).elim (by decide) (by decide),
      ⟨.inl rfl, fun _ hy _ hne => .inr (by
        rcases hy with rfl | rfl <;> first | exact absurd rfl hne | decide)⟩⟩,
    fun ⟨m, _, h⟩ => (h (!m) trivial trivial (by cases m <;> decide)).elim id id,
    ⟨?_, ⟨.head _, by decide⟩, ⟨.tail _ (.head _), by decide⟩, by decide, by decide⟩⟩
  rintro ⟨m, hm, h⟩
  cases hm with
  | head => exact (h (2, 1) (.tail _ (.head _)) trivial (by decide)).elim (by decide) (by decide)
  | tail _ hm =>
    cases hm with
    | head => exact (h (1, 2) (.head _) trivial (by decide)).elim (by decide) (by decide)
    | tail _ hm => nomatch hm

end Estudio31
