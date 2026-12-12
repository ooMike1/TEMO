/-!
# Estudio v0.39 · Mala suerte bruta frente a imprudencia evitable

Si un fondo social cubre por igual los accidentes imprevisibles y las
imprudencias evitables, quien ahorra en cuidado traspasa el daño al resto del
grupo. En un grupo de cualquier tamaño `n ≥ 2`, si evitar el daño cuesta `c`,
el daño evitable `n * q` supera a `c` (`c < n * q`), pero la fracción `q` que
paga cada uno es menor que `c` (`q < c`), entonces en un fondo ciego ser
imprudente domina estrictamente a ser prudente haga lo que hagan los demás, y
cuando todos son imprudentes todos quedan peor que si hubieran sido prudentes.
Filtrar el fondo por previsibilidad (cubrir sólo la mala suerte imprevisible y
dejar la imprudencia a cargo de quien la elige, Dworkin 2000) invierte el
incentivo: la prudencia pasa a dominar estrictamente en cualquier tamaño `n`.
-/

namespace Estudio39

/-- Conducta elegida por un miembro de la actividad compartida. -/
inductive Conducta where
  | prudente
  | imprudente
  deriving DecidableEq, Repr

/-- Coste individual en un grupo de tamaño `n` bajo un **fondo ciego** cuando
    `k` compañeros son imprudentes, cada imprudencia añade cuota `q` a todos y
    ser prudente cuesta `c`. -/
def costeCiegoGeneral (c q k : Nat) : Conducta → Nat
  | .prudente   => c + k * q
  | .imprudente => (k + 1) * q

/-- Coste individual bajo un **fondo filtrado** por previsibilidad: cada
    imprudente asume su daño evitable `n * q` (más la cuota `f` por accidentes
    imprevisibles, común a todos). -/
def costeFiltradoGeneral (n c q f : Nat) : Conducta → Nat
  | .prudente   => c + f
  | .imprudente => n * q + f

/-- Juego concreto de 2 personas con `c = 4`, `q = 3` (daño `d = 6`), bajo fondo ciego. -/
def costeCiegoAna : Conducta → Conducta → Nat
  | .prudente, .prudente     => 4
  | .prudente, .imprudente   => 4 + 3
  | .imprudente, .prudente   => 3
  | .imprudente, .imprudente => 3 + 3

def costeCiegoBruno (a b : Conducta) : Nat := costeCiegoAna b a

/-- Juego concreto de 2 personas bajo fondo filtrado (`c = 4`, `d = 6`, cuota de
    accidentes imprevisibles `f = 1`). -/
def costeFiltradoAna : Conducta → Conducta → Nat
  | .prudente, .prudente     => 4 + 1
  | .prudente, .imprudente   => 4 + 1
  | .imprudente, .prudente   => 6 + 1
  | .imprudente, .imprudente => 6 + 1

def costeFiltradoBruno (a b : Conducta) : Nat := costeFiltradoAna b a

/-- Equilibrio de Nash (en costes: nadie puede bajar su coste desviándose solo). -/
abbrev EsEquilibrioCoste (cA cB : Conducta → Conducta → Nat) (a b : Conducta) : Prop :=
  (∀ a' : Conducta, cA a b ≤ cA a' b) ∧
  (∀ b' : Conducta, cB a b ≤ cB a b')

/-- Un fondo ciego destruye los incentivos a la prudencia en cualquier tamaño de
    grupo `n = m + 2`; filtrarlo por previsibilidad devuelve la prudencia como
    estrategia dominante y único equilibrio. -/
theorem limite_del_fondo_ante_imprudencia :
    -- 1. Teorema general para cualquier grupo de `n = m + 2` miembros, coste de
    --    cuidado `c` y cuota por imprudencia `q` con `q < c < (m + 2) * q`:
    --    (a) en un fondo ciego ser imprudente ahorra frente a ser prudente ante
    --        cualquier número `k` de compañeros imprudentes;
    --    (b) pero cuando todos son imprudentes (`k = m + 1`), todos pagan más
    --        que si todos hubieran sido prudentes (`k = 0`);
    --    (c) en el fondo filtrado, ser prudente ahorra estrictamente frente a
    --        ser imprudente (manteniendo cubierta la cuota `f` de accidentes).
    (∀ m c q f : Nat, q < c → c < (m + 2) * q →
      (∀ k : Nat, costeCiegoGeneral c q k .imprudente < costeCiegoGeneral c q k .prudente) ∧
      costeCiegoGeneral c q 0 .prudente < costeCiegoGeneral c q (m + 1) .imprudente ∧
      costeFiltradoGeneral (m + 2) c q f .prudente <
        costeFiltradoGeneral (m + 2) c q f .imprudente) ∧
    -- 2. En el juego de 2 personas bajo fondo ciego, `(imprudente, imprudente)`
    --    es el único equilibrio y deja a ambos estrictamente peor que
    --    `(prudente, prudente)` (6 > 4).
    (EsEquilibrioCoste costeCiegoAna costeCiegoBruno .imprudente .imprudente ∧
      (∀ a b : Conducta,
        EsEquilibrioCoste costeCiegoAna costeCiegoBruno a b →
        a = .imprudente ∧ b = .imprudente) ∧
      costeCiegoAna .prudente .prudente < costeCiegoAna .imprudente .imprudente ∧
      costeCiegoBruno .prudente .prudente < costeCiegoBruno .imprudente .imprudente) ∧
    -- 3. En el juego de 2 personas bajo fondo filtrado, `(prudente, prudente)`
    --    es el único equilibrio y el prudente no paga por la imprudencia ajena.
    (EsEquilibrioCoste costeFiltradoAna costeFiltradoBruno .prudente .prudente ∧
      (∀ a b : Conducta,
        EsEquilibrioCoste costeFiltradoAna costeFiltradoBruno a b →
        a = .prudente ∧ b = .prudente) ∧
      costeFiltradoAna .prudente .imprudente = costeFiltradoAna .prudente .prudente) := by
  refine ⟨?_, ?_, ?_⟩
  · intro m c q f hqc hcd
    refine ⟨?_, ?_, ?_⟩
    · intro k
      dsimp [costeCiegoGeneral]
      rw [Nat.add_mul, Nat.one_mul, Nat.add_comm (k * q) q]
      exact Nat.add_lt_add_right hqc (k * q)
    · dsimp [costeCiegoGeneral]
      rw [Nat.zero_mul, Nat.add_zero]
      exact hcd
    · dsimp [costeFiltradoGeneral]
      exact Nat.add_lt_add_right hcd f
  · refine ⟨?_, ?_, by decide, by decide⟩
    · constructor <;> (intro x; cases x <;> decide)
    · intro a b ⟨hA, hB⟩
      cases a <;> cases b
      · exact absurd (hA .imprudente) (by decide)
      · exact absurd (hA .imprudente) (by decide)
      · exact absurd (hB .imprudente) (by decide)
      · exact ⟨rfl, rfl⟩
  · refine ⟨?_, ?_, by decide⟩
    · constructor <;> (intro x; cases x <;> decide)
    · intro a b ⟨hA, hB⟩
      cases a <;> cases b
      · exact ⟨rfl, rfl⟩
      · exact absurd (hB .prudente) (by decide)
      · exact absurd (hA .prudente) (by decide)
      · exact absurd (hA .prudente) (by decide)

end Estudio39
