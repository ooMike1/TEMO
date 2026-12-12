import Std

/- Estudio v0.4. Núcleo lógico: las premisas normativas son explícitas.
   No contiene axiomas nuevos ni pruebas admitidas. Compilación pendiente. -/
namespace Estudio

-- T1. Una regla basada en un perfil es invariante en ese perfil.
def Invariant {A R : Type} (p : A → R) (j : A → Prop) : Prop :=
  ∀ a b, p a = p b → (j a ↔ j b)

def Grounded {A R : Type} (p : A → R) (j : A → Prop) : Prop :=
  ∃ f : R → Prop, ∀ a, j a ↔ f (p a)

theorem grounded_iff_invariant {A R : Type} (p : A → R) (j : A → Prop) :
    Grounded p j ↔ Invariant p j := by
  constructor
  · intro h
    obtain ⟨f, hf⟩ := h
    intro a b hab
    constructor
    · intro ha
      apply (hf b).mpr
      rw [← hab]
      exact (hf a).mp ha
    · intro hb
      apply (hf a).mpr
      rw [hab]
      exact (hf b).mp hb
  · intro h
    refine ⟨fun r => ∃ a, p a = r ∧ j a, ?_⟩
    intro a
    constructor
    · intro ha
      exact ⟨a, rfl, ha⟩
    · intro ha
      obtain ⟨b, hb, hj⟩ := ha
      exact (h b a hb).mp hj

theorem different_judgment_requires_different_profile {A R : Type}
    {p : A → R} {j : A → Prop} (h : Invariant p j)
    {a b : A} (ha : j a) (hb : ¬ j b) : p a ≠ p b := by
  intro eq
  exact hb ((h a b eq).mp ha)

-- T2. Si el deseo no altera el perfil justificativo, no puede ser el criterio único.
theorem desire_not_complete {A R : Type} {p : A → R} {j d : A → Prop}
    (h : Invariant p j) {a b : A} (eq : p a = p b)
    (da : d a) (db : ¬ d b) : ¬ (∀ x, j x ↔ d x) := by
  intro same
  exact db ((same b).mp ((h a b eq).mp ((same a).mpr da)))

-- T3. Igual consideración SI se acepta que el perfil experiencial la determina.
theorem equal_profile_equal_weight {A R W : Type} (p : A → R) (w : R → W)
    {a b : A} (eq : p a = p b) : w (p a) = w (p b) := congrArg w eq

-- T4. Mejora parcial sin comparar sufrimientos de sujetos distintos.
-- Cada sujeto tiene su propia escala ordinal (aquí representada por naturales).
def Improves {A : Type} (old new : A → Nat) : Prop :=
  (∀ a, new a ≤ old a) ∧ (∃ a, new a < old a)

theorem improves_irreflexive {A : Type} (s : A → Nat) : ¬ Improves s s := by
  intro h
  obtain ⟨a, ha⟩ := h.2
  exact (Nat.lt_irrefl _) ha

theorem improves_transitive {A : Type} {x y z : A → Nat}
    (hxy : Improves x y) (hyz : Improves y z) : Improves x z := by
  refine ⟨fun a => Nat.le_trans (hyz.1 a) (hxy.1 a), ?_⟩
  obtain ⟨a, ha⟩ := hxy.2
  exact ⟨a, Nat.lt_of_le_of_lt (hyz.1 a) ha⟩

-- T5. Autonomía instrumental: no implica por sí sola una pretensión jurídica.
theorem autonomous_application_needs_autonomy {A : Type}
    (applies autonomy : A → Prop) (h : ∀ a, applies a → autonomy a)
    (a : A) (ha : ¬ autonomy a) : ¬ applies a := by
  intro happ
  exact ha (h a happ)

-- T6. Consentimiento y autoridad contractual. No basta la mera aceptación.
structure Consent where
  informed : Prop
  freeRefusal : Prop
  accepted : Prop
  competent : Prop

def Valid (c : Consent) : Prop := c.informed ∧ c.freeRefusal ∧ c.accepted ∧ c.competent

def ContractValid {A : Type} (party : A → Prop) (consent : A → Consent)
    (justRules noThirdPartyViolation : Prop) : Prop :=
  justRules ∧ noThirdPartyViolation ∧ ∀ a, party a → Valid (consent a)

theorem contract_requires_refusal {A : Type} {p : A → Prop} {c : A → Consent}
    {j n : Prop} (h : ContractValid p c j n) {a : A} (hp : p a) :
    (c a).freeRefusal := (h.2.2 a hp).2.1

theorem no_contract_if_forced {A : Type} {p : A → Prop} {c : A → Consent}
    {j n : Prop} {a : A} (hp : p a) (hf : ¬ (c a).freeRefusal) :
    ¬ ContractValid p c j n := by
  intro h
  exact hf (contract_requires_refusal h hp)

theorem no_contract_if_third_party_violation {A : Type} {p : A → Prop}
    {c : A → Consent} {j n : Prop} (hn : ¬ n) : ¬ ContractValid p c j n := by
  intro h
  exact hn h.2.1

-- T7. Regla defensiva propuesta (definición normativa, no descubrimiento empírico).
structure Intervention where
  threat : Prop
  necessary : Prop
  proportionate : Prop
  limited : Prop
  evidence : Prop
  respectsVictim : Prop

def DefensivePermission (x : Intervention) : Prop :=
  x.threat ∧ x.necessary ∧ x.proportionate ∧ x.limited ∧ x.evidence ∧ x.respectsVictim

theorem defense_without_threat_forbidden_by_rule (x : Intervention) (h : ¬ x.threat) :
    ¬ DefensivePermission x := by
  intro hp
  exact h hp.1

theorem disproportionate_defense_forbidden_by_rule (x : Intervention)
    (h : ¬ x.proportionate) : ¬ DefensivePermission x := by
  intro hp
  exact h hp.2.2.1

-- T8. Derechos como pretensiones correlativas a deberes dirigidos.
-- El modelo no iguala deber moral, deber dirigido ni permiso de coacción.
structure Norms where
  canHelp : Prop
  moralDutyHelp : Prop
  directedDutyHelp : Prop
  forcePermitted : Prop

def ClaimToHelp (n : Norms) : Prop := n.directedDutyHelp

def voluntaryAid : Norms := ⟨True, False, False, False⟩
def moralOnlyAid : Norms := ⟨True, True, False, False⟩
def dutyWithoutForce : Norms := ⟨True, True, True, False⟩

theorem permission_not_claim : voluntaryAid.canHelp ∧ ¬ ClaimToHelp voluntaryAid := by
  exact ⟨trivial, fun h => h⟩

theorem moral_duty_not_claim : moralOnlyAid.moralDutyHelp ∧ ¬ ClaimToHelp moralOnlyAid := by
  exact ⟨trivial, fun h => h⟩

theorem claim_not_force : ClaimToHelp dutyWithoutForce ∧ ¬ dutyWithoutForce.forcePermitted := by
  exact ⟨trivial, fun h => h⟩

-- T9. Una restricción de justicia cambia el óptimo de sufrimiento.
-- false = ayuda voluntaria; true = imposición (modelo ilustrativo).
def cost (forced : Bool) : Nat := if forced then 1 else 2
def just (forced : Bool) : Prop := forced = false

theorem lower_suffering_not_necessarily_just : cost true < cost false ∧ ¬ just true := by
  simp [cost, just]

theorem voluntary_is_constrained_optimum :
    just false ∧ ∀ a : Bool, just a → cost false ≤ cost a := by
  constructor
  · rfl
  · intro a ha
    have heq : a = false := ha
    simp [heq]

-- T10. Contramodelo al paso de hechos a obligaciones.
structure World where
  pain : Bool → Nat
  duty : Bool → Prop

def w1 : World := ⟨fun _ => 1, fun _ => True⟩
def w2 : World := ⟨fun _ => 1, fun _ => False⟩

theorem facts_do_not_fix_duties : w1.pain = w2.pain ∧ w1.duty true ∧ ¬ w2.duty true := by
  exact ⟨rfl, trivial, fun h => h⟩

-- T11. Contramodelo: una regla universal y simétrica puede ser egoísta.
def selfReason (agent patient : Bool) : Prop := agent = patient

theorem egoism_symmetric (a b : Bool) : selfReason (!a) (!b) ↔ selfReason a b := by
  cases a <;> cases b <;> simp [selfReason]

theorem egoism_not_impartial : selfReason false false ∧ ¬ selfReason false true := by
  simp [selfReason]

-- T12. Conocer y querer no son equivalentes sin premisa motivacional.
structure AgentState where
  knowsGood : Prop
  prefersGood : Prop

def informedButUnmotivated : AgentState := ⟨True, False⟩

theorem knowledge_not_motivation :
    informedButUnmotivated.knowsGood ∧ ¬ informedButUnmotivated.prefersGood := by
  exact ⟨trivial, fun h => h⟩

#print axioms grounded_iff_invariant
#print axioms desire_not_complete
#print axioms improves_transitive
#print axioms contract_requires_refusal
#print axioms no_contract_if_forced
#print axioms claim_not_force
#print axioms voluntary_is_constrained_optimum
#print axioms facts_do_not_fix_duties
#print axioms knowledge_not_motivation
end Estudio
