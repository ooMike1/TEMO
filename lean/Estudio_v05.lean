import Std

/- Estudio v0.5: extensión independiente de la v0.4.
   Las conexiones normativas se pasan como hipótesis; no se declaran axiomas.
   Las pruebas están redactadas pero su compilación requiere Lean 4. -/
namespace Estudio05

-- A. Voluntad, autonomía y derecho: no confundir capacidad con legitimidad.
structure Agency where
  desire : Prop
  selfDirection : Prop
  execution : Prop
  right : Prop

-- Elección de definición: voluntad activa, no mero deseo.
def Will (s : Agency) : Prop := s.desire ∧ s.selfDirection

theorem will_requires_volitional_autonomy (s : Agency) :
    Will s → s.selfDirection := fun h => h.2

def constrained : Agency := ⟨True, True, False, False⟩
theorem will_without_execution_or_right :
    Will constrained ∧ ¬ constrained.execution ∧ ¬ constrained.right := by
  exact ⟨⟨trivial, trivial⟩, fun h => h, fun h => h⟩

-- B. Factividad, anticipación e integración. No implica conocimiento innato.
structure Reflection where
  wrong : Prop
  knowsWrong : Prop
  directExperience : Prop
  chooses : Prop
  knowsOwnChoice : Prop
  integrates : Prop
  distress : Prop
  prefersWrong : Prop

def Factive (s : Reflection) : Prop :=
  (s.knowsWrong → s.wrong) ∧ (s.knowsOwnChoice → s.chooses)

def Anticipating : Reflection := ⟨True, True, False, False, False, True, False, False⟩
def Unmoved : Reflection := ⟨True, True, True, True, True, True, False, True⟩

theorem anticipation_consistent :
    Factive Anticipating ∧ Anticipating.knowsWrong ∧
      Anticipating.integrates ∧ ¬ Anticipating.directExperience := by
  exact ⟨⟨fun h => h, fun h => h⟩, trivial, trivial, fun h => h⟩

theorem self_knowledge_fixes_authorship (s : Reflection) (hf : Factive s)
    (h : s.knowsWrong ∧ s.knowsOwnChoice) : s.wrong ∧ s.chooses :=
  ⟨hf.1 h.1, hf.2 h.2⟩

theorem integration_not_necessarily_distress_or_motivation :
    Factive Unmoved ∧ Unmoved.knowsWrong ∧ Unmoved.knowsOwnChoice ∧
      Unmoved.integrates ∧ ¬ Unmoved.distress ∧ Unmoved.prefersWrong := by
  exact ⟨⟨fun h => h, fun h => h⟩, trivial, trivial, trivial, fun h => h, trivial⟩

-- C. Orden parcial de bienes. Escalas ordinales, no suma interpersonal.
structure Goods where
  existence : Nat
  experience : Nat
  autonomy : Nat
  integrity : Nat

def WeakBetter (x y : Goods) : Prop :=
  y.existence ≤ x.existence ∧ y.experience ≤ x.experience ∧
  y.autonomy ≤ x.autonomy ∧ y.integrity ≤ x.integrity

def Better (x y : Goods) : Prop := WeakBetter x y ∧ ¬ WeakBetter y x

theorem weak_trans {x y z : Goods} (hxy : WeakBetter x y) (hyz : WeakBetter y z) :
    WeakBetter x z :=
  ⟨Nat.le_trans hyz.1 hxy.1, Nat.le_trans hyz.2.1 hxy.2.1,
   Nat.le_trans hyz.2.2.1 hxy.2.2.1, Nat.le_trans hyz.2.2.2 hxy.2.2.2⟩

theorem better_irrefl (x : Goods) : ¬ Better x x := fun h => h.2 h.1

theorem better_trans {x y z : Goods} (hxy : Better x y) (hyz : Better y z) :
    Better x z := by
  refine ⟨weak_trans hxy.1 hyz.1, ?_⟩
  intro hzx
  exact hxy.2 (weak_trans hyz.1 hzx)

-- El principio racional sólo descarta alternativas dominadas conocidas y elegibles.
def RespectsDominance {A : Type} (feasible : A → Prop) (g : A → Goods)
    (knowsBetter : A → A → Prop) (chosen : A) : Prop :=
  ∀ a, feasible a → Better (g a) (g chosen) → knowsBetter a chosen → False

theorem no_known_dominated_choice {A : Type} {f : A → Prop} {g : A → Goods}
    {k : A → A → Prop} {c a : A} (r : RespectsDominance f g k c)
    (ha : f a) (hb : Better (g a) (g c)) (hk : k a c) : False := r a ha hb hk

-- Dos alternativas con compensación material/moral: ninguna domina a la otra.
def tradeoff (a : Bool) : Goods :=
  if a then ⟨1, 3, 1, 0⟩ else ⟨1, 1, 1, 2⟩

theorem tradeoff_incomparable :
    ¬ Better (tradeoff true) (tradeoff false) ∧
    ¬ Better (tradeoff false) (tradeoff true) := by
  constructor
  · intro h
    have hbad : 2 ≤ 0 := h.1.2.2.2
    exact (by decide : ¬ (2 ≤ 0)) hbad
  · intro h
    have hbad : 3 ≤ 1 := h.1.2.1
    exact (by decide : ¬ (3 ≤ 1)) hbad

theorem dominance_allows_moral_tradeoff :
    RespectsDominance (fun _ : Bool => True) tradeoff (fun _ _ => True) true := by
  intro a _ hb _
  cases a with
  | false => exact tradeoff_incomparable.2 hb
  | true => exact better_irrefl _ hb

-- D. Racionalidad práctica y motivación: puente explícito, no supuesto oculto.
def PracticalCoherence {A : Type} (feasible : A → Prop)
    (judgedBetter : A → A → Prop) (chosen : A) : Prop :=
  ∀ a, feasible a → judgedBetter a chosen → False

theorem moral_choice_conditional {A : Type} {f bad : A → Prop}
    {j : A → A → Prop} {c : A} (r : PracticalCoherence f j c)
    (bridge : bad c → ∃ a, f a ∧ j a c) : ¬ bad c := by
  intro hc
  obtain ⟨a, ha, hj⟩ := bridge hc
  exact r a ha hj

-- E. Justicia y mal menor: optimizar sobre alternativas legítimas y factibles.
def Admissible {A : Type} (f j : A → Prop) (a : A) : Prop := f a ∧ j a

def Optimum {A : Type} (f j : A → Prop) (loss : A → Nat) (c : A) : Prop :=
  Admissible f j c ∧ ∀ a, Admissible f j a → loss c ≤ loss a

theorem optimum_is_legitimate {A : Type} {f j : A → Prop} {loss : A → Nat}
    {c : A} (h : Optimum f j loss c) : j c := h.1.2

theorem empty_admissible_no_optimum {A : Type} {f j : A → Prop} {loss : A → Nat}
    (h : ∀ a, ¬ Admissible f j a) : ¬ ∃ c, Optimum f j loss c := by
  intro hex
  obtain ⟨c, hc⟩ := hex
  exact h c hc.1

-- El daño no desaparece por elegir el óptimo: coste residual sin falta evitable.
def tragedyLoss (a : Bool) : Nat := if a then 3 else 1

theorem unavoidable_loss_compatible_with_optimum :
    Optimum (fun _ : Bool => True) (fun _ => True) tragedyLoss false ∧
      0 < tragedyLoss false := by
  constructor
  · refine ⟨⟨trivial, trivial⟩, ?_⟩
    intro a _
    cases a <;> decide
  · decide

-- La necesidad y el beneficio no fijan por sí solos la legitimidad.
structure Situation where
  need : Prop
  benefit : Prop
  imposes : Prop
  independentGround : Prop
  permission : Prop

def NoArbitraryImposition (s : Situation) : Prop :=
  s.permission → s.imposes → s.independentGround

def needyDenied : Situation := ⟨True, True, True, False, False⟩
def needyAllowed : Situation := ⟨True, True, True, False, True⟩

theorem need_does_not_determine_permission :
    needyDenied.need ∧ needyAllowed.need ∧ needyDenied.benefit ∧
    needyAllowed.benefit ∧ ¬ needyDenied.permission ∧ needyAllowed.permission := by
  exact ⟨trivial, trivial, trivial, trivial, fun h => h, trivial⟩

theorem no_imposition_without_ground (s : Situation)
    (n : NoArbitraryImposition s) (hi : s.imposes) (hg : ¬ s.independentGround) :
    ¬ s.permission := fun hp => hg (n hp hi)

-- F. Hechos y normatividad: la adversidad sola no fija el deber.
structure Suffering where
  adverse : Prop
  reasonToAvoid : Prop

def factOnly : Suffering := ⟨True, False⟩
def normative : Suffering := ⟨True, True⟩

theorem adversity_not_sufficient_in_bare_model :
    factOnly.adverse ∧ normative.adverse ∧
    ¬ factOnly.reasonToAvoid ∧ normative.reasonToAvoid := by
  exact ⟨trivial, trivial, fun h => h, trivial⟩

#print axioms will_requires_volitional_autonomy
#print axioms anticipation_consistent
#print axioms integration_not_necessarily_distress_or_motivation
#print axioms better_trans
#print axioms dominance_allows_moral_tradeoff
#print axioms moral_choice_conditional
#print axioms empty_admissible_no_optimum
#print axioms unavoidable_loss_compatible_with_optimum
#print axioms no_imposition_without_ground
#print axioms adversity_not_sufficient_in_bare_model
end Estudio05
