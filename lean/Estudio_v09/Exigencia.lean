/- Estudio v0.9 · La ruta de la exigencia (Darwall). -/
namespace Estudio09

-- Clases de pretensión que una persona puede dirigir a otra.
inductive Pretension where
  | abstencion | auxilio
  deriving DecidableEq

-- Premisa: dirigir a alguien una exigencia de cierta clase presupone la autoridad
-- de todo agente competente para exigir esa misma clase a quien la dirige.
-- `debe a c k`: a debe atender las exigencias de clase k que le dirija c.
abbrev ExigirCompromete {P : Type} (exige : P → P → Pretension → Prop)
    (competente : P → Prop) (debe : P → P → Pretension → Prop) : Prop :=
  ∀ a b c k, exige a b k → competente c → debe a c k

-- Alcance exacto: a debe atender a c en la clase k en todos los regímenes que
-- aceptan la premisa exactamente cuando a exige esa clase a alguien y c es competente.
theorem alcance_de_la_exigencia {P : Type} (exige : P → P → Pretension → Prop)
    (competente : P → Prop) (a c : P) (k : Pretension) :
    (∀ debe, ExigirCompromete exige competente debe → debe a c k) ↔
    (∃ b, exige a b k) ∧ competente c :=
  ⟨fun h => h (fun a c k => (∃ b, exige a b k) ∧ competente c) fun _ b _ _ e hc => ⟨⟨b, e⟩, hc⟩,
   fun ⟨⟨b, e⟩, hc⟩ _ h => h a b c k e hc⟩

-- Ejemplo: 0 Ana, 1 Bruno, 2 Carla y 3 un animal que siente pero no puede
-- exigir. Ana exige a Bruno que se abstenga de dañarla; nadie más exige nada.
abbrev exigeEj (a b : Fin 4) (k : Pretension) : Prop := a = 0 ∧ b = 1 ∧ k = .abstencion
abbrev competenteEj (c : Fin 4) : Prop := c ≠ 3

-- Ana queda obligada a abstenerse también ante Carla, a quien no exigió nada.
-- La premisa no la obliga ante el animal ni a auxiliar, y no obliga a Carla.
theorem limites_de_la_exigencia :
    (∀ debe, ExigirCompromete exigeEj competenteEj debe → debe 0 2 .abstencion) ∧
    ¬ (∀ debe, ExigirCompromete exigeEj competenteEj debe → debe 0 3 .abstencion) ∧
    ¬ (∀ debe, ExigirCompromete exigeEj competenteEj debe → debe 0 1 .auxilio) ∧
    ¬ (∀ debe, ExigirCompromete exigeEj competenteEj debe → debe 2 1 .abstencion) :=
  ⟨(alcance_de_la_exigencia _ _ _ _ _).2 ⟨⟨1, rfl, rfl, rfl⟩, by decide⟩,
   fun h => ((alcance_de_la_exigencia _ _ _ _ _).1 h).2 rfl,
   fun h => match (alcance_de_la_exigencia _ _ _ _ _).1 h with
     | ⟨⟨_, _, _, e⟩, _⟩ => Pretension.noConfusion e,
   fun h => match (alcance_de_la_exigencia _ _ _ _ _).1 h with
     | ⟨⟨_, e, _⟩, _⟩ => absurd e (by decide)⟩

end Estudio09
