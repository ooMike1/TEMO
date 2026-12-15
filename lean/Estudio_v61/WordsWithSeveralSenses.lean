/-!
# Study v0.61 · Words with several senses

A word of a premise may join several dictionary senses. There are two ways to read it.

* **Broad reading.** The word covers whatever any of its senses covers (`Amplia`).
* **Reading by context.** Each use takes one sense, and the result must hold for every choice
  (`EnTodaEleccion`) or for some choice (`EnAlgunaEleccion`).

The theorem says what the broad reading does, by the place the word has in the premise.

1. **Antecedent of a universal premise** («every W is Q»). The broad premise says exactly what all
   its senses say together.
2. **Inside an existential premise** («some W is R»). The broad premise says exactly what some sense
   says.
3. **Consequent** («every Q is W»). Some sense that works is enough for the broad premise, and the
   broad premise may hold where no single sense does.
4. **«W does not give D»**, read as «something is W and not D». If every sense of W is also a sense
   of D, the broad premise is false. If W and D share a sense, the choice that gives both that sense
   makes it false. Sharing a sense does not make the broad premise false when W has another sense.
5. **Results that hold for any meaning.** A result proved for every predicate holds for every
   sense and for the broad reading. This part is definitional: it says why the senses change only
   results whose proofs use what the word means.
-/

namespace Estudio61

/-- Broad reading: the word covers whatever some of its senses covers. -/
def Amplia {ι X : Type} (sentido : ι → X → Prop) (cubre : ι → Prop) (x : X) : Prop :=
  ∃ i, cubre i ∧ sentido i x

/-- Reading by context: `P` holds whichever sense of the word is chosen. -/
def EnTodaEleccion {ι : Type} (cubre : ι → Prop) (P : ι → Prop) : Prop :=
  ∀ i, cubre i → P i

/-- Reading by context: `P` holds for some sense of the word. -/
def EnAlgunaEleccion {ι : Type} (cubre : ι → Prop) (P : ι → Prop) : Prop :=
  ∃ i, cubre i ∧ P i

/-- «W does not give D»: something is W and not D. -/
def NoDa {X : Type} (W D : X → Prop) : Prop :=
  ∃ x, W x ∧ ¬ D x

theorem palabras_con_varios_sentidos :
    (∀ {ι X : Type} (s : ι → X → Prop) (c : ι → Prop) (Q : X → Prop),
      (∀ x, Amplia s c x → Q x) ↔ EnTodaEleccion c (fun i => ∀ x, s i x → Q x)) ∧
    (∀ {ι X : Type} (s : ι → X → Prop) (c : ι → Prop) (R : X → Prop),
      (∃ x, Amplia s c x ∧ R x) ↔ EnAlgunaEleccion c (fun i => ∃ x, s i x ∧ R x)) ∧
    ((∀ {ι X : Type} (s : ι → X → Prop) (c : ι → Prop) (Q : X → Prop),
      EnAlgunaEleccion c (fun i => ∀ x, Q x → s i x) → ∀ x, Q x → Amplia s c x) ∧
     ∃ (s : Bool → Bool → Prop) (c : Bool → Prop) (Q : Bool → Prop),
      (∀ x, Q x → Amplia s c x) ∧ ¬ EnAlgunaEleccion c (fun i => ∀ x, Q x → s i x)) ∧
    ((∀ {ι X : Type} (s : ι → X → Prop) (c₁ c₂ : ι → Prop),
      (∀ i, c₁ i → c₂ i) → ¬ NoDa (Amplia s c₁) (Amplia s c₂)) ∧
     (∀ {ι X : Type} (s : ι → X → Prop) (c₁ c₂ : ι → Prop),
      (∃ i, c₁ i ∧ c₂ i) → ¬ EnTodaEleccion c₁ (fun i => EnTodaEleccion c₂ (fun j => NoDa (s i) (s j)))) ∧
     ∃ (s : Bool → Bool → Prop) (c₁ c₂ : Bool → Prop),
      (∃ i, c₁ i ∧ c₂ i) ∧ NoDa (Amplia s c₁) (Amplia s c₂)) ∧
    (∀ {ι X : Type} (s : ι → X → Prop) (c : ι → Prop) (Φ : (X → Prop) → Prop),
      (∀ D, Φ D) → Φ (Amplia s c) ∧ ∀ i, Φ (s i)) := by
  refine ⟨fun s c Q => ⟨fun h i hi x hx => h x ⟨i, hi, hx⟩, fun h x ⟨i, hi, hx⟩ => h i hi x hx⟩,
    fun s c R => ⟨fun ⟨x, ⟨i, hi, hx⟩, hr⟩ => ⟨i, hi, x, hx, hr⟩,
      fun ⟨i, hi, x, hx, hr⟩ => ⟨x, ⟨i, hi, hx⟩, hr⟩⟩,
    ⟨fun s c Q ⟨i, hi, h⟩ x hq => ⟨i, hi, h x hq⟩,
      fun i x => x = i, fun _ => True, fun _ => True,
      fun x _ => ⟨x, trivial, rfl⟩,
      fun ⟨i, _, h⟩ => by
        cases i
        · exact absurd (h true trivial) (by decide)
        · exact absurd (h false trivial) (by decide)⟩,
    ⟨fun s c₁ c₂ sub ⟨x, ⟨i, hi, hx⟩, hn⟩ => hn ⟨i, sub i hi, hx⟩,
      fun s c₁ c₂ ⟨i, h₁, h₂⟩ h => let ⟨_, hx, hn⟩ := h i h₁ i h₂; hn hx,
      fun i x => x = i, fun _ => True, fun i => i = true,
        ⟨true, trivial, rfl⟩, false, ⟨false, trivial, rfl⟩,
        fun ⟨_, hi, hx⟩ => by subst hi; exact nomatch hx⟩,
    fun _ _ _ h => ⟨h _, fun _ => h _⟩⟩

end Estudio61
