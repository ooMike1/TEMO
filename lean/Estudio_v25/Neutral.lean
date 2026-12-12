/- Estudio v0.25 · ¿Es un principio aceptar que hay deberes? Una ética dice, para cada situación s y
   cada acto a, si a está prohibido en s. Aceptar que uno tiene deberes es, como mínimo, aceptar
   que la ética propia prohíbe algo en alguna situación. -/
namespace Estudio25

abbrev Etica (S A : Type) := S → A → Prop
abbrev HayDeber {S A : Type} (T : Etica S A) : Prop := ∃ s a, T s a
abbrev nihilismo (S A : Type) : Etica S A := fun _ _ => False

-- Aceptar que hay algún deber sólo descarta el nihilismo, la ética que no prohíbe nada. Y no
-- decide ningún caso: si hay otro par de situación y acto, hay éticas con deberes que prohíben
-- el acto y otras que lo permiten.
theorem hay_deberes_no_decide {S A : Type} :
    (∀ T : Etica S A, ¬ HayDeber T ↔ T = nihilismo S A) ∧
    ∀ (s : S) (a : A) (s' : S) (a' : A), (s', a') ≠ (s, a) →
      (∃ T : Etica S A, HayDeber T ∧ T s a) ∧ (∃ T : Etica S A, HayDeber T ∧ ¬ T s a) := by
  refine ⟨fun T => ⟨fun h => ?_, fun h => ?_⟩, fun s a s' a' ne => ⟨?_, ?_⟩⟩
  · funext s a
    exact propext ⟨fun t => h ⟨s, a, t⟩, False.elim⟩
  · subst h
    exact fun ⟨_, _, f⟩ => f
  · exact ⟨fun x y => x = s ∧ y = a, ⟨s, a, rfl, rfl⟩, rfl, rfl⟩
  · exact ⟨fun x y => x = s' ∧ y = a', ⟨s', a', rfl, rfl⟩, fun ⟨h1, h2⟩ => ne (by rw [h1, h2])⟩

end Estudio25
