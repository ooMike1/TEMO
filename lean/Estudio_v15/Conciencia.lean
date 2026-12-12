/- Estudio v0.15 · ¿Vale algo que haya conciencia?
   S: los seres. F: los destinos posibles de cada uno. Una opción asigna un destino a cada ser.
   `queda f`: con el destino f, el ser sigue consciente después de la elección.
   `mejor o₁ o₂`: la opción o₁ es mejor que la o₂. -/

namespace Estudio15

variable {S F : Type}

-- Que haya conciencia: alguien sigue consciente.
abbrev HayConciencia (queda : F → Prop) (o : S → F) : Prop := ∃ s, queda (o s)

-- Cuando en las dos opciones queda alguien consciente, se compara como siempre (`indiv`).
abbrev SigueLoIndividual (queda : F → Prop) (mejor indiv : (S → F) → (S → F) → Prop) : Prop :=
  ∀ o₁ o₂, HayConciencia queda o₁ → HayConciencia queda o₂ → (mejor o₁ o₂ ↔ indiv o₁ o₂)

-- Prima sin límite: una opción en la que queda alguien consciente es mejor que una en la que no
-- queda nadie.
abbrev Prima (queda : F → Prop) (mejor : (S → F) → (S → F) → Prop) : Prop :=
  ∀ o₁ o₂, HayConciencia queda o₁ → ¬ HayConciencia queda o₂ → mejor o₁ o₂

-- No depender de ajenos: si un ser tiene el mismo destino en las dos opciones, cambiárselo en
-- ambas no cambia cuál es mejor.
abbrev NoDependeDeAjenos (mejor : (S → F) → (S → F) → Prop) : Prop :=
  ∀ o₁ o₂ o₁' o₂' z, (∀ t, t ≠ z → o₁ t = o₁' t ∧ o₂ t = o₂' t) → o₁ z = o₂ z → o₁' z = o₂' z →
    (mejor o₁ o₂ ↔ mejor o₁' o₂')

-- Respetar al único afectado: si dos opciones sólo difieren en el destino de un ser y él prefiere
-- el que le da la segunda, la primera no es mejor. `prefiere s f g`: s prefiere f a g.
abbrev RespetaAlUnico (mejor : (S → F) → (S → F) → Prop) (prefiere : S → F → F → Prop) : Prop :=
  ∀ o₁ o₂ s, (∀ t, t ≠ s → o₁ t = o₂ t) → prefiere s (o₂ s) (o₁ s) → ¬ mejor o₁ o₂

-- Sólo cuenta quedarse sin nadie. Lo que dependa sólo de que haya conciencia no distingue dos
-- opciones en las que queda alguien.
theorem solo_cuenta_quedarse_sin_nadie (queda : F → Prop) (v : Prop → Prop) (o₁ o₂ : S → F)
    (h₁ : HayConciencia queda o₁) (h₂ : HayConciencia queda o₂) :
    v (HayConciencia queda o₁) ↔ v (HayConciencia queda o₂) := by
  rw [propext (iff_of_true h₁ h₂)]

-- El ser lejano. Con una prima sin límite, y la comparación de siempre cuando queda alguien, la
-- elección depende de un ser z al que ninguna opción afecta. Basta un conflicto: si z sigue
-- consciente, la comparación de siempre no prefiere la opción en la que x sigue; si z no sigue,
-- sólo en esa opción queda alguien.
theorem la_prima_depende_de_ajenos (queda : F → Prop) (mejor indiv : (S → F) → (S → F) → Prop)
    (si : SigueLoIndividual queda mejor indiv) (p : Prima queda mejor)
    (o₁ o₂ o₁' o₂' : S → F) (z x : S) (hx : x ≠ z)
    (fuera : ∀ t, t ≠ z → o₁ t = o₁' t ∧ o₂ t = o₂' t) (mismo : o₁ z = o₂ z)
    (mismo' : o₁' z = o₂' z) (qz : queda (o₁ z)) (nz : ¬ queda (o₁' z)) (qx : queda (o₁ x))
    (nadie : ∀ t, t ≠ z → ¬ queda (o₂ t)) (conflicto : ¬ indiv o₁ o₂) :
    ¬ NoDependeDeAjenos mejor := fun nd => by
  have h₁ : ¬ mejor o₁ o₂ := fun h =>
    conflicto ((si o₁ o₂ ⟨z, qz⟩ ⟨z, by rw [← mismo]; exact qz⟩).1 h)
  have h₂ : mejor o₁' o₂' := p o₁' o₂' ⟨x, by rw [← (fuera x hx).1]; exact qx⟩ fun ⟨t, ht⟩ => by
    by_cases e : t = z
    · subst e; exact nz (by rw [mismo']; exact ht)
    · exact nadie t e (by rw [(fuera t e).2]; exact ht)
  exact h₁ ((nd o₁ o₂ o₁' o₂' z fuera mismo mismo').2 h₂)

-- El último. Con una prima sin límite, si sólo queda un ser y prefiere morir antes que seguir
-- como sigue, la opción en la que sigue es mejor, aunque nadie más resulte afectado.
theorem la_prima_contra_el_ultimo (queda : F → Prop) (mejor : (S → F) → (S → F) → Prop)
    (prefiere : S → F → F → Prop) (p : Prima queda mejor) (o₁ o₂ : S → F) (s : S)
    (igual : ∀ t, t ≠ s → o₁ t = o₂ t) (solo : ∀ t, t ≠ s → ¬ queda (o₁ t))
    (sigue : queda (o₁ s)) (muere : ¬ queda (o₂ s)) (juicio : prefiere s (o₂ s) (o₁ s)) :
    mejor o₁ o₂ ∧ ¬ RespetaAlUnico mejor prefiere := by
  have m : mejor o₁ o₂ := p o₁ o₂ ⟨s, sigue⟩ fun ⟨t, ht⟩ => by
    by_cases e : t = s
    · subst e; exact muere ht
    · exact solo t e (by rw [igual t e]; exact ht)
  exact ⟨m, fun r => r o₁ o₂ s igual juicio m⟩

-- El deseo y el tiempo. `vivido t`: en el instante t ocurre alguna experiencia. `desea t`: en t
-- ocurre un deseo sentido de que haya conciencia. (1) Desde que hubo una experiencia, siempre
-- será verdad que la hubo. (2) Un modelo con experiencia sólo en el instante 1 cumple que todo
-- deseo sentido es una experiencia, tiene un deseo en 1 y no tuvo experiencia antes ni la tendrá
-- después. (3) Una orientación hacia un fin, como define el deseo la v0.4, puede darse sin
-- ninguna experiencia.
theorem el_deseo_y_el_tiempo :
    (∀ (vivido : Nat → Prop) t₀, vivido t₀ → ∀ t, t₀ ≤ t → ∃ s, s ≤ t ∧ vivido s) ∧
    (∃ vivido desea : Nat → Prop, (∀ t, desea t → vivido t) ∧ desea 1 ∧ ¬ vivido 0 ∧
      ∀ t, 1 < t → ¬ vivido t) ∧
    ∃ vivido orientado : Nat → Prop, orientado 0 ∧ ∀ t, ¬ vivido t :=
  ⟨fun _ t₀ h _ ht => ⟨t₀, ht, h⟩,
    ⟨fun t => t = 1, fun t => t = 1, fun _ h => h, rfl, by decide, fun t h (e : t = 1) => by omega⟩,
    ⟨fun _ => False, fun _ => True, trivial, fun _ h => h⟩⟩

end Estudio15
