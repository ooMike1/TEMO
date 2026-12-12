import Estudio_v32.MenosMalo

-- Estudio v0.33 · Títulos que chocan.
-- Varias premisas del estudio dicen que algo no da autoridad por sí solo: poder hacer algo,
-- necesitarlo, saber más, quererlo para los propios fines o tomarlo por el mal menor. Aquí se ve por
-- qué negarlas lleva a que la moral mande a alguien una cosa y su contraria.

namespace Estudio33

/-- Una moral es coherente si nunca manda a nadie una cosa y su contraria. -/
def Coherente {P A : Type} (debe : P → A → Prop) (contraria : A → A) : Prop :=
  ∀ j x, debe j x → ¬ debe j (contraria x)

/-- Un título da autoridad por sí solo si, cuando alguien lo tiene sobre otro para algo, el otro
debe hacerlo. -/
def DaAutoridad {P A : Type} (titulo : P → P → A → Prop) (debe : P → A → Prop) : Prop :=
  ∀ i j x, titulo i j x → debe j x

/-- Alguien tiene el título sobre una persona para una cosa, y alguien, el mismo u otro, para la
contraria. -/
def Enfrentados {P A : Type} (titulo : P → P → A → Prop) (contraria : A → A) : Prop :=
  ∃ i k j x, titulo i j x ∧ titulo k j (contraria x)

/-- El título de alguien prevalece si va antes que todos los que lo tienen para lo contrario. -/
def Prevalece {P A : Type} (titulo : P → P → A → Prop) (contraria : A → A)
    (antes : P → P → Prop) (i j : P) (x : A) : Prop :=
  titulo i j x ∧ ∀ k, titulo k j (contraria x) → antes i k

/-- (1) Si un título da autoridad por sí solo y dos lo tienen para cosas contrarias, la moral manda a
alguien una cosa y su contraria. (2) Un título puede dar autoridad por sí solo en una moral coherente
si y sólo si nunca lo tienen dos para cosas contrarias. (3) Si sólo cuenta cuando nadie lo tiene para
lo contrario, cualquier título da una autoridad coherente. (4) Si «antes» no va en los dos sentidos y
la contraria de la contraria es lo mismo, el título que prevalece nunca está enfrentado. -/
theorem titulos_enfrentados :
    (∀ {P A : Type} (titulo : P → P → A → Prop) (debe : P → A → Prop) (contraria : A → A),
      DaAutoridad titulo debe → Enfrentados titulo contraria → ¬ Coherente debe contraria) ∧
    (∀ {P A : Type} (titulo : P → P → A → Prop) (contraria : A → A),
      (∃ debe, DaAutoridad titulo debe ∧ Coherente debe contraria) ↔
        ¬ Enfrentados titulo contraria) ∧
    (∀ {P A : Type} (titulo : P → P → A → Prop) (contraria : A → A),
      ¬ Enfrentados (fun i j x => titulo i j x ∧ ∀ k, ¬ titulo k j (contraria x)) contraria) ∧
    (∀ {P A : Type} (titulo : P → P → A → Prop) (contraria : A → A) (antes : P → P → Prop),
      (∀ x, contraria (contraria x) = x) → (∀ a b, antes a b → ¬ antes b a) →
      ¬ Enfrentados (Prevalece titulo contraria antes) contraria) := by
  have uno : ∀ {P A : Type} (titulo : P → P → A → Prop) (debe : P → A → Prop)
      (contraria : A → A), DaAutoridad titulo debe → Enfrentados titulo contraria →
      ¬ Coherente debe contraria :=
    fun _ _ _ da ⟨i, k, j, x, hi, hk⟩ coh => coh j x (da i j x hi) (da k j _ hk)
  refine ⟨uno, fun titulo contraria =>
      ⟨fun ⟨debe, da, coh⟩ en => uno titulo debe contraria da en coh,
        fun nen => ⟨fun j x => ∃ i, titulo i j x, fun i _ _ h => ⟨i, h⟩,
          fun j x ⟨i, hi⟩ ⟨k, hk⟩ => nen ⟨i, k, j, x, hi, hk⟩⟩⟩,
    fun _ _ ⟨_, k, _, _, ⟨_, h⟩, hk, _⟩ => h k hk,
    fun _ _ _ inv asim ⟨i, k, _, x, ⟨ti, hi⟩, tk, hk⟩ =>
      asim i k (hi k tk) (hk i (by rw [inv x]; exact ti))⟩

/-- Ana, Bruno y Carla. -/
inductive Persona
  | ana | bruno | carla

/-- Carla tiene un solo pan. Ana tiene un título para que se lo dé a ella (`true`), y Bruno, para que
se lo dé a él (`false`). El título puede ser necesitarlo, poder quitárselo, saber más que Carla,
quererlo para los propios fines o un acuerdo con ella. -/
def pan (i j : Persona) (x : Bool) : Prop :=
  (i = .ana ∧ j = .carla ∧ x = true) ∨ (i = .bruno ∧ j = .carla ∧ x = false)

/-- El acuerdo de Ana con Carla es anterior al de Bruno. -/
def primero (i k : Persona) : Prop := i = .ana ∧ k = .bruno

/-- Ana toma por mal menor la opción (1, 2) y Bruno la (2, 1). Con la misma comparación para los dos y
sin medida común, las dos son lo mejor conocido. -/
def malMenor (i j : Persona) (x : Nat × Nat) : Prop :=
  (i = .ana ∧ j = .carla ∧ x = (1, 2) ∨ i = .bruno ∧ j = .carla ∧ x = (2, 1)) ∧
    Estudio32.MejorConocido (· ∈ [((1, 2) : Nat × Nat), (2, 1)]) Estudio10.Domina x

/-- (1) Si dos tienen sobre Carla un mismo título para cosas contrarias, ese título no puede dar
autoridad por sí solo en una moral coherente. (2) Si los títulos son acuerdos y prevalece el primero,
como pide respetar los derechos que otros ya tienen, prevalece el de Ana, no el de Bruno, y no hay
contradicción. (3) Aunque Ana y Bruno juzguen con la misma comparación, sin medida común pueden tomar
por mal menor opciones contrarias: si tomarlo por mal menor diera derecho a imponerlo, la moral sería
incoherente. -/
theorem premisas_que_se_quedan :
    (Enfrentados pan (!·) ∧ ¬ ∃ debe, DaAutoridad pan debe ∧ Coherente debe (!·)) ∧
    (Prevalece pan (!·) primero .ana .carla true ∧
      ¬ Prevalece pan (!·) primero .bruno .carla false ∧
      ¬ Enfrentados (Prevalece pan (!·) primero) (!·)) ∧
    (Enfrentados malMenor Prod.swap ∧
      ¬ ∃ debe, DaAutoridad malMenor debe ∧ Coherente debe Prod.swap) := by
  have en : Enfrentados pan (!·) := ⟨.ana, .bruno, .carla, true, .inl ⟨rfl, rfl, rfl⟩,
    .inr ⟨rfl, rfl, rfl⟩⟩
  have em : Enfrentados malMenor Prod.swap := ⟨.ana, .bruno, .carla, (1, 2),
    ⟨.inl ⟨rfl, rfl, rfl⟩, Estudio32.el_menos_malo.2.2.2.2.1.1⟩,
    ⟨.inr ⟨rfl, rfl, rfl⟩, Estudio32.el_menos_malo.2.2.2.2.1.2⟩⟩
  refine ⟨⟨en, fun ⟨d, da, coh⟩ => titulos_enfrentados.1 pan d _ da en coh⟩,
    ⟨⟨.inl ⟨rfl, rfl, rfl⟩, fun _ hk => hk.elim (fun ⟨_, _, h⟩ => nomatch h)
        (fun ⟨hb, _, _⟩ => ⟨rfl, hb⟩)⟩,
      fun ⟨_, h⟩ => (nomatch (h .ana (.inl ⟨rfl, rfl, rfl⟩)).1),
      titulos_enfrentados.2.2.2 pan _ primero (fun x => by cases x <;> rfl)
        (fun _ _ ⟨_, hb⟩ ⟨hb', _⟩ => nomatch hb.symm.trans hb')⟩,
    em, fun ⟨d, da, coh⟩ => titulos_enfrentados.1 malMenor d _ da em coh⟩

end Estudio33
