import Estudio_v28.Validez

-- Estudio v0.28 · Conocimiento nuevo.
-- Mill reconoció que todo silogismo, tomado como prueba, da por supuesta su conclusión. Lo que se
-- sigue de lo que se sabe no añade información sobre el mundo: deja en pie los mismos modelos.
-- Pero quien deduce paso a paso llega a saber frases que antes no sabía, aunque ya se siguieran
-- de lo que sabía, como pasó con el último teorema de Fermat.

namespace Estudio28

/-- (1) Lo que se sigue de lo que se sigue de unas premisas también se sigue de ellas: deducir no
añade nada a lo que se sigue. (2) Si cada frase deducida se sigue de las premisas, añadir lo
deducido deja los mismos modelos. (3) Un modelo con frases de distinto significado, todas
seguidas de las premisas, en el que a cada paso se sabe una que en el paso anterior no se sabía. -/
theorem conocimiento_nuevo :
    (∀ {M : Type} (premisas p q : M → Prop),
      Valido premisas p → Valido p q → Valido premisas q) ∧
    (∀ {M F : Type} (premisas : M → Prop) (significa : F → M → Prop) (deducida : F → Prop),
      (∀ f, deducida f → Valido premisas (significa f)) →
      ∀ m, premisas m ↔ premisas m ∧ ∀ f, deducida f → significa f m) ∧
    (∃ (M F : Type) (premisas : M → Prop) (significa : F → M → Prop) (enPasos : Nat → F → Prop),
      (∀ n f, enPasos n f → Valido premisas (significa f)) ∧
      (∀ f g, (∀ m, significa f m ↔ significa g m) → f = g) ∧
      ∀ n, ∃ f, Valido premisas (significa f) ∧ ¬ enPasos n f ∧ enPasos (n + 1) f) := by
  have cero : ∀ f m, m = 0 → m ≤ f := by
    intro f m h
    subst h
    exact Nat.zero_le f
  refine ⟨fun _ _ _ hp hq m h => hq m (hp m h),
    fun _ _ _ sana m => ⟨fun h => ⟨h, fun f d => sana f d m h⟩, fun h => h.1⟩,
    ⟨Nat, Nat, fun m => m = 0, fun f m => m ≤ f, fun n f => f ≤ n, fun _ f _ => cero f,
      fun f g h => Nat.le_antisymm ((h f).mp (Nat.le_refl f)) ((h g).mpr (Nat.le_refl g)),
      fun n => ⟨n + 1, cero (n + 1), Nat.lt_irrefl n, Nat.le_refl _⟩⟩⟩

end Estudio28
