import Estudio_v33.Autoridad

-- Estudio v0.33 · Imaginar y conocer.
-- El estudio sostiene que imaginar algo no equivale a desearlo, aprobarlo ni hacerlo, y que conocer el
-- mal no exige experimentarlo ni cometerlo. Aquí se ve qué negación se contradice y cuál no.

namespace Estudio33

/-- Cuatro actos: conocer el mal o no, cometerlo o abstenerse. -/
inductive Acto
  | conocer | noConocer | cometer | abstenerse

/-- Lo contrario de cada acto. -/
def Acto.contrario : Acto → Acto
  | .conocer => .noConocer
  | .noConocer => .conocer
  | .cometer => .abstenerse
  | .abstenerse => .cometer

/-- (1) Si reprobar algo exige imaginarlo e imaginar fuera aprobar, una moral que repruebe algo lo
aprobaría y lo reprobaría a la vez. (2) En cambio, imaginar puede ir siempre con desear: se puede
desear lo que se reprueba. (3) Si una moral manda conocer el mal, manda también lo que exige lo que
manda y conocer el mal exigiera cometerlo, no podría mandar abstenerse de cometerlo. (4) Si no manda
conocerlo, puede mandar abstenerse sin contradicción, aunque conocerlo exija cometerlo. -/
theorem imaginar_y_conocer :
    (∀ {X : Type} (imagina aprueba reprueba : X → Prop),
      (∀ x, reprueba x → imagina x) → (∀ x, ¬ (aprueba x ∧ reprueba x)) → (∃ x, reprueba x) →
      ¬ ∀ x, imagina x → aprueba x) ∧
    (∃ imagina desea aprueba reprueba : Unit → Prop, (∀ x, reprueba x → imagina x) ∧
      (∀ x, ¬ (aprueba x ∧ reprueba x)) ∧ (∃ x, reprueba x) ∧ ∀ x, imagina x → desea x) ∧
    (∀ {P : Type} (debe : P → Acto → Prop) (exige : Acto → Acto → Prop) (j : P),
      Coherente debe Acto.contrario → (∀ j a b, debe j a → exige a b → debe j b) →
      debe j .conocer → exige .conocer .cometer → ¬ debe j .abstenerse) ∧
    (∃ (debe : Unit → Acto → Prop) (exige : Acto → Acto → Prop),
      Coherente debe Acto.contrario ∧ (∀ j a b, debe j a → exige a b → debe j b) ∧
      exige .conocer .cometer ∧ debe () .abstenerse) := by
  refine ⟨fun _ _ _ ri coh ⟨x, rx⟩ ia => coh x ⟨ia x (ri x rx), rx⟩,
    ⟨fun _ => True, fun _ => True, fun _ => False, fun _ => True, fun _ _ => trivial,
      fun _ ⟨h, _⟩ => h, ⟨(), trivial⟩, fun _ _ => trivial⟩,
    fun _ _ j coh cierre dc ex => coh j .cometer (cierre j _ _ dc ex),
    ⟨fun _ a => a = .abstenerse, fun a b => a = .conocer ∧ b = .cometer,
      fun _ x hx h => (by subst hx; exact nomatch h),
      fun _ a _ ha ⟨hc, _⟩ => (by subst ha; exact nomatch hc), ⟨rfl, rfl⟩, rfl⟩⟩

end Estudio33
