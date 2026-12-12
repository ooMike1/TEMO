import Estudio_v32.MenosMalo

-- Estudio v0.35 · Libertad propia (N3) contra «no desperdiciar».
-- El estudio usa a la vez «no desperdiciar» (Pareto débil) y la protección de una esfera personal
-- donde decide cada uno (N3). Aquí se formaliza el choque general descubierto por Amartya Sen
-- (1970): con preferencias individuales racionales pero entrometidas, ambos principios chocan y no
-- dejan ninguna opción sin superar.

namespace Estudio35

/-- «No desperdiciar» (Pareto débil): si todas las personas prefieren estrictamente `x` a `y`,
entonces `x` es mejor que `y`. -/
def NoDesperdiciar {P O : Type} (pref : P → O → O → Prop) (mejor : O → O → Prop) : Prop :=
  ∀ x y, (∀ i, pref i x y) → mejor x y

/-- La persona `i` decide sobre el par `(x, y)` (esfera personal de N3): su preferencia estricta
fija la comparación moral entre `x` e `y` en ambos sentidos. -/
def Decisivo {P O : Type} (pref : P → O → O → Prop) (mejor : O → O → Prop)
    (i : P) (x y : O) : Prop :=
  (pref i x y → mejor x y) ∧ (pref i y x → mejor y x)

/-- Orden estricto racional sobre las opciones: irreflexivo, transitivo y total entre distintos. -/
def OrdenEstricto {O : Type} (r : O → O → Prop) : Prop :=
  (∀ x, ¬ r x x) ∧ (∀ x y z, r x y → r y z → r x z) ∧ (∀ x y, x ≠ y → r x y ∨ r y x)

/-- Un estado es óptimo de Pareto si ningún otro estado es preferido estrictamente por todos. -/
def OptimoPareto {P O : Type} (pref : P → O → O → Prop) (x : O) : Prop :=
  ∀ y, ¬ ∀ i, pref i y x

/-- En el producto `Bool × Bool`, Ana (`true`) decide su coordenada y Bruno (`false`) la suya.
Una relación `mejor` respeta las esferas privadas de ambos si cada uno decide cuando sólo cambia
su propia coordenada. -/
def RespetaEsferas (pref : Bool → (Bool × Bool) → (Bool × Bool) → Prop)
    (mejor : (Bool × Bool) → (Bool × Bool) → Prop) : Prop :=
  (∀ b, Decisivo pref mejor true (true, b) (false, b)) ∧
  (∀ a, Decisivo pref mejor false (a, true) (a, false))

/-- Puntuaciones en el perfil entrometido sobre `Bool × Bool` (dilema de esferas privadas): cada uno
prefiere elegir `true` en su propia esfera, pero le importa aún más que el otro elija `false`. -/
def valorEntrometido : Bool → (Bool × Bool) → Nat
  | true,  (true,  false) => 3
  | true,  (false, false) => 2
  | true,  (true,  true)  => 1
  | true,  (false, true)  => 0
  | false, (false, true)  => 3
  | false, (false, false) => 2
  | false, (true,  true)  => 1
  | false, (true,  false) => 0

/-- Preferencias estrictas del perfil entrometido. -/
abbrev prefEntrometido (i : Bool) (x y : Bool × Bool) : Prop :=
  valorEntrometido i y < valorEntrometido i x

/-- (1) Teorema general de Sen con 3 opciones (pares con extremo común): si `a` decide `(x, y)` y
prefiere `x`, `b` decide `(y, z)` y prefiere `y`, y todos prefieren `z` a `x`, entonces bajo «no
desperdiciar» no hay ninguna opción no superada en `[x, y, z]`. (2) Teorema general de Sen con 4
opciones (pares disjuntos): si `a` decide `(x, y)` y prefiere `x`, `b` decide `(z, w)` y prefiere
`z`, todos prefieren `y` a `z` y todos prefieren `w` a `x`, no hay opción no superada en
`[x, y, z, w]`. (3) En `Bool × Bool`, el perfil entrometido consta de órdenes estrictos racionales
para ambos agentes, y ninguna relación que respete las dos esferas privadas (N3) y «no desperdiciar»
deja alguna opción sin superar. -/
theorem choque_libertad_y_pareto :
    (∀ {P O : Type} (pref : P → O → O → Prop) (mejor : O → O → Prop)
        (a b : P) (x y z : O),
      NoDesperdiciar pref mejor →
      Decisivo pref mejor a x y → Decisivo pref mejor b y z →
      pref a x y → pref b y z → (∀ i, pref i z x) →
      ¬ ∃ m, Estudio32.MejorConocido (· ∈ [x, y, z]) mejor m) ∧
    (∀ {P O : Type} (pref : P → O → O → Prop) (mejor : O → O → Prop)
        (a b : P) (x y z w : O),
      NoDesperdiciar pref mejor →
      Decisivo pref mejor a x y → Decisivo pref mejor b z w →
      pref a x y → pref b z w → (∀ i, pref i y z) → (∀ i, pref i w x) →
      ¬ ∃ m, Estudio32.MejorConocido (· ∈ [x, y, z, w]) mejor m) ∧
    ((∀ i, OrdenEstricto (prefEntrometido i)) ∧
      ∀ mejor, NoDesperdiciar prefEntrometido mejor →
        RespetaEsferas prefEntrometido mejor →
        ¬ ∃ m, Estudio32.MejorConocido (fun _ => True) mejor m) := by
  refine ⟨fun pref mejor a b x y z pareto da db hxy hyz hzx ⟨m, hm, hns⟩ => ?_,
    fun pref mejor a b x y z w pareto da db hxy hzw hyz hwx ⟨m, hm, hns⟩ => ?_,
    ⟨fun i => ⟨fun _ h => Nat.lt_irrefl _ h, fun _ _ _ h1 h2 => Nat.lt_trans h2 h1,
        fun x y hne => by
          cases i <;> rcases x with ⟨x1, x2⟩ <;> rcases y with ⟨y1, y2⟩ <;>
            cases x1 <;> cases x2 <;> cases y1 <;> cases y2 <;>
            first | exact absurd rfl hne | exact .inl (by decide) | exact .inr (by decide)⟩,
      fun mejor pareto ⟨dA, dB⟩ ⟨m, _, hns⟩ => ?_⟩⟩
  · cases hm with
    | head => exact hns z (.tail _ (.tail _ (.head _))) (pareto z x hzx)
    | tail _ hm =>
      cases hm with
      | head => exact hns x (.head _) (da.1 hxy)
      | tail _ hm =>
        cases hm with
        | head => exact hns y (.tail _ (.head _)) (db.1 hyz)
        | tail _ hm => nomatch hm
  · cases hm with
    | head => exact hns w (.tail _ (.tail _ (.tail _ (.head _)))) (pareto w x hwx)
    | tail _ hm =>
      cases hm with
      | head => exact hns x (.head _) (da.1 hxy)
      | tail _ hm =>
        cases hm with
        | head => exact hns y (.tail _ (.head _)) (pareto y z hyz)
        | tail _ hm =>
          cases hm with
          | head => exact hns z (.tail _ (.tail _ (.head _))) (db.1 hzw)
          | tail _ hm => nomatch hm
  · rcases m with ⟨a, b⟩
    cases a <;> cases b
    · -- (false, false) es superado por (true, false) en la esfera de Ana
      exact hns (true, false) trivial ((dA false).1 (by decide))
    · -- (false, true) es superado por (true, true) en la esfera de Ana
      exact hns (true, true) trivial ((dA true).1 (by decide))
    · -- (true, false) es superado por (true, true) en la esfera de Bruno
      exact hns (true, true) trivial ((dB true).1 (by decide))
    · -- (true, true) es superado por (false, false) por «no desperdiciar»
      exact hns (false, false) trivial
        (pareto (false, false) (true, true) (fun i => by cases i <;> decide))

end Estudio35
