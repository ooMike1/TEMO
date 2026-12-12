import Estudio_v33.Autoridad

-- Estudio v0.34 · Deber implica poder, dilemas y choques entre personas distintas.
-- La v0.33 sólo detectaba contradicciones cuando una misma persona recibía dos órdenes contrarias.
-- Aquí se introduce un conjunto de mundos posibles para estudiar «deber implica poder», la
-- aglomeración (Williams / Marcus) y la realizabilidad conjunta entre varias personas (Steiner).

namespace Estudio34

/-- `j` puede realizar `x` si existe algún mundo posible donde lo cumple. -/
def Puede {M P A : Type} (cumple : M → P → A → Prop) (j : P) (x : A) : Prop :=
  ∃ m, cumple m j x

/-- Deber implica poder (Kant): nadie tiene un deber que no pueda cumplir en ningún mundo posible. -/
def DeberImplicaPoder {M P A : Type} (cumple : M → P → A → Prop) (debe : P → A → Prop) : Prop :=
  ∀ j x, debe j x → Puede cumple j x

/-- Aglomeración individual: si una persona tiene dos deberes, puede cumplir los dos a la vez en
algún mundo posible. -/
def Aglomera {M P A : Type} (cumple : M → P → A → Prop) (debe : P → A → Prop) : Prop :=
  ∀ j x y, debe j x → debe j y → ∃ m, cumple m j x ∧ cumple m j y

/-- Realizabilidad conjunta (composibilidad, Steiner): existe algún mundo posible en el que todas
las personas cumplen a la vez todos sus deberes. -/
def Composible {M P A : Type} (cumple : M → P → A → Prop) (debe : P → A → Prop) : Prop :=
  ∃ m, ∀ j x, debe j x → cumple m j x

/-- Dos actos contrarios nunca se cumplen a la vez por la misma persona en un mismo mundo. -/
def Incompatibles {M P A : Type} (cumple : M → P → A → Prop) (contraria : A → A) : Prop :=
  ∀ m j x, ¬ (cumple m j x ∧ cumple m j (contraria x))

/-- Un título está enfrentado en el mundo si dos titulares exigen actos (incluso a personas
distintas) que ningún mundo posible puede cumplir a la vez. -/
def EnfrentadosMundo {M P A : Type} (cumple : M → P → A → Prop)
    (titulo : P → P → A → Prop) : Prop :=
  ∃ i k j l x y, titulo i j x ∧ titulo k l y ∧ ∀ m, ¬ (cumple m j x ∧ cumple m l y)

/-- (1) La realizabilidad conjunta implica «deber implica poder» y la aglomeración individual. (2) La
aglomeración individual con contrarios incompatibles implica la coherencia de la v0.33. (3) Bajo
«deber implica poder», quien no puede realizar un acto no puede tener el deber de hacerlo (un ser
sintiente sin capacidad de cumplir normas no es agente moral). (4) Sin «deber implica poder», una
moral coherente de la v0.33 puede imponer deberes imposibles. -/
theorem jerarquia_del_poder :
    (∀ {M P A : Type} (cumple : M → P → A → Prop) (debe : P → A → Prop),
      Composible cumple debe → DeberImplicaPoder cumple debe ∧ Aglomera cumple debe) ∧
    (∀ {M P A : Type} (cumple : M → P → A → Prop) (debe : P → A → Prop) (contraria : A → A),
      Incompatibles cumple contraria → Aglomera cumple debe → Estudio33.Coherente debe contraria) ∧
    (∀ {M P A : Type} (cumple : M → P → A → Prop) (debe : P → A → Prop) (j : P) (x : A),
      DeberImplicaPoder cumple debe → ¬ Puede cumple j x → ¬ debe j x) ∧
    (∃ (cumple : Unit → Unit → Bool → Prop) (debe : Unit → Bool → Prop),
      Estudio33.Coherente debe (!·) ∧ ¬ Puede cumple () true ∧ debe () true) := by
  refine ⟨fun _ _ ⟨m, hm⟩ =>
      ⟨fun j x hx => ⟨m, hm j x hx⟩, fun j x y hx hy => ⟨m, hm j x hx, hm j y hy⟩⟩,
    fun cumple _ contraria inc agl j x hx hcx =>
      let ⟨m, hm1, hm2⟩ := agl j x (contraria x) hx hcx
      inc m j x ⟨hm1, hm2⟩,
    fun _ _ _ _ dip np hd => np (dip _ _ hd),
    ⟨fun _ _ _ => False, fun _ x => x = true,
      ⟨fun _ x hx h => (by subst hx; exact nomatch h),
       fun ⟨_, h⟩ => (nomatch h), rfl⟩⟩⟩

/-- Mundos del pan: Carla se lo da a Ana (`true`) o a Bruno (`false`), nunca a los dos. -/
def cumplePan (m : Bool) (j : Estudio33.Persona) (x : Bool) : Prop :=
  j = .carla ∧ m = x

/-- (1) Sin aglomeración, «deber implica poder» es compatible con dilemas morales: Carla puede dar
el pan a Ana y puede darlo a Bruno, así que mandar ambos cumple «deber implica poder», pero falla la
aglomeración, la coherencia de la v0.33 y la realizabilidad conjunta. (2) Con aglomeración, si un
primer acuerdo obliga a Carla a dar el pan a Ana, ningún segundo acuerdo puede obligarla a dárselo a
Bruno. -/
theorem dilemas_y_promesas :
    (let dilema : Estudio33.Persona → Bool → Prop := fun j _ => j = .carla;
      Incompatibles cumplePan (!·) ∧
      DeberImplicaPoder cumplePan dilema ∧
      ¬ Aglomera cumplePan dilema ∧
      ¬ Estudio33.Coherente dilema (!·) ∧
      ¬ Composible cumplePan dilema) ∧
    (∀ (debe : Estudio33.Persona → Bool → Prop),
      Aglomera cumplePan debe → debe .carla true → ¬ debe .carla false) := by
  refine ⟨⟨fun m _ x ⟨⟨_, h1⟩, ⟨_, h2⟩⟩ => (by rw [h1] at h2; cases x <;> exact nomatch h2),
      fun j x hj => (by subst hj; exact ⟨x, rfl, rfl⟩),
      fun agl => (by
        obtain ⟨m, ⟨_, h1⟩, ⟨_, h2⟩⟩ := agl .carla true false rfl rfl
        rw [h1] at h2; exact nomatch h2),
      fun coh => coh .carla true rfl rfl,
      fun ⟨m, hm⟩ => (by
        have h1 := (hm .carla true rfl).2
        have h2 := (hm .carla false rfl).2
        rw [h1] at h2; exact nomatch h2)⟩,
    fun debe agl htrue hfalse => by
      obtain ⟨m, ⟨_, h1⟩, ⟨_, h2⟩⟩ := agl .carla true false htrue hfalse
      rw [h1] at h2; exact nomatch h2⟩

/-- Tres mundos posibles en un puente estrecho donde sólo cabe una persona a la vez: nadie cruza,
cruza sólo Ana (`true`) o cruza sólo Bruno (`false`). -/
inductive MundoPuente
  | nadie | soloAna | soloBruno

/-- En cada mundo del puente, `x = true` es cruzar y `x = false` es esperar. -/
def cumplePuente : MundoPuente → Bool → Bool → Prop
  | .nadie, _, x => x = false
  | .soloAna, true, x => x = true
  | .soloAna, false, x => x = false
  | .soloBruno, true, x => x = false
  | .soloBruno, false, x => x = true

/-- Dos personas enfrentadas en el puente: cada una invoca un título para cruzar a la vez. -/
def tituloPuente (i j x : Bool) : Prop := i = j ∧ x = true

/-- (1) En el puente estrecho, mandar a Ana cruzar y a Bruno cruzar es coherente según la v0.33,
cumple «deber implica poder» y cumple la aglomeración individual, pero no es realizable en conjunto
(no es composible). (2) En general, si un título da autoridad por sí solo y está enfrentado en el
mundo (incluso sobre personas distintas), ninguna moral composible puede aceptarlo. (3) Un título
cabe como autoridad por sí solo en una moral composible si y sólo si existe un mundo donde se
cumplen a la vez todos los actos que exige. (4) En el puente, el título de cruzar a la vez cabe en
una moral coherente de la v0.33, pero está enfrentado en el mundo y no cabe en ninguna moral
composible. -/
theorem puente_y_titulos_interpersonales :
    (let cruzarAmbos : Bool → Bool → Prop := fun _ x => x = true;
      Incompatibles cumplePuente (!·) ∧
      Estudio33.Coherente cruzarAmbos (!·) ∧
      DeberImplicaPoder cumplePuente cruzarAmbos ∧
      Aglomera cumplePuente cruzarAmbos ∧
      ¬ Composible cumplePuente cruzarAmbos) ∧
    (∀ {M P A : Type} (cumple : M → P → A → Prop) (titulo : P → P → A → Prop)
        (debe : P → A → Prop),
      Estudio33.DaAutoridad titulo debe → EnfrentadosMundo cumple titulo → ¬ Composible cumple debe) ∧
    (∀ {M P A : Type} (cumple : M → P → A → Prop) (titulo : P → P → A → Prop),
      (∃ debe, Estudio33.DaAutoridad titulo debe ∧ Composible cumple debe) ↔
        ∃ m, ∀ i j x, titulo i j x → cumple m j x) ∧
    ((∃ debe, Estudio33.DaAutoridad tituloPuente debe ∧ Estudio33.Coherente debe (!·)) ∧
      EnfrentadosMundo cumplePuente tituloPuente ∧
      ¬ ∃ debe, Estudio33.DaAutoridad tituloPuente debe ∧ Composible cumplePuente debe) := by
  have noEnf : ∀ {M P A : Type} (cumple : M → P → A → Prop) (titulo : P → P → A → Prop)
      (debe : P → A → Prop),
      Estudio33.DaAutoridad titulo debe → EnfrentadosMundo cumple titulo →
      ¬ Composible cumple debe :=
    fun _ _ _ da ⟨i, k, j, l, x, y, hi, hk, inc⟩ ⟨m, hm⟩ =>
      inc m ⟨hm j x (da i j x hi), hm l y (da k l y hk)⟩
  have enfPuente : EnfrentadosMundo cumplePuente tituloPuente := by
    refine ⟨true, false, true, false, true, true, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, fun m ⟨h1, h2⟩ => ?_⟩
    cases m
    · exact nomatch h1
    · exact nomatch h2
    · exact nomatch h1
  refine ⟨⟨fun m j x ⟨h1, h2⟩ => (by
        cases m <;> cases j <;> cases x
        · exact nomatch h2
        · exact nomatch h1
        · exact nomatch h2
        · exact nomatch h1
        · exact nomatch h2
        · exact nomatch h1
        · exact nomatch h1
        · exact nomatch h2
        · exact nomatch h1
        · exact nomatch h2
        · exact nomatch h2
        · exact nomatch h1),
      fun _ x hx h => (by subst hx; exact nomatch h),
      fun j x hx => by
        subst hx
        cases j
        · exact ⟨.soloBruno, rfl⟩
        · exact ⟨.soloAna, rfl⟩,
      fun j x y hx hy => by
        subst hx; subst hy
        cases j
        · exact ⟨.soloBruno, rfl, rfl⟩
        · exact ⟨.soloAna, rfl, rfl⟩,
      fun ⟨m, hm⟩ => by
        have h1 := hm true true rfl
        have h2 := hm false true rfl
        cases m
        · exact nomatch h1
        · exact nomatch h2
        · exact nomatch h1⟩,
    noEnf,
    fun cumple titulo =>
      ⟨fun ⟨debe, da, m, hm⟩ => ⟨m, fun i j x ht => hm j x (da i j x ht)⟩,
        fun ⟨m, hm⟩ => ⟨fun j x => ∃ i, titulo i j x, fun i _ _ ht => ⟨i, ht⟩,
          ⟨m, fun j x ⟨i, hi⟩ => hm i j x hi⟩⟩⟩,
    ⟨⟨fun _ x => x = true, fun _ _ _ ⟨_, hx⟩ => hx,
        fun _ x hx h => by subst hx; exact nomatch h⟩,
      enfPuente, fun ⟨d, da, comp⟩ => noEnf cumplePuente tituloPuente d da enfPuente comp⟩⟩

end Estudio34
