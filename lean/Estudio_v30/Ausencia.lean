import Estudio_v30.Bueno

-- Estudio v0.30 · Mejor que su ausencia.
-- Brogan definió en 1919 «bueno» como «mejor que su negación». Aquí cada estado tiene su
-- ausencia: el mismo estado sin lo que se juzga.

namespace Estudio30

-- Un día bueno con dolor de cabeza y el mismo día sin él; un día malo con café y el mismo día
-- sin café.
inductive Dia where
  | buenoConDolor
  | buenoSinDolor
  | maloConCafe
  | maloSinCafe

def ausencia : Dia → Dia
  | .buenoConDolor => .buenoSinDolor
  | .buenoSinDolor => .buenoConDolor
  | .maloConCafe => .maloSinCafe
  | .maloSinCafe => .maloConCafe

def valorDia : Dia → Nat
  | .buenoConDolor => 5
  | .buenoSinDolor => 6
  | .maloConCafe => 1
  | .maloSinCafe => 0

/-- Un día es mejor que otro si vale más. -/
abbrev mejorDia (x y : Dia) : Prop := valorDia y < valorDia x

/-- Bueno según Brogan: mejor que su ausencia. -/
abbrev buenoDia (x : Dia) : Prop := mejorDia x (ausencia x)

/-- (1) Si lo que es mejor que su ausencia es bueno, los dos axiomas de la v0.29 dan algo bueno
para todos: conocer la verdad. (2) Con la definición de Brogan, un día bueno con dolor de cabeza
es mejor que un día malo sin café, y ninguno de los dos es bueno: es un mal menor. (3) Un día
malo con café es bueno y es peor que un día bueno con dolor de cabeza, que no lo es: con esa
definición, lo bueno no siempre es mejor que lo que no es bueno. -/
theorem mejor_que_su_ausencia :
    (∀ {P S X : Type} (V : P → S → Prop) (bueno : P → X → Prop) (mejor : P → X → X → Prop)
      (conoce ignora : S → X),
      (∀ p s, mejor p (conoce s) (ignora s) → bueno p (conoce s)) →
      (∃ s, ∀ p, V p s) → (∀ s, (∀ p, V p s) → ∀ p, mejor p (conoce s) (ignora s)) →
      ∃ x, ∀ p, bueno p x) ∧
    (mejorDia .buenoConDolor .maloSinCafe ∧ ¬ buenoDia .buenoConDolor ∧
      ¬ buenoDia .maloSinCafe) ∧
    (buenoDia .maloConCafe ∧ ¬ buenoDia .buenoConDolor ∧
      mejorDia .buenoConDolor .maloConCafe ∧
      ¬ BuenoEsMejor (fun (_ : Unit) => buenoDia) (fun _ => mejorDia)) :=
  ⟨fun _ _ _ conoce _ inversa ⟨s, hs⟩ ax => ⟨conoce s, fun p => inversa p s (ax s hs p)⟩,
    by decide,
    ⟨by decide, by decide, by decide,
      fun h => absurd (h () .maloConCafe .buenoConDolor (by decide) (by decide)) (by decide)⟩⟩

end Estudio30
