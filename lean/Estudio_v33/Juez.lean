import Estudio_v32.MenosMalo

-- Estudio v0.33 · Sin juez común.
-- Después de la v0.32 se preguntó si las propuestas del estudio son objetivamente lo mejor conocido
-- y si integran la moral objetiva. Aquí se ve por qué no basta juzgarlas con su propio criterio.

namespace Estudio33

/-- Aciertos de una regla de ayuda en las tres pruebas de la v0.22: obliga en el estanque, no obliga
en la granada y no tiene escalón. -/
abbrev Regla := Bool × Bool × Bool

/-- Una regla supera a otra si acierta en todo lo que acierta la otra y no es la misma. -/
def supera (x y : Regla) : Prop :=
  x ≠ y ∧ (y.1 = true → x.1 = true) ∧ (y.2.1 = true → x.2.1 = true) ∧
    (y.2.2 = true → x.2.2 = true)

instance : DecidableRel supera := fun _ _ => by unfold supera; infer_instance

/-- No desperdiciar: no elegir una opción si otra no es peor para nadie y es mejor para alguien. -/
abbrev noDesperdiciar : Regla := (false, true, true)
/-- La suma. -/
abbrev suma : Regla := (true, false, true)
/-- La regla de clases intermedias. -/
abbrev clases : Regla := (true, true, false)

/-- (1) Si cada propuesta se juzga con su propio criterio, cualquiera que se conozca es el mejor bien
conocido. (2) Entre las tres reglas de ayuda de la v0.22, ninguna es el mejor bien conocido, (3) y
las tres son lo mejor conocido. -/
theorem sin_juez_comun :
    (∀ {X : Type} (conocido : X → Prop) (p : X), conocido p →
      Estudio32.MejorBienConocido conocido (fun _ => True) (fun x y => x = p ∧ y ≠ p) p) ∧
    (¬ ∃ m, Estudio32.MejorBienConocido (· ∈ [noDesperdiciar, suma, clases]) (fun _ => True) supera m) ∧
    (Estudio32.MejorConocido (· ∈ [noDesperdiciar, suma, clases]) supera noDesperdiciar ∧
      Estudio32.MejorConocido (· ∈ [noDesperdiciar, suma, clases]) supera suma ∧
      Estudio32.MejorConocido (· ∈ [noDesperdiciar, suma, clases]) supera clases) := by
  refine ⟨fun _ _ k => ⟨k, trivial, fun _ _ _ ne => ⟨rfl, ne⟩⟩, ?_,
    ⟨.head _, by decide⟩, ⟨.tail _ (.head _), by decide⟩, ⟨.tail _ (.tail _ (.head _)), by decide⟩⟩
  rintro ⟨m, hm, _, h⟩
  cases hm with
  | head => exact absurd (h suma (.tail _ (.head _)) trivial (by decide)) (by decide)
  | tail _ hm =>
    cases hm with
    | head => exact absurd (h noDesperdiciar (.head _) trivial (by decide)) (by decide)
    | tail _ hm =>
      cases hm with
      | head => exact absurd (h noDesperdiciar (.head _) trivial (by decide)) (by decide)
      | tail _ hm => nomatch hm

end Estudio33
