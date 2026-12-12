import Estudio_v35.Tolerancia

-- Estudio v0.35 · Juego de derechos (Nozick) y pacto libre (N4).
-- Si los derechos de N3 se leen como decisiones libres separadas (juego) en vez de como orden
-- social, desaparece el ciclo de Sen, pero se sacrifica «no desperdiciar». Un pacto voluntario
-- (N4) recupera «no desperdiciar» sin violar N3, pero necesita ser vinculante o sostenido por
-- confianza (v0.24) porque cada parte gana si lo rompe sola.

namespace Estudio35

/-- (1) En el perfil entrometido de `Choque.lean`, leído como juego de decisiones independientes
(restricción lateral de Nozick / forma de juego de Gaertner, Pattanaik y Suzumura), `(true, true)`
es el único equilibrio de Nash: así se evita el ciclo, pero el resultado desperdicia porque ambos
prefieren estrictamente `(false, false)`. (2) Un pacto voluntario (N4) hacia `(false, false)`
mejora estrictamente a ambos respecto al equilibrio sin pacto y es óptimo de Pareto (recupera «no
desperdiciar» sin imponer nada a nadie). (3) Sin embargo, `(false, false)` no es equilibrio de
Nash: tanto Ana como Bruno salen ganando si rompen el pacto mientras el otro cumple, de modo que
la salida por N4 exige que el acuerdo sea vinculante o cuente con confianza. -/
theorem juego_y_pacto :
    (Equilibrio prefEntrometido (true, true) ∧
      (∀ s, Equilibrio prefEntrometido s → s = (true, true)) ∧
      (∀ i, prefEntrometido i (false, false) (true, true)) ∧
      ¬ OptimoPareto prefEntrometido (true, true)) ∧
    ((∀ i, prefEntrometido i (false, false) (true, true)) ∧
      OptimoPareto prefEntrometido (false, false)) ∧
    (¬ Equilibrio prefEntrometido (false, false) ∧
      prefEntrometido true (true, false) (false, false) ∧
      prefEntrometido false (false, true) (false, false)) := by
  have eqTT : Equilibrio prefEntrometido (true, true) :=
    ⟨fun a' => by cases a' <;> decide, fun b' => by cases b' <;> decide⟩
  have unico : ∀ s, Equilibrio prefEntrometido s → s = (true, true) := by
    rintro ⟨a, b⟩ ⟨hA, hB⟩
    cases a <;> cases b
    · exact absurd (by decide : prefEntrometido true (true, false) (false, false)) (hA true)
    · exact absurd (by decide : prefEntrometido true (true, true) (false, true)) (hA true)
    · exact absurd (by decide : prefEntrometido false (true, true) (true, false)) (hB true)
    · rfl
  have mejoraAmbos : ∀ i, prefEntrometido i (false, false) (true, true) :=
    fun i => by cases i <;> decide
  have paretoFF : OptimoPareto prefEntrometido (false, false) := by
    rintro ⟨a, b⟩ hall
    cases a <;> cases b
    · exact absurd (hall true) (by decide)
    · exact absurd (hall true) (by decide)
    · exact absurd (hall false) (by decide)
    · exact absurd (hall true) (by decide)
  exact ⟨⟨eqTT, unico, mejoraAmbos, fun op => op (false, false) mejoraAmbos⟩,
    ⟨mejoraAmbos, paretoFF⟩,
    ⟨fun ⟨hA, _⟩ => hA true (by decide), by decide, by decide⟩⟩

end Estudio35
