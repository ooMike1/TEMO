import Estudio_v35.Choque

-- Estudio v0.35 · Tolerancia: cuándo caben juntas la libertad propia (N3) y «no desperdiciar».
-- El choque de Sen no ocurre con cualesquiera preferencias: si al menos una de las dos personas
-- es tolerante (sólo valora su propia esfera y no se entromete en la del otro), las esferas
-- privadas y «no desperdiciar» son siempre compatibles y dejan una opción sin superar.

namespace Estudio35

/-- Una persona `i` es tolerante en su coordenada `coord` si su preferencia depende únicamente de
lo que ocurre en su propia esfera, según un orden estricto propio `propio`. -/
def Tolerante {O X : Type} (coord : O → X) (propio : X → X → Prop)
    (pref : O → O → Prop) : Prop :=
  ∀ x y, pref x y ↔ propio (coord x) (coord y)

/-- Relación mínima que recoge únicamente las esferas privadas de Ana y Bruno en `A × B` y «no
desperdiciar» (Pareto débil). -/
def mejorMinimo {A B : Type} (pref : Bool → (A × B) → (A × B) → Prop)
    (x y : A × B) : Prop :=
  (∀ i, pref i x y) ∨
  (x.2 = y.2 ∧ pref true x y) ∨
  (x.1 = y.1 ∧ pref false x y)

/-- Equilibrio de Nash en `A × B`: ni Ana mejora cambiando sólo su primera coordenada ni Bruno
mejora cambiando sólo su segunda coordenada. -/
def Equilibrio {A B : Type} (pref : Bool → (A × B) → (A × B) → Prop) (s : A × B) : Prop :=
  (∀ a', ¬ pref true (a', s.2) s) ∧ (∀ b', ¬ pref false (s.1, b') s)

/-- (1) Si Ana es tolerante (sólo le importa su propia coordenada `A`, con una opción propia óptima
`a*` que nada supera) y Bruno tiene una mejor respuesta `b*` cuando Ana elige `a*`, entonces en
`mejorMinimo` —que cumple a la vez «no desperdiciar» y las esferas privadas de ambos— el estado
`(a*, b*)` queda sin superar, es óptimo de Pareto y es equilibrio de Nash, aunque Bruno sea
entrometido. (2) En particular, cuando ambos son tolerantes con óptimos propios `a*` y `b*`, el
estado `(a*, b*)` cumple todas esas propiedades a la vez. (3) Por tanto, el choque entre N3 y «no
desperdiciar» exige que al menos dos personas se entrometan a la vez. -/
theorem tolerancia_concilia :
    (∀ {A B : Type} (pref : Bool → (A × B) → (A × B) → Prop)
        (propioA : A → A → Prop) (a0 : A) (b0 : B),
      Tolerante Prod.fst propioA (pref true) →
      (∀ a, ¬ propioA a a0) →
      (∀ b, ¬ pref false (a0, b) (a0, b0)) →
      NoDesperdiciar pref (mejorMinimo pref) ∧
      (∀ b a1 a2, Decisivo pref (mejorMinimo pref) true (a1, b) (a2, b)) ∧
      (∀ a b1 b2, Decisivo pref (mejorMinimo pref) false (a, b1) (a, b2)) ∧
      Estudio32.MejorConocido (fun _ => True) (mejorMinimo pref) (a0, b0) ∧
      OptimoPareto pref (a0, b0) ∧
      Equilibrio pref (a0, b0)) ∧
    (∀ {A B : Type} (pref : Bool → (A × B) → (A × B) → Prop)
        (propioA : A → A → Prop) (propioB : B → B → Prop) (a0 : A) (b0 : B),
      Tolerante Prod.fst propioA (pref true) →
      Tolerante Prod.snd propioB (pref false) →
      (∀ a, ¬ propioA a a0) →
      (∀ b, ¬ propioB b b0) →
      Estudio32.MejorConocido (fun _ => True) (mejorMinimo pref) (a0, b0) ∧
      OptimoPareto pref (a0, b0) ∧
      Equilibrio pref (a0, b0)) := by
  have uno : ∀ {A B : Type} (pref : Bool → (A × B) → (A × B) → Prop)
      (propioA : A → A → Prop) (a0 : A) (b0 : B),
      Tolerante Prod.fst propioA (pref true) →
      (∀ a, ¬ propioA a a0) →
      (∀ b, ¬ pref false (a0, b) (a0, b0)) →
      NoDesperdiciar pref (mejorMinimo pref) ∧
      (∀ b a1 a2, Decisivo pref (mejorMinimo pref) true (a1, b) (a2, b)) ∧
      (∀ a b1 b2, Decisivo pref (mejorMinimo pref) false (a, b1) (a, b2)) ∧
      Estudio32.MejorConocido (fun _ => True) (mejorMinimo pref) (a0, b0) ∧
      OptimoPareto pref (a0, b0) ∧
      Equilibrio pref (a0, b0) := by
    intro A B pref propioA a0 b0 tolA optA optB
    have noPar : OptimoPareto pref (a0, b0) := fun y hall =>
      optA y.1 ((tolA y (a0, b0)).mp (hall true))
    have noSup : Estudio32.MejorConocido (fun _ => True) (mejorMinimo pref) (a0, b0) := by
      refine ⟨trivial, fun y _ h => ?_⟩
      rcases h with hall | ⟨_, hA⟩ | ⟨h1, hB⟩
      · exact noPar y hall
      · exact optA y.1 ((tolA y (a0, b0)).mp hA)
      · rcases y with ⟨ya, yb⟩
        have hEq : ya = a0 := h1
        rw [hEq] at hB
        exact optB yb hB
    have eqN : Equilibrio pref (a0, b0) :=
      ⟨fun a' h => optA a' ((tolA (a', b0) (a0, b0)).mp h), optB⟩
    exact ⟨fun _ _ h => .inl h,
      fun _ _ _ => ⟨fun h => .inr (.inl ⟨rfl, h⟩), fun h => .inr (.inl ⟨rfl, h⟩)⟩,
      fun _ _ _ => ⟨fun h => .inr (.inr ⟨rfl, h⟩), fun h => .inr (.inr ⟨rfl, h⟩)⟩,
      noSup, noPar, eqN⟩
  refine ⟨uno, fun pref propioA propioB a0 b0 tolA tolB optA optB => ?_⟩
  have h := uno pref propioA a0 b0 tolA optA (fun b hB => optB b ((tolB (a0, b) (a0, b0)).mp hB))
  exact ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

end Estudio35
