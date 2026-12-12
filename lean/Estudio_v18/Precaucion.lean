import Estudio_v18.Saber

/- Estudio v0.18 · Cómo actuar con lo que no se sabe. Una regla decide, según lo que se ve, si se
   trata a un ser como alguien que puede sentir. -/
namespace Estudio18

variable {W O : Type}

-- La regla es segura si trata así al ser en todo mundo en que siente, y exacta si sólo en ellos.
abbrev Segura (obs : W → O) (siente : W → Prop) (k : O → Prop) : Prop :=
  ∀ w, siente w → k (obs w)
abbrev Exacta (obs : W → O) (siente : W → Prop) (k : O → Prop) : Prop :=
  ∀ w, k (obs w) → siente w

-- Precaución: tratarlo así mientras lo que se ve no refute que siente.
abbrev Precaucion (obs : W → O) (siente : W → Prop) (o : O) : Prop := ∃ v, obs v = o ∧ siente v

-- La precaución es dar por cierto lo no refutado, aplicado a que el ser siente. Es segura, y toda
-- regla segura la incluye. Hay una regla segura y exacta exactamente cuando lo que se ve decide
-- siempre si el ser siente.
theorem la_precaucion_es_la_regla_segura_mas_estrecha (obs : W → O) (siente : W → Prop) :
    (∀ w, Precaucion obs siente (obs w) ↔ NoRefuta obs siente w) ∧
    Segura obs siente (Precaucion obs siente) ∧
    (∀ k, Segura obs siente k → ∀ o, Precaucion obs siente o → k o) ∧
    ((∃ k, Segura obs siente k ∧ Exacta obs siente k) ↔
      ∀ v w, obs v = obs w → (siente v ↔ siente w)) :=
  ⟨fun _ => Iff.rfl, fun w s => ⟨w, rfl, s⟩, fun _ s _ ⟨v, hv, sv⟩ => hv ▸ s v sv,
    fun ⟨_, s, e⟩ v w h => ⟨fun sv => e w (h ▸ s v sv), fun sw => e v (h ▸ s w sw)⟩,
    fun d => ⟨Precaucion obs siente, fun w s => ⟨w, rfl, s⟩, fun w ⟨v, hv, sv⟩ => (d v w hv).mp sv⟩⟩

-- Siete casos descritos por seis indicios estipulados: si dice que siente, si tiene cuerpo humano,
-- corteza cerebral o un sistema nervioso centralizado, si responde al daño de forma flexible
-- (aprende a evitarlo, atiende la herida, sopesa costes) y si sus indicios de habla o conducta se
-- aprendieron de seres que sienten.
inductive Caso where
  | adulto | bebe | paciente | perro | pulpo | robot | programa
  deriving DecidableEq

structure Indicios where
  dice : Bool
  humano : Bool
  corteza : Bool
  nervios : Bool
  conducta : Bool
  imita : Bool
  deriving DecidableEq

-- El paciente no responde a nada. El robot aprende por sí mismo a evitar lo que lo daña. El
-- programa conversa y dice que siente porque aprendió de textos escritos por personas.
def indicios : Caso → Indicios
  | .adulto => ⟨true, true, true, true, true, false⟩
  | .bebe => ⟨false, true, true, true, true, false⟩
  | .paciente => ⟨false, true, true, true, false, false⟩
  | .perro => ⟨false, false, true, true, true, false⟩
  | .pulpo => ⟨false, false, false, true, true, false⟩
  | .robot => ⟨false, false, false, false, true, false⟩
  | .programa => ⟨true, false, false, false, false, true⟩

def casos : List Caso := [.adulto, .bebe, .paciente, .perro, .pulpo, .robot, .programa]

-- Cinco puentes: cada uno toma un indicio como señal de que se siente. La precaución protege a
-- quien muestra alguno, descontando el habla y la conducta imitadas.
def puentes : List (Indicios → Bool) :=
  [Indicios.dice, Indicios.humano, Indicios.corteza, Indicios.nervios, Indicios.conducta]

def precaucion (i : Indicios) : Bool :=
  (!i.imita && (i.dice || i.conducta)) || i.humano || i.corteza || i.nervios

def veredictos (k : Indicios → Bool) : List Bool := casos.map (k ∘ indicios)

-- Lean comprueba la tabla. Cada indicio es lo único que separa dos casos, y cada puente traza la
-- frontera en uno de esos pasos. Sólo la corteza, los nervios y la conducta protegen a los tres
-- casos firmes. Cada puente deja fuera a alguien que la precaución protege, y la precaución sólo
-- deja fuera al programa, que sólo el testimonio protege.
theorem los_casos :
    puentes.map veredictos =
      [[true, false, false, false, false, false, true],
       [true, true, true, false, false, false, false],
       [true, true, true, true, false, false, false],
       [true, true, true, true, true, false, false],
       [true, true, false, true, true, true, false]] ∧
    veredictos precaucion = [true, true, true, true, true, true, false] ∧
    indicios .bebe = { indicios .adulto with dice := false } ∧
    indicios .paciente = { indicios .bebe with conducta := false } ∧
    indicios .perro = { indicios .bebe with humano := false } ∧
    indicios .pulpo = { indicios .perro with corteza := false } ∧
    indicios .robot = { indicios .pulpo with nervios := false } ∧
    puentes.map (fun k => [Caso.adulto, .bebe, .perro].all (k ∘ indicios)) =
      [false, false, true, true, true] ∧
    puentes.all (fun k => casos.any fun c => precaucion (indicios c) && !k (indicios c)) ∧
    puentes.map (· (indicios .programa)) = [true, false, false, false, false] := by
  decide

end Estudio18
