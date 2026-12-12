import Estudio_v07.Simetria

namespace Estudio08

-- Un caso es un par (quién tiene la razón, de quién es el sufrimiento). Cada
-- componente es una persona en un momento. El perfil registra si coinciden
-- persona y momento, salvo que se declare irrelevante esa diferencia.
def perfilEtapas {P T : Type} [DecidableEq P] [DecidableEq T]
    (personaIrrelevante momentoIrrelevante : Bool) (c : (P × T) × (P × T)) : Bool × Bool :=
  (personaIrrelevante || decide (c.1.1 = c.2.1), momentoIrrelevante || decide (c.1.2 = c.2.2))

-- Punto de partida mínimo: cada persona, en cada momento, tiene razón respecto
-- de su propio sufrimiento presente. Se calcula qué razones se siguen en TODOS
-- los regímenes invariantes con ese perfil.
theorem paridad_prudencia_altruismo {P T : Type} [DecidableEq P] [DecidableEq T]
    (personaIrrelevante momentoIrrelevante : Bool) (x y : P × T) :
    (∀ r : (P × T) × (P × T) → Prop,
      Estudio.Invariant (perfilEtapas personaIrrelevante momentoIrrelevante) r →
      (∀ a, a.1 = a.2 → r a) → r (x, y)) ↔
    ((personaIrrelevante = true ∨ x.1 = y.1) ∧ (momentoIrrelevante = true ∨ x.2 = y.2)) := by
  rw [Estudio07.alcance_exacto_de_las_anclas]
  constructor
  · rintro ⟨⟨u, v⟩, h, igual⟩
    simp only at h
    subst h
    simp only [perfilEtapas, decide_true, Bool.or_true, Prod.mk.injEq] at igual
    obtain ⟨hp, ht⟩ := igual
    constructor
    · cases personaIrrelevante
      · right; simpa using hp.symm
      · left; rfl
    · cases momentoIrrelevante
      · right; simpa using ht.symm
      · left; rfl
  · rintro ⟨hp, ht⟩
    refine ⟨(x, x), rfl, ?_⟩
    simp only [perfilEtapas, decide_true, Bool.or_true, Prod.mk.injEq]
    constructor
    · rcases hp with hp | hp <;> simp [hp]
    · rcases ht with ht | ht <;> simp [ht]

-- Mi yo de mañana y otra persona hoy: cada razón exige declarar irrelevante
-- exactamente una diferencia, la de momento o la de persona.
theorem prudencia_y_altruismo_exigen_lo_mismo {P T : Type} [DecidableEq P] [DecidableEq T]
    {p q : P} {t t' : T} (otraPersona : p ≠ q) (otroMomento : t ≠ t') (pI mI : Bool) :
    ((∀ r, Estudio.Invariant (perfilEtapas pI mI) r → (∀ a, a.1 = a.2 → r a) →
        r ((p, t), (p, t'))) ↔ mI = true) ∧
    ((∀ r, Estudio.Invariant (perfilEtapas pI mI) r → (∀ a, a.1 = a.2 → r a) →
        r ((p, t), (q, t))) ↔ pI = true) := by
  rw [paridad_prudencia_altruismo, paridad_prudencia_altruismo]
  simp [otraPersona, otroMomento]

-- Renombrar momentos o personas de forma simultánea en ambos lugares del caso.
abbrev InvarianteEnElTiempo {P T : Type} (r : (P × T) × (P × T) → Prop) :=
  ∀ (σ : Equiv.Perm T) (x y : P × T), r ((x.1, σ x.2), (y.1, σ y.2)) ↔ r (x, y)

abbrev InvarianteEntrePersonas {P T : Type} (r : (P × T) × (P × T) → Prop) :=
  ∀ (π : Equiv.Perm P) (x y : P × T), r ((π x.1, x.2), (π y.1, y.2)) ↔ r (x, y)

-- Despreocuparse siempre de un día con nombre propio no sobrevive a renombrar
-- los días, igual que favorecer un nombre no sobrevive a renombrar personas.
-- «Sólo ahora» y «sólo yo» sobreviven a los dos renombrados.
theorem dia_arbitrario_frente_a_ahora_y_yo {P T : Type} [Nonempty P] [DecidableEq T]
    {martes otro : T} (distintos : martes ≠ otro) :
    ¬ InvarianteEnElTiempo (P := P) (fun c => c.2.2 ≠ martes) ∧
    InvarianteEnElTiempo (P := P) (T := T) (fun c => c.1.2 = c.2.2) ∧
    InvarianteEntrePersonas (P := P) (T := T) (fun c => c.1.2 = c.2.2) ∧
    InvarianteEnElTiempo (P := P) (T := T) (fun c => c.1.1 = c.2.1) ∧
    InvarianteEntrePersonas (P := P) (T := T) (fun c => c.1.1 = c.2.1) := by
  obtain ⟨p⟩ := ‹Nonempty P›
  refine ⟨fun inv => ?_, fun σ _ _ => σ.injective.eq_iff, fun _ _ _ => Iff.rfl,
    fun _ _ _ => Iff.rfl, fun π _ _ => π.injective.eq_iff⟩
  have h := inv (Equiv.swap martes otro) (p, otro) (p, otro)
  simp only [Equiv.swap_apply_right] at h
  exact h.mpr (Ne.symm distintos) rfl

end Estudio08
