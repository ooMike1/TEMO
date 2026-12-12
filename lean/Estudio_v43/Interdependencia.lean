/-!
# Estudio v0.43 · Daños colectivos por interdependencia (cuando nadie daña solo, pero todos dañan juntos)

Examina el límite del modelo bilateral clásico (v0.38) frente a sistemas
interdependientes (tradición budista de interdependencia y bienes comunes):
cuando un recurso compartido soporta hasta un umbral `u ≥ 1`, una sola acción
de tamaño `1` nunca provoca colapso por sí misma (`1 ≤ u`), de modo que una
regla puramente individual («prohibido sólo lo que cause colapso por sí solo»)
autoriza a cada persona a extraer; pero si `u + 1` personas actúan a la vez,
el sistema colapsa y daña a todos. Evitar el colapso exige coordinar un límite
conjunto (`carga ≤ u`, conectando con el suelo común de la v0.37).
-/

namespace Estudio43

/-- Un bien compartido con capacidad máxima `u` colapsa si la carga acumulada
    supera estrictamente `u`. -/
def colapsa (u carga : Nat) : Bool :=
  decide (u < carga)

/-- Regla puramente individualista: sólo prohíbe un acto si ese acto aislado
    (carga `1`) provoca por sí solo el colapso. -/
def permiteReglaIndividual (u : Nat) : Bool :=
  !colapsa u 1

/-- Regla coordinada por cuota sostenible: asigna a cada uno de los `n`
    participantes una carga `q` tal que el total `n * q` no supere `u`. -/
abbrev EsCuotaSostenible (u n q : Nat) : Prop :=
  n * q ≤ u

/-- (1) Ceguera del criterio bilateral aislado: para todo umbral `u ≥ 1`, un
        acto aislado de tamaño `1` nunca colapsa el sistema y la regla
        individualista lo permite siempre.
    (2) Colapso por acumulación: para todo umbral `u ≥ 1`, si `u + 1` personas
        realizan ese mismo acto «inofensivo» de tamaño `1`, el sistema colapsa.
    (3) Suficiencia del límite compartido: toda cuota sostenible (`n * q ≤ u`)
        evita el colapso colectivo (`colapsa u (n * q) = false`).
    (4) Testigo concreto: capacidad `u = 4`; `1` acto no colapsa, `5` actos
        colapsan, y `4` extracciones de `1` (o `2` de `2`) evitan el colapso. -/
theorem danos_por_interdependencia :
    (∀ u : Nat, 1 ≤ u →
      colapsa u 1 = false ∧ permiteReglaIndividual u = true) ∧
    (∀ u : Nat, 1 ≤ u →
      colapsa u (u + 1) = true) ∧
    (∀ u n q : Nat,
      EsCuotaSostenible u n q → colapsa u (n * q) = false) ∧
    (colapsa 4 1 = false ∧ colapsa 4 5 = true ∧
      EsCuotaSostenible 4 4 1 ∧ colapsa 4 (4 * 1) = false) := by
  refine ⟨?_, ?_, ?_, ⟨rfl, rfl, by decide, rfl⟩⟩
  · intro u hu
    have hnot : ¬ (u < 1) := Nat.not_lt_of_ge hu
    have hcol : colapsa u 1 = false := decide_eq_false hnot
    refine ⟨hcol, ?_⟩
    unfold permiteReglaIndividual
    rw [hcol]
    rfl
  · intro u _
    exact decide_eq_true (Nat.lt_succ_self u)
  · intro u n q hsost
    exact decide_eq_false (Nat.not_lt_of_ge hsost)

end Estudio43
