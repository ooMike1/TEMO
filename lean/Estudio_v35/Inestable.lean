import Estudio_v35.Tolerancia

-- Estudio v0.35 · El choque interno de la propia N3 sin usar «no desperdiciar» (Gibbard 1974).
-- Si las preferencias de dos personas sobre sus propias esferas se invierten según lo que haga la
-- otra (una quiere coincidir y la otra diferenciarse), las esferas privadas chocan entre sí solas:
-- forman un ciclo sin invocar «no desperdiciar», el juego de derechos no tiene equilibrio puro y
-- ningún pacto mejora a ambos respecto a otro estado. En cambio, con preferencias separables en su
-- propia esfera, el juego de derechos siempre tiene un equilibrio puro.

namespace Estudio35

/-- Perfil condicional enfrentado (Gibbard 1974): Ana (`true`) quiere coincidir con Bruno y, en
igualdad de coincidencia, prefiere `true`; Bruno (`false`) quiere diferenciarse de Ana y, en
igualdad de diferencia, prefiere `true`. -/
def valorCondicional : Bool → (Bool × Bool) → Nat
  | true,  (true,  true)  => 3
  | true,  (false, false) => 2
  | true,  (true,  false) => 1
  | true,  (false, true)  => 0
  | false, (false, true)  => 3
  | false, (true,  false) => 2
  | false, (false, false) => 1
  | false, (true,  true)  => 0

/-- Preferencias estrictas del perfil condicional enfrentado. -/
abbrev prefCondicional (i : Bool) (x y : Bool × Bool) : Prop :=
  valorCondicional i y < valorCondicional i x

/-- Preferencias separables en la propia esfera: cada persona tiene una opción propia dominante
que nunca es superada al cambiar sólo su propia coordenada, haga lo que haga la otra. -/
def Separable {A B : Type} (pref : Bool → (A × B) → (A × B) → Prop)
    (a0 : A) (b0 : B) : Prop :=
  (∀ b a', ¬ pref true (a', b) (a0, b)) ∧ (∀ a b', ¬ pref false (a, b') (a, b0))

/-- (1) El perfil condicional consta de órdenes estrictos racionales para Ana y Bruno. (2) Sin usar
«no desperdiciar» (Pareto), respetar sólo las esferas privadas de ambos (N3) ya forma un ciclo y no
deja ninguna opción sin superar. (3) Leído como juego de derechos independientes, no existe ningún
equilibrio de Nash puro. (4) Los cuatro estados son óptimos de Pareto, de modo que desde ninguno
existe un pacto (N4) que mejore estrictamente a ambos. (5) Por el contrario, siempre que las
preferencias sean separables (cada uno tenga una opción propia dominante), el juego de derechos sí
tiene equilibrio de Nash puro. -/
theorem choque_sin_pareto :
    (∀ i, OrdenEstricto (prefCondicional i)) ∧
    (∀ mejor, RespetaEsferas prefCondicional mejor →
      ¬ ∃ m, Estudio32.MejorConocido (fun _ => True) mejor m) ∧
    (∀ s, ¬ Equilibrio prefCondicional s) ∧
    (∀ x, OptimoPareto prefCondicional x) ∧
    (∀ {A B : Type} (pref : Bool → (A × B) → (A × B) → Prop) (a0 : A) (b0 : B),
      Separable pref a0 b0 → Equilibrio pref (a0, b0)) := by
  refine ⟨fun i => ⟨fun _ h => Nat.lt_irrefl _ h, fun _ _ _ h1 h2 => Nat.lt_trans h2 h1,
      fun x y hne => by
        cases i <;> rcases x with ⟨x1, x2⟩ <;> rcases y with ⟨y1, y2⟩ <;>
          cases x1 <;> cases x2 <;> cases y1 <;> cases y2 <;>
          first | exact absurd rfl hne | exact .inl (by decide) | exact .inr (by decide)⟩,
    fun mejor ⟨dA, dB⟩ ⟨m, _, hns⟩ => ?_,
    fun s ⟨hA, hB⟩ => ?_,
    fun x y hall => ?_,
    fun _ _ _ ⟨hA, hB⟩ => ⟨hA _, hB _⟩⟩
  · rcases m with ⟨a, b⟩
    cases a <;> cases b
    · -- (false, false) es superado por (false, true) en la esfera de Bruno
      exact hns (false, true) trivial ((dB false).1 (by decide))
    · -- (false, true) es superado por (true, true) en la esfera de Ana
      exact hns (true, true) trivial ((dA true).1 (by decide))
    · -- (true, false) es superado por (false, false) en la esfera de Ana
      exact hns (false, false) trivial ((dA false).2 (by decide))
    · -- (true, true) es superado por (true, false) en la esfera de Bruno
      exact hns (true, false) trivial ((dB true).2 (by decide))
  · rcases s with ⟨a, b⟩
    cases a <;> cases b
    · exact hB true (by decide)
    · exact hA true (by decide)
    · exact hA false (by decide)
    · exact hB false (by decide)
  · rcases x with ⟨x1, x2⟩
    rcases y with ⟨y1, y2⟩
    cases x1 <;> cases x2 <;> cases y1 <;> cases y2 <;>
      first | exact absurd (hall true) (by decide) | exact absurd (hall false) (by decide)

end Estudio35
