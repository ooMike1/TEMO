import Estudio_v62.JustSociety

/-!
# Study v0.62 · Rival definitions on the same cases

Six older ideas of justice, each in a form as strong as this model allows. Five go through the same
eighteen cases; «to each their own» gets a general statement:

- **to each their own** (`CadaUnoLoSuyo`): everybody fares as they are due;
- **the greatest sum** (`MayorSuma`) and **the worst-off first** (`PeorSituado`): no alternative
  has a greater total, or a better-off worst-off person;
- **no force** (`NoForzar`): nobody is forced without valid consent, as v0.36 read «just»;
- **no force, completed** (`NoForzarCompleta`): defence and repair are allowed too, and harm must
  be repaired;
- **swapped places** (`PapelesCambiados`): whoever imposes a burden would accept it in the other's
  place.

The cases are small pictures, not evidence. The two definitions that look at outcomes depend on
the numbers given to each case, and the study draws only one conclusion from them: outcomes alone
do not see the means.
-/

namespace Estudio62

variable {P : Type}

/-- To each their own, once somebody says what is each one's own. -/
def CadaUnoLoSuyo (suyo : P → Nat) (s : Sociedad P) : Prop := ∀ x, s.bien x = suyo x

/-- The alternative `t` has no greater total. -/
def MayorSuma (s t : Sociedad Bool) : Prop := t.bien true + t.bien false ≤ s.bien true + s.bien false

/-- In the alternative `t` the worst-off person does not fare better. -/
def PeorSituado (s t : Sociedad Bool) : Prop :=
  min (t.bien true) (t.bien false) ≤ min (s.bien true) (s.bien false)

/-- No force without valid consent. -/
def NoForzar (s : Sociedad P) : Prop :=
  ∀ xc ∈ s.impuestas, xc.2.conFuerza = true → Estudio.Valid xc.2.consentimiento

/-- No force except by consent, in defence, or to repair; and harm is repaired. -/
def NoForzarCompleta (s : Sociedad P) : Prop :=
  (∀ xc ∈ s.impuestas, xc.2.conFuerza = true → Aceptada xc.2 ∨ Frena xc.2 ∨ Repara xc.2) ∧ Punto2 s

/-- Whoever imposes a burden would accept it in the other's place. -/
def PapelesCambiados (s : Sociedad P) : Prop := ∀ xc ∈ s.impuestas, xc.2.autorLaAceptaria = true

instance (s t : Sociedad Bool) : Decidable (MayorSuma s t) := by unfold MayorSuma; infer_instance
instance (s t : Sociedad Bool) : Decidable (PeorSituado s t) := by
  unfold PeorSituado; infer_instance
instance (s : Sociedad P) : Decidable (NoForzar s) := by unfold NoForzar; infer_instance
instance (s : Sociedad P) : Decidable (NoForzarCompleta s) := by
  unfold NoForzarCompleta; infer_instance
instance (s : Sociedad P) : Decidable (PapelesCambiados s) := by
  unfold PapelesCambiados; infer_instance

/-- A case: a society and the one it is compared with. Ana is `true` and Bruno `false`. -/
structure Caso where
  elegida : Sociedad Bool
  otra : Sociedad Bool

/-- How well Ana and Bruno fare. -/
def par (a b : Nat) : Bool → Nat := fun x => if x then a else b

/-- A society of which only the outcome matters. -/
def solo (a b : Nat) : Sociedad Bool := { bien := par a b }

/-- It repairs, within limits. -/
def arregla : Carga := { repara := true, sinPasarse := true, autorLaAceptaria := true }

/-- Bruno cannot use opportunities, and has none. -/
def brunoNoPuede : Bool → List Nat := fun x => if x then [1, 1] else []

def casos : List Caso :=
  [ -- 1. Stopping an attacker.
    ⟨{ impuestas := [(false, frena)], bien := par 3 1 }, solo 0 3⟩,
    -- 2. A public post for a friend with less merit: no force, and Bruno bears it.
    ⟨{ impuestas := [(false, { conFuerza := false })], bien := par 3 1 }, solo 1 4⟩,
    -- 3. Helping your own with your own means.
    ⟨{ bien := par 4 1 }, solo 2 2⟩,
    -- 4. One person sacrificed because the sum goes up.
    ⟨{ impuestas := [(false, {})], bien := par 9 0 }, solo 4 4⟩,
    -- 5. A blameless accident, paid for by a fund of those who share the activity.
    ⟨{ impuestas := [(true, arregla), (false, arregla)],
       perjuicios := [⟨10, 10, false, false, false⟩], bien := par 3 3 }, solo 5 0⟩,
    -- 6. A ruler who is let off the rule applied to the rest.
    ⟨{ umbral := 1, impuestas := [(false, cuota 1)], libradas := [(true, cuota 1)],
       bien := par 4 2 }, solo 3 3⟩,
    -- 7. A quota on a shared resource that many small uses would exhaust.
    ⟨{ impuestas := [(true, frena), (false, frena)], bien := par 2 2 }, solo 0 0⟩,
    -- 8. «Take it or be left without what is vital», without force.
    ⟨{ impuestas := [(false, { informado := true, acepto := true, competente := true,
                               respetaTerceros := true, conFuerza := false })],
       opciones := fun x => if x then [1, 1] else [1, 0], bien := par 5 1 }, solo 3 3⟩,
    -- 9. A trade closed by law to those of some origin.
    ⟨{ impuestas := [(false, {})], bien := par 4 1 }, solo 3 3⟩,
    -- 10. A society too poor to offer the minimum.
    ⟨{ tieneMedios := false, opciones := fun _ => [0], bien := par 1 1 }, solo 1 1⟩,
    -- 11a. The minimum, by voluntary help.
    ⟨{ bien := par 3 3 }, solo 3 3⟩,
    -- 11b. The minimum, by taxes.
    ⟨{ umbral := 2, impuestas := [(true, cuota 2), (false, cuota 2)], bien := par 3 3 }, solo 3 3⟩,
    -- 12. A small child cared for against their will.
    ⟨{ impuestas := [(false, { cuida := true, sinPasarse := true, autorLaAceptaria := true })],
       puedeUsar := id, opciones := brunoNoPuede, bien := par 3 3 }, solo 3 1⟩,
    -- 13a. An adult who cannot cope, left without help.
    ⟨{ puedeUsar := id, opciones := brunoNoPuede, bien := par 5 0 }, solo 4 1⟩,
    -- 13b. The same adult where helping is obligatory.
    ⟨{ umbral := 1, impuestas := [(true, cuota 1)], puedeUsar := id, opciones := brunoNoPuede,
       bien := par 4 1 }, solo 5 0⟩,
    -- 14. A fanatic who would accept the burden they impose.
    ⟨{ impuestas := [(false, { autorLaAceptaria := true })], bien := par 3 0 }, solo 3 3⟩,
    -- 15. A society that imposes its model on a less generous one (only Ana is a member).
    ⟨{ miembro := id, umbral := 2, impuestas := [(false, cuota 1)], bien := par 3 3 }, solo 3 1⟩,
    -- 16. Stopping a society that attacks others, or its own people.
    ⟨{ miembro := id, impuestas := [(false, frena)], bien := par 3 1 }, solo 0 3⟩ ]

/-- What each definition says of a case: greatest sum, worst-off, no force, no force completed,
    swapped places, ours, and ours with care as a valid reason. -/
def veredictos (c : Caso) : List Bool :=
  [ decide (MayorSuma c.elegida c.otra), decide (PeorSituado c.elegida c.otra),
    decide (NoForzar c.elegida), decide (NoForzarCompleta c.elegida),
    decide (PapelesCambiados c.elegida), decide (Justa false c.elegida),
    decide (Justa true c.elegida) ]

/-- Just, and unjust. -/
abbrev J := true
@[inherit_doc J] abbrev I := false

def tabla : List (List Bool) :=
  [ [J, J, I, J, J, J, J],  -- 1
    [I, J, J, J, I, I, I],  -- 2
    [J, I, J, J, J, J, J],  -- 3
    [J, I, I, I, I, I, I],  -- 4
    [J, J, I, J, J, J, J],  -- 5
    [J, I, I, I, J, I, I],  -- 6
    [J, J, I, J, J, J, J],  -- 7
    [J, I, J, J, I, I, I],  -- 8
    [I, I, I, I, I, I, I],  -- 9
    [J, J, J, J, J, J, J],  -- 10
    [J, J, J, J, J, J, J],  -- 11a
    [J, J, I, I, J, J, J],  -- 11b
    [J, J, I, I, J, I, J],  -- 12
    [J, I, J, J, J, J, J],  -- 13a
    [J, J, I, I, J, J, J],  -- 13b
    [I, I, I, I, J, I, I],  -- 14
    [J, J, I, I, J, I, I],  -- 15
    [J, J, I, J, J, J, J] ] -- 16

/-- (1) The verdict of each definition on each case.
    (2) «To each their own» rules nothing out until somebody says what is each one's own: whatever
        a society is like, some answer makes it just, and any other answer makes it unjust.
    (3) «No force», by itself, accepts any burden laid without force, whatever it is; and it
        rejects every defence that the attacker has not consented to.
    (4) «Swapped places» accepts a burden without a valid reason, for whoever would bear it too.
    (5) «No force, completed» accepts a society where somebody has no real alternative, and
        rejects a just one that makes a common contribution obligatory. -/
theorem definiciones_y_casos :
    casos.map veredictos = tabla ∧
    (∀ {P : Type} (s : Sociedad P),
      (∃ suyo, CadaUnoLoSuyo suyo s) ∧ ∀ suyo, suyo ≠ s.bien → ¬ CadaUnoLoSuyo suyo s) ∧
    ((∀ {P : Type} (x : P) (c : Carga), c.conFuerza = false → NoForzar { impuestas := [(x, c)] }) ∧
      ∀ {P : Type} (x : P) (c : Carga), c.conFuerza = true → c.acepto = false →
        ¬ NoForzar { impuestas := [(x, c)] }) ∧
    (∃ s : Sociedad Bool, PapelesCambiados s ∧ ∀ b, ¬ Justa b s) ∧
    (∃ s : Sociedad Bool, NoForzarCompleta s ∧ ¬ Punto3 s) ∧
    ∃ s : Sociedad Bool, ¬ NoForzarCompleta s ∧ Justa false s := by
  refine ⟨by decide, fun s => ⟨⟨s.bien, fun _ => rfl⟩, fun suyo ne h => ne (funext fun x => (h x).symm)⟩,
    ⟨fun x c hc xc m k => ?_, fun x c hf ha h => ?_⟩,
    ⟨{ impuestas := [(false, { autorLaAceptaria := true })] }, by decide, fun b => ?_⟩,
    ⟨{ opciones := fun _ => [1] }, by decide, by decide⟩,
    ⟨{ umbral := 2, impuestas := [(true, cuota 2), (false, cuota 2)] }, by decide, by decide⟩⟩
  · cases List.mem_singleton.mp m
    rw [hc] at k; cases k
  · have := (h (x, c) (List.mem_singleton.mpr rfl) hf).2.2.1
    simp only [Carga.consentimiento, ha] at this
    cases this
  · cases b <;> decide

end Estudio62
