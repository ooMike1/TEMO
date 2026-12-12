import Estudio_v32.MenosMalo

-- Estudio v0.32 · Objetivo y conocido.
-- Lo conocido puede ser lo que sabe cada uno o lo que puede llegar a conocerse. Aquí se ve qué
-- tiene de objetivo, en cada lectura, el mejor bien conocido.

namespace Estudio32

/-- (1) Si «bueno» y «mejor» son iguales para todos, también lo son el mejor bien de lo que se
conoce y lo mejor conocido. (2) Si cada uno juzga desde lo que sabe, cambian de una persona a otra:
con bienes 1 y 2, mejores cuanto mayores, quien sólo conoce el 1 lo tiene por lo mejor en términos
objetivos, y quien conoce los dos, no. (3) El mejor bien, si se conoce, es el mejor bien conocido;
y, si «mejor» no va en los dos sentidos, conocer un bien mejor quita el puesto al que lo tenía.
(4) Si cuenta todo lo que puede conocerse, el mejor bien conocido es el mejor bien sin más, y
puede no existir: entre infinitos bienes, cada uno mejor que el anterior, no hay ninguno. -/
theorem objetivo_y_conocido :
    (∀ {P X : Type} (conocido : X → Prop) (bueno : P → X → Prop) (mejor : P → X → X → Prop)
      (m : X), (∀ p q x, bueno p x ↔ bueno q x) → (∀ p q x y, mejor p x y ↔ mejor q x y) →
      ∀ p q, (MejorBienConocido conocido (bueno p) (mejor p) m →
          MejorBienConocido conocido (bueno q) (mejor q) m) ∧
        (MejorConocido conocido (mejor p) m → MejorConocido conocido (mejor q) m)) ∧
    (MejorBienConocido (· = 1) (0 < ·) (fun x y => y < x) 1 ∧
      ¬ MejorBienConocido (· ≤ 2) (0 < ·) (fun x y => y < x) 1 ∧
      MejorBienConocido (· ≤ 2) (0 < ·) (fun x y => y < x) 2) ∧
    ((∀ {X : Type} (conocido bueno : X → Prop) (mejor : X → X → Prop) (m : X), conocido m →
        bueno m → (∀ y, bueno y → y ≠ m → mejor m y) → MejorBienConocido conocido bueno mejor m) ∧
      ∀ {X : Type} (conocido bueno : X → Prop) (mejor : X → X → Prop) (m g : X),
        (∀ x y, mejor x y → ¬ mejor y x) → conocido g → bueno g → mejor g m →
        ¬ MejorBienConocido conocido bueno mejor m) ∧
    ((∀ {X : Type} (bueno : X → Prop) (mejor : X → X → Prop) (m : X),
        MejorBienConocido (fun _ => True) bueno mejor m ↔
          bueno m ∧ ∀ y, bueno y → y ≠ m → mejor m y) ∧
      ¬ ∃ m, MejorBienConocido (fun (_ : Nat) => True) (fun _ => True) (fun x y => y < x) m) := by
  refine ⟨fun _ _ _ m hb hm p q =>
      ⟨fun ⟨k, b, h⟩ => ⟨k, (hb p q m).mp b,
          fun y ky by' nym => (hm p q m y).mp (h y ky ((hb p q y).mpr by') nym)⟩,
        fun ⟨k, h⟩ => ⟨k, fun y ky hy => h y ky ((hm p q y m).mpr hy)⟩⟩,
    ⟨⟨rfl, by decide, fun _ hy _ hne => absurd hy hne⟩,
      fun ⟨_, _, h⟩ => absurd (h 2 (by decide) (by decide) (by decide)) (by decide),
      ⟨by decide, by decide, fun _ hy _ hne => Nat.lt_of_le_of_ne hy hne⟩⟩,
    ⟨fun _ _ _ m km bm h => ⟨km, bm, fun y _ by' nym => h y by' nym⟩, ?_⟩,
    ⟨fun _ _ _ => ⟨fun ⟨_, b, h⟩ => ⟨b, fun y by' ne => h y trivial by' ne⟩,
        fun ⟨b, h⟩ => ⟨trivial, b, fun y _ by' ne => h y by' ne⟩⟩,
      fun ⟨m, _, _, h⟩ => Nat.lt_irrefl m
        (Nat.lt_trans (Nat.lt_succ_self m) (h (m + 1) trivial trivial (Nat.succ_ne_self m)))⟩⟩
  intro X conocido bueno mejor m g asim kg bg hg ⟨_, _, h⟩
  have ne : g ≠ m := fun e => by subst e; exact asim _ _ hg hg
  exact asim g m hg (h g kg bg ne)

end Estudio32
