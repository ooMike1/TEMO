/- Estudio v0.16 · La muerte como aumento de la probabilidad de que el universo deje de contener
   conciencia. Hay una lista finita `ws` de escenarios igual de probables. Una opción o da a cada
   ser s, en el escenario w, el destino o w s. `queda f`: con el destino f, el ser sigue
   consciente al final. -/
namespace Estudio16

variable {S F W : Type}

-- En el escenario w, la opción o deja el universo sin nadie consciente.
abbrev Vacio (queda : F → Prop) (o : W → S → F) (w : W) : Prop := ∀ s, ¬ queda (o w s)

-- Prima en riesgo sin límite, en su forma más débil: si una opción sólo deja el universo sin
-- nadie en escenarios en que también lo deja otra, y ésta lo deja en alguno más, la primera es
-- mejor. No hace falta medir probabilidades: basta la inclusión de escenarios.
abbrev PrimaEnRiesgo (queda : F → Prop) (ws : List W)
    (mejor : (W → S → F) → (W → S → F) → Prop) : Prop :=
  ∀ o₁ o₂, (∀ w ∈ ws, Vacio queda o₁ w → Vacio queda o₂ w) →
    (∃ w ∈ ws, Vacio queda o₂ w ∧ ¬ Vacio queda o₁ w) → mejor o₁ o₂

-- Respetar al único afectado, con riesgo: si dos opciones sólo difieren en lo que le pasa a s, y
-- s prefiere lo que le da la segunda, la primera no es mejor.
abbrev RespetaAlUnicoEnRiesgo (mejor : (W → S → F) → (W → S → F) → Prop)
    (prefiere : S → (W → F) → (W → F) → Prop) : Prop :=
  ∀ o₁ o₂ s, (∀ w t, t ≠ s → o₁ w t = o₂ w t) →
    prefiere s (fun w => o₂ w s) (fun w => o₁ w s) → ¬ mejor o₁ o₂

-- Basta poder ser el último. Con una prima en riesgo sin límite, si un ser sería en algún
-- escenario el único consciente, la opción en que sigue es mejor que la opción en que muere,
-- aunque él prefiera morir. Con un solo escenario es el último de la v0.15.
theorem la_prima_contra_quien_puede_ser_el_ultimo (queda : F → Prop) (ws : List W)
    (mejor : (W → S → F) → (W → S → F) → Prop) (prefiere : S → (W → F) → (W → F) → Prop)
    (p : PrimaEnRiesgo queda ws mejor) (sigue muere : W → S → F) (s : S)
    (igual : ∀ w t, t ≠ s → sigue w t = muere w t) (fin : ∀ w, ¬ queda (muere w s))
    (ultimo : ∃ w ∈ ws, queda (sigue w s) ∧ ∀ t, t ≠ s → ¬ queda (sigue w t))
    (juicio : prefiere s (fun w => muere w s) (fun w => sigue w s)) :
    mejor sigue muere ∧ ¬ RespetaAlUnicoEnRiesgo mejor prefiere := by
  have vacio : ∀ w, (∀ t, t ≠ s → ¬ queda (sigue w t)) → Vacio queda muere w := fun w v t => by
    by_cases e : t = s
    · subst e; exact fin w
    · rw [← igual w t e]; exact v t e
  obtain ⟨w, hw, q, solo⟩ := ultimo
  have m : mejor sigue muere := p sigue muere (fun w _ v => vacio w fun t _ => v t)
    ⟨w, hw, vacio w solo, fun v => v s q⟩
  exact ⟨m, fun r => r sigue muere s igual juicio m⟩

end Estudio16
