-- Estudio v0.38 · Daño como medio frente a efecto colateral previsto (Doctrina del Doble Efecto).
-- Distingue por estructura contrafactual cuándo el daño a otro es el medio por el que se logra un
-- fin (choque directo con N3) frente a cuándo es un efecto colateral previsto. Prueba además que
-- ser colateral no basta para volver lícito un acto desproporcionado o con alternativa limpia, ni
-- borra el daño objetivo sufrido por la víctima.

namespace Estudio38

/-- Plan causal: describe si el acto logra un fin bueno (`fin`), si causa un daño previsto
(`dano`), si el fin se lograría igual sin el daño (`finSinDano`), si existe alternativa limpia sin
daño (`hayAlternativa`), y la magnitud del fin y del daño. -/
structure PlanCausal where
  fin : Bool
  dano : Bool
  finSinDano : Bool
  hayAlternativa : Bool
  valorFin : Nat
  gravedadDano : Nat

/-- El daño se usa como medio si el daño ocurre, el fin se logra y sin el daño el fin no se
lograría. -/
abbrev EsMedio (p : PlanCausal) : Prop :=
  p.dano = true ∧ p.fin = true ∧ p.finSinDano = false

/-- El daño es efecto colateral previsto si ocurre junto con el fin, pero el fin se lograría igual
sin el daño. -/
abbrev EsColateral (p : PlanCausal) : Prop :=
  p.dano = true ∧ p.fin = true ∧ p.finSinDano = true

/-- Condición completa de doble efecto (McIntyre 2023): no usar el daño como medio, no existir
alternativa limpia y proporcionalidad entre el daño colateral y el fin. -/
abbrev AdmisibleDobleEfecto (p : PlanCausal) : Prop :=
  ¬ EsMedio p ∧ p.hayAlternativa = false ∧ p.gravedadDano ≤ p.valorFin

/-- (1) Ningún plan usa un mismo daño a la vez como medio y como efecto colateral. (2) Dos planes
con el mismo daño y el mismo fin pueden diferir en su estructura causal: uno usa el daño como medio
(vetado por N3 y por doble efecto) y el otro como efecto colateral (admisible bajo doble efecto si
es proporcionado y sin alternativa). (3) Ser colateral no basta por sí solo: un daño colateral
desproporcionado (`10 > 1`) o evitable (`hayAlternativa = true`) queda prohibido. (4) Incluso en un
plan colateral admisible, el daño objetivo a la víctima sigue existiendo (`dano = true`). -/
theorem medio_y_colateral :
    (∀ p, ¬ (EsMedio p ∧ EsColateral p)) ∧
    (let planMedio : PlanCausal := ⟨true, true, false, false, 5, 2⟩;
      let planColateral : PlanCausal := ⟨true, true, true, false, 5, 2⟩;
      EsMedio planMedio ∧ ¬ AdmisibleDobleEfecto planMedio ∧
      EsColateral planColateral ∧ AdmisibleDobleEfecto planColateral) ∧
    (let desproporcionado : PlanCausal := ⟨true, true, true, false, 1, 10⟩;
      let evitable : PlanCausal := ⟨true, true, true, true, 5, 2⟩;
      EsColateral desproporcionado ∧ ¬ AdmisibleDobleEfecto desproporcionado ∧
      EsColateral evitable ∧ ¬ AdmisibleDobleEfecto evitable) ∧
    (∀ p, EsColateral p → AdmisibleDobleEfecto p → p.dano = true) := by
  refine ⟨fun p ⟨⟨_, _, h1⟩, ⟨_, _, h2⟩⟩ => (by rw [h1] at h2; exact nomatch h2),
    ⟨⟨rfl, rfl, rfl⟩, fun ⟨h, _, _⟩ => h ⟨rfl, rfl, rfl⟩,
      ⟨rfl, rfl, rfl⟩, ⟨fun ⟨_, _, h⟩ => (nomatch h), rfl, by decide⟩⟩,
    ⟨⟨rfl, rfl, rfl⟩, fun ⟨_, _, h⟩ => absurd h (by decide),
      ⟨rfl, rfl, rfl⟩, fun ⟨_, h, _⟩ => (nomatch h)⟩,
    fun _ ⟨hd, _, _⟩ _ => hd⟩

end Estudio38
