import Estudio_v19.Poblacion
/- La neutralidad. En A, tres seres viven al nivel 10. En B llega además uno que vivirá al
   nivel 10, y en C, al nivel 1. -/
namespace Estudio19

-- Si «igual de buena» es simétrica, transitiva y excluye «mejor», B y C no pueden ser igual
-- de buenas que A si B es mejor que C (Broome). La vía personal dice que B es mejor que C, y
-- no dice que B ni C sean mejores que A: la neutralidad que deja no puede ser igualdad.
theorem la_neutralidad_no_es_igualdad {X : Type} (mejor igual : X → X → Prop)
    (simetrica : ∀ x y, igual x y → igual y x)
    (transitiva : ∀ x y z, igual x y → igual y z → igual x z)
    (excluye : ∀ x y, igual x y → ¬ mejor x y) (a b c : X) :
    ¬ (igual b a ∧ igual c a ∧ mejor b c) ∧
    Personal [(10, 10), (10, 10), (10, 10), (1, 10)] [] ∧
    ¬ Personal [(10, 10), (10, 10), (10, 10)] [(true, 10)] ∧
    ¬ Personal [(10, 10), (10, 10), (10, 10)] [(true, 1)] :=
  ⟨fun ⟨nb, nc, m⟩ => excluye b c (transitiva b a c nb (simetrica c a nc)) m,
    by decide, by decide, by decide⟩

end Estudio19
