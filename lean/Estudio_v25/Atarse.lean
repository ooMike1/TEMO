/- Obligarse a uno mismo. Cada atadura prohíbe un acto y la puede soltar alguien o nadie.
   Hobbes (Leviatán, cap. 26) y Kant (Metafísica de las costumbres, AA VI 417): quien puede atar
   puede soltar, así que quien sólo está atado consigo mismo no está atado. -/
namespace Estudio25

structure Atadura (P A : Type) where
  prohibe : A
  suelta : Option P

-- Un acto está al alcance de quien cumple si cada atadura que lo prohíbe la puede soltar alguien
-- y ese alguien es él mismo o ya la soltó.
abbrev AlAlcance {P A : Type} (yo : P) (ataduras : List (Atadura P A))
    (solto : P → Atadura P A → Prop) (a : A) : Prop :=
  ∀ t ∈ ataduras, t.prohibe = a → ∃ p, t.suelta = some p ∧ (p = yo ∨ solto p t)

-- (1) Si todas las ataduras las suelta quien está atado, todo acto queda a su alcance, como si
-- no hubiera ninguna. (2) Si una la suelta otro y no la ha soltado, el acto que prohíbe queda
-- fuera de su alcance. (3) Si no la suelta nadie, queda fuera de su alcance haga quien haga lo
-- que haga.
theorem quien_puede_soltar {P A : Type} (yo : P) (ataduras : List (Atadura P A)) :
    (∀ solto, (∀ t ∈ ataduras, t.suelta = some yo) → ∀ a, AlAlcance yo ataduras solto a) ∧
    (∀ solto, ∀ t ∈ ataduras, ∀ p, t.suelta = some p → p ≠ yo → ¬ solto p t →
      ¬ AlAlcance yo ataduras solto t.prohibe) ∧
    (∀ t ∈ ataduras, t.suelta = none → ∀ solto, ¬ AlAlcance yo ataduras solto t.prohibe) := by
  refine ⟨fun _ h _ t ht _ => ⟨yo, h t ht, .inl rfl⟩, fun solto t ht p e ne no al => ?_,
    fun t ht e solto al => ?_⟩
  · have ⟨q, eq, o⟩ := al t ht rfl
    have pq : p = q := Option.some.inj (e.symm.trans eq)
    subst pq
    exact o.elim ne no
  · have ⟨q, eq, _⟩ := al t ht rfl
    exact Option.noConfusion (e.symm.trans eq)

end Estudio25
