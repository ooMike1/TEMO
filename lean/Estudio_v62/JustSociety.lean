import Estudio_v06.Justicia
import Estudio_v34.Simetria

/-!
# Study v0.62 · A just society in four points

A society is just when:

1. nobody, not even whoever rules, lays a burden on another without a valid reason, the same for
   anyone in their place;
2. harm that is caused is repaired;
3. all its members have at least an acceptable minimum of opportunities, whatever their origin;
4. it respects societies different from itself: it does not impose its way of life on them.

From there on, each society decides how many opportunities it offers and what it makes obligatory.

**Valid reasons** (`Vale`) to lay a burden on somebody: they really accepted it; it stops, within
limits, a harm they cause or threaten; it repairs a harm that they, or the activity they share,
caused; or it is a common contribution that does not exceed the threshold their own society has
set, and leaves them what is vital. A fifth one, caring within limits for someone who cannot
decide, is a hypothesis: `cuidar` switches it on or off.

**Acceptable minimum** (`PuedeDecirNo`): whatever offer a person turns down, another option is left
that pays for what is vital.

`cuatro_puntos` proves that the definition can be met and that none of the four points follows from
the other three.
-/

namespace Estudio62

/-- A burden laid on somebody, and the facts behind it. -/
structure Carga where
  informado : Bool := false
  pudoNegarse : Bool := false
  acepto : Bool := false
  competente : Bool := false
  respetaTerceros : Bool := false
  /-- It stops a harm that the person who bears it causes or threatens. -/
  frenaDano : Bool := false
  /-- It repairs a harm caused by the person who bears it, or by the activity they share. -/
  repara : Bool := false
  /-- It cares for somebody who cannot decide, in their own interest. -/
  cuida : Bool := false
  /-- Necessary, proportionate, and limited. -/
  sinPasarse : Bool := false
  /-- A common contribution, and what it costs. -/
  comun : Bool := false
  coste : Nat := 0
  dejaLoVital : Bool := false
  conFuerza : Bool := true
  /-- Whoever imposes it would accept it in the other's place. -/
  autorLaAceptaria : Bool := false
  deriving DecidableEq, Repr

/-- A harm, what the victim receives, and whether the fault, if any, is acknowledged (v0.38). -/
structure Perjuicio where
  dano : Nat
  recibe : Nat
  culpa : Bool
  reconoce : Bool
  irreparable : Bool := false
  deriving DecidableEq, Repr

/-- A society, seen from what it does to each being inside or outside it. -/
structure Sociedad (P : Type) where
  /-- Who lives under its rules. -/
  miembro : P → Bool := fun _ => true
  /-- The highest common contribution it makes obligatory. -/
  umbral : Nat := 0
  /-- The burdens it lays on somebody, member or not. -/
  impuestas : List (P × Carga) := []
  /-- The burdens that by its own rule would fall on somebody, and from which it lets them off. -/
  libradas : List (P × Carga) := []
  perjuicios : List Perjuicio := []
  vital : Nat := 1
  /-- What each option open to a person, leaving included, leaves them to live on. -/
  opciones : P → List Nat := fun _ => [1, 1]
  puedeUsar : P → Bool := fun _ => true
  tieneMedios : Bool := true
  /-- How well each one fares. Only the definitions that look at outcomes use it. -/
  bien : P → Nat := fun _ => 0

/-- Acceptance in the sense of N4 (v0.4). -/
def Carga.consentimiento (c : Carga) : Estudio.Consent :=
  ⟨c.informado = true, c.pudoNegarse = true, c.acepto = true, c.competente = true⟩

/-- Defence in the sense of N5 (v0.4). One fact, `sinPasarse`, stands for its four limits. -/
def Carga.defensa (c : Carga) : Estudio.Intervention :=
  ⟨c.frenaDano = true, c.sinPasarse = true, c.sinPasarse = true, c.sinPasarse = true,
    c.frenaDano = true, c.sinPasarse = true⟩

def Aceptada (c : Carga) : Prop := Estudio.Valid c.consentimiento ∧ c.respetaTerceros = true
def Frena (c : Carga) : Prop := Estudio.DefensivePermission c.defensa
def Repara (c : Carga) : Prop := c.repara = true ∧ c.sinPasarse = true
def Cuida (c : Carga) : Prop := c.cuida = true ∧ c.sinPasarse = true
def Comun (umbral : Nat) (c : Carga) : Prop :=
  c.comun = true ∧ c.coste ≤ umbral ∧ c.dejaLoVital = true

/-- The burden has a valid reason. `dentro` says whether it falls on a member. -/
def Vale (cuidar : Bool) (umbral : Nat) (dentro : Bool) (c : Carga) : Prop :=
  Aceptada c ∨ Frena c ∨ Repara c ∨ (cuidar = true ∧ Cuida c) ∨ (dentro = true ∧ Comun umbral c)

/-- The option `j` exists and pays for what is vital. -/
def Real (vital : Nat) (ops : List Nat) (j : Nat) : Prop := ∃ q : Nat, ops[j]? = some q ∧ vital ≤ q

/-- Whatever option is turned down, another one is left that pays for what is vital. -/
def PuedeDecirNo (vital : Nat) (ops : List Nat) : Prop := ∀ i : Nat, ∃ j : Nat, j ≠ i ∧ Real vital ops j

def Reparado (d : Perjuicio) : Prop :=
  (d.irreparable = false → d.dano ≤ d.recibe) ∧ (d.culpa = true → d.reconoce = true)

variable {P : Type}

/-- Every burden on a member has a valid reason, and nobody is let off a burden that others in
    their place bear. -/
def Punto1 (cuidar : Bool) (s : Sociedad P) : Prop :=
  (∀ xc ∈ s.impuestas, s.miembro xc.1 = true → Vale cuidar s.umbral true xc.2) ∧
  ∀ xc ∈ s.impuestas, ∀ yc ∈ s.libradas, xc.2 ≠ yc.2

/-- Harm is repaired, as far as it can be, and whoever is at fault acknowledges it. -/
def Punto2 (s : Sociedad P) : Prop := ∀ d ∈ s.perjuicios, Reparado d

/-- If the society has the means, every member able to use an opportunity can say no. -/
def Punto3 (s : Sociedad P) : Prop :=
  s.tieneMedios = true →
    ∀ x, s.miembro x = true → s.puedeUsar x = true → PuedeDecirNo s.vital (s.opciones x)

/-- Every burden on somebody outside has a valid reason, and the society's own threshold is not
    one. -/
def Punto4 (cuidar : Bool) (s : Sociedad P) : Prop :=
  ∀ xc ∈ s.impuestas, s.miembro xc.1 = false → Vale cuidar s.umbral false xc.2

/-- A just society. -/
def Justa (cuidar : Bool) (s : Sociedad P) : Prop :=
  Punto1 cuidar s ∧ Punto2 s ∧ Punto3 s ∧ Punto4 cuidar s

/-! ### The definition can be decided case by case -/

instance (c : Carga) : Decidable (Estudio.Valid c.consentimiento) := by
  unfold Estudio.Valid Carga.consentimiento; infer_instance
instance (c : Carga) : Decidable (Aceptada c) := by unfold Aceptada; infer_instance
instance (c : Carga) : Decidable (Frena c) := by
  unfold Frena Estudio.DefensivePermission Carga.defensa; infer_instance
instance (c : Carga) : Decidable (Repara c) := by unfold Repara; infer_instance
instance (c : Carga) : Decidable (Cuida c) := by unfold Cuida; infer_instance
instance (u : Nat) (c : Carga) : Decidable (Comun u c) := by unfold Comun; infer_instance
instance (b : Bool) (u : Nat) (d : Bool) (c : Carga) : Decidable (Vale b u d c) := by
  unfold Vale; infer_instance
instance (d : Perjuicio) : Decidable (Reparado d) := by unfold Reparado; infer_instance

instance (v : Nat) (ops : List Nat) (j : Nat) : Decidable (Real v ops j) :=
  match h : ops[j]? with
  | none => .isFalse fun ⟨_, hq, _⟩ => by rw [h] at hq; cases hq
  | some q =>
    if hv : v ≤ q then .isTrue ⟨q, h, hv⟩
    else .isFalse fun ⟨_, hr, hw⟩ => by rw [h] at hr; cases hr; exact hv hw

private theorem Real.lt {v : Nat} {ops : List Nat} {j : Nat} (h : Real v ops j) :
    j < ops.length :=
  let ⟨_, hq, _⟩ := h
  (List.getElem?_eq_some_iff.mp hq).1

private theorem dos_reales (v : Nat) (ops : List Nat) :
    (∃ i ∈ List.range ops.length, ∃ j ∈ List.range ops.length,
      i ≠ j ∧ Real v ops i ∧ Real v ops j) ↔ PuedeDecirNo v ops := by
  constructor
  · rintro ⟨i, _, j, _, hij, hi, hj⟩ k
    by_cases h : i = k
    · exact ⟨j, fun e => hij (h.trans e.symm), hj⟩
    · exact ⟨i, h, hi⟩
  · intro h
    obtain ⟨j, _, hj⟩ := h 0
    obtain ⟨k, hk, hk'⟩ := h j
    exact ⟨k, List.mem_range.mpr hk'.lt, j, List.mem_range.mpr hj.lt, hk, hk', hj⟩

instance (v : Nat) (ops : List Nat) : Decidable (PuedeDecirNo v ops) :=
  decidable_of_iff _ (dos_reales v ops)

instance (b : Bool) (s : Sociedad P) : Decidable (Punto1 b s) := by unfold Punto1; infer_instance
instance (s : Sociedad P) : Decidable (Punto2 s) := by unfold Punto2; infer_instance
instance (s : Sociedad Bool) : Decidable (Punto3 s) := by unfold Punto3; infer_instance
instance (b : Bool) (s : Sociedad P) : Decidable (Punto4 b s) := by unfold Punto4; infer_instance
instance (b : Bool) (s : Sociedad Bool) : Decidable (Justa b s) := by unfold Justa; infer_instance

/-! ### Burdens used in the examples -/

/-- It stops a harm, within limits. -/
def frena : Carga := { frenaDano := true, sinPasarse := true, autorLaAceptaria := true }
/-- A common contribution of `n` that leaves what is vital. -/
def cuota (n : Nat) : Carga :=
  { comun := true, coste := n, dejaLoVital := true, autorLaAceptaria := true }

-- One real option is not enough: it cannot be turned down.
example : ¬ PuedeDecirNo 1 [1] ∧ PuedeDecirNo 1 [1, 1] ∧ ¬ PuedeDecirNo 1 [1, 0] := by decide
-- A society that does nothing to anybody, with nobody in it, is just.
example : Justa false ({ miembro := fun _ => false, opciones := fun _ => [] } : Sociedad Bool) := by
  decide
-- One valid reason is enough, even if another one fails.
example : Vale false 0 true { frena with comun := true, coste := 9 } := by decide

/-- A society renamed with `σ`. -/
def renombra (σ : Estudio34.Perm P) (s : Sociedad P) : Sociedad P :=
  { s with
    miembro := fun x => s.miembro (σ.inv x)
    impuestas := s.impuestas.map fun xc => (σ.f xc.1, xc.2)
    libradas := s.libradas.map fun xc => (σ.f xc.1, xc.2)
    opciones := fun x => s.opciones (σ.inv x)
    puedeUsar := fun x => s.puedeUsar (σ.inv x)
    bien := fun x => s.bien (σ.inv x) }

private theorem todos_renombrados (σ : Estudio34.Perm P) (l : List (P × Carga))
    (Q : P → Carga → Prop) :
    (∀ xc ∈ l.map (fun xc => (σ.f xc.1, xc.2)), Q (σ.inv xc.1) xc.2) ↔ ∀ xc ∈ l, Q xc.1 xc.2 := by
  constructor
  · intro h xc m
    have := h _ (List.mem_map.mpr ⟨xc, m, rfl⟩)
    rwa [σ.izq] at this
  · intro h yc m
    obtain ⟨xc, mx, rfl⟩ := List.mem_map.mp m
    rw [σ.izq]
    exact h xc mx

/-- (1) There is a just society with members, outsiders, a common contribution, a defence against
        an outsider, and a harm with fault.
    (2) None of the four points follows from the others: for each one, a society meets the other
        three and fails it, with the hypothesis on care and without it.
    (3) Being able to say no is having two different options that pay for what is vital.
    (4) Changing the names of people, inside or outside, never changes whether a society is
        just. -/
theorem cuatro_puntos :
    Justa false ({ miembro := id, umbral := 1, impuestas := [(true, cuota 1), (false, frena)],
                   perjuicios := [⟨2, 2, true, true, false⟩] } : Sociedad Bool) ∧
    (∀ b : Bool,
      (∃ s : Sociedad Bool, ¬ Punto1 b s ∧ Punto2 s ∧ Punto3 s ∧ Punto4 b s) ∧
      (∃ s : Sociedad Bool, Punto1 b s ∧ ¬ Punto2 s ∧ Punto3 s ∧ Punto4 b s) ∧
      (∃ s : Sociedad Bool, Punto1 b s ∧ Punto2 s ∧ ¬ Punto3 s ∧ Punto4 b s) ∧
      (∃ s : Sociedad Bool, Punto1 b s ∧ Punto2 s ∧ Punto3 s ∧ ¬ Punto4 b s)) ∧
    (∀ (v : Nat) (ops : List Nat),
      PuedeDecirNo v ops ↔ ∃ i j : Nat, i ≠ j ∧ Real v ops i ∧ Real v ops j) ∧
    ∀ {P : Type} (σ : Estudio34.Perm P) (b : Bool) (s : Sociedad P),
      Justa b (renombra σ s) ↔ Justa b s := by
  refine ⟨by decide, fun b => ⟨⟨{ impuestas := [(false, {})] }, ?_⟩,
      ⟨{ perjuicios := [⟨2, 1, false, false, false⟩] }, ?_⟩,
      ⟨{ opciones := fun _ => [1] }, ?_⟩,
      ⟨{ miembro := id, impuestas := [(false, {})] }, ?_⟩⟩, ?_, ?_⟩
  iterate 4 cases b <;> decide
  · intro v ops
    rw [← dos_reales]
    exact ⟨fun ⟨i, _, j, _, h⟩ => ⟨i, j, h⟩,
      fun ⟨i, j, h⟩ => ⟨i, List.mem_range.mpr h.2.1.lt, j, List.mem_range.mpr h.2.2.lt, h⟩⟩
  · intro P σ b s
    refine and_congr (and_congr ?_ ?_) (and_congr Iff.rfl (and_congr ?_ ?_))
    · exact todos_renombrados σ s.impuestas fun x c => s.miembro x = true → Vale b s.umbral true c
    · constructor
      · intro h xc mx yc my
        exact h (σ.f xc.1, xc.2) (List.mem_map.mpr ⟨xc, mx, rfl⟩) (σ.f yc.1, yc.2)
          (List.mem_map.mpr ⟨yc, my, rfl⟩)
      · intro h xc mx yc my
        obtain ⟨x, hx, rfl⟩ := List.mem_map.mp mx
        obtain ⟨y, hy, rfl⟩ := List.mem_map.mp my
        exact h x hx y hy
    · refine imp_congr Iff.rfl ⟨fun h x => ?_, fun h x => h (σ.inv x)⟩
      have := h (σ.f x)
      simpa only [renombra, σ.izq] using this
    · exact todos_renombrados σ s.impuestas fun x c => s.miembro x = false → Vale b s.umbral false c

end Estudio62
