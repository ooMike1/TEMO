/-!
# Estudio v0.40 · Contrapesos, transparencia y el límite de la colusión

Repartir el poder entre dos órganos que se vigilan mutuamente (Montesquieu
1748; Madison 1788) frena la corrupción unilateral: si uno es honesto, atrapa
al otro. Pero este módulo muestra su límite exacto: si el sistema es opaco o
los ciudadanos no pueden revocar a las autoridades, existe un equilibrio de
**colusión** en el que ambos órganos se reparten el botín y salen ganando a
costa de la comunidad. Sólo al cerrar el circuito de reciprocidad con
**transparencia** y **revocación o salida** de los afectados desaparece la
colusión y `(honesto, honesto)` queda como único equilibrio.
-/

namespace Estudio40

/-- Actitud de cada órgano de control o gestión. -/
inductive Actitud where
  | honesto
  | corrupto
  deriving DecidableEq, Repr

/-- Pago de un árbitro único sin contrapeso: `2` si es honesto, `6` si abusa. -/
def pagoUnico : Actitud → Nat
  | .honesto  => 2
  | .corrupto => 6

/-- Pago del órgano A en un sistema de dos contrapesos recíprocos según si hay
    `transparente` (los afectados ven el abuso conjunto) y `revocable` (los
    afectados pueden destituir o salir).
    - Ambos honestos: pago `2`.
    - Uno corrupto y el otro honesto: el honesto lo denuncia; el corrupto recibe
      `1` (sancionado) y el honesto `2`.
    - Ambos corruptos (colusión): si hay transparencia Y revocación, los
      ciudadanos los destituyen y sancionan (`1`); en otro caso se reparten el
      botín y cobran `4` cada uno. -/
def pagoA (transparente revocable : Bool) : Actitud → Actitud → Nat
  | .honesto,  _         => 2
  | .corrupto, .honesto  => 1
  | .corrupto, .corrupto => if transparente && revocable then 1 else 4

/-- Juego simétrico para el órgano B. -/
def pagoB (transparente revocable : Bool) (a b : Actitud) : Nat :=
  pagoA transparente revocable b a

/-- Equilibrio de Nash (en pagos: nadie mejora desviándose solo). -/
abbrev EsEquilibrioPago (uA uB : Actitud → Actitud → Nat) (a b : Actitud) : Prop :=
  (∀ a' : Actitud, uA a' b ≤ uA a b) ∧
  (∀ b' : Actitud, uB a b' ≤ uB a b)

/-- (1) Un árbitro único sin contrapeso prefiere estrictamente corromperse (`2 < 6`).
    (2) Contrapesos opacos (`false, false`): frenan la corrupción unilateral
        (`(honesto, honesto)` es equilibrio), pero admiten un equilibrio de
        colusión `(corrupto, corrupto)` que paga más a ambos (`2 < 4`).
    (3) Transparencia sin revocación (`true, false`) ni revocación sin
        transparencia (`false, true`) bastan por sí solas: en ambos casos
        `(corrupto, corrupto)` sigue siendo equilibrio.
    (4) Circuito completo de reciprocidad (`true, true`): con contrapesos,
        transparencia y revocación/salida ciudadana, `(honesto, honesto)` es el
        único equilibrio de Nash y la colusión queda descartada. -/
theorem contrapesos_y_colusion :
    (pagoUnico .honesto < pagoUnico .corrupto) ∧
    (EsEquilibrioPago (pagoA false false) (pagoB false false) .honesto .honesto ∧
      EsEquilibrioPago (pagoA false false) (pagoB false false) .corrupto .corrupto ∧
      pagoA false false .honesto .honesto < pagoA false false .corrupto .corrupto) ∧
    (EsEquilibrioPago (pagoA true false) (pagoB true false) .corrupto .corrupto ∧
      EsEquilibrioPago (pagoA false true) (pagoB false true) .corrupto .corrupto) ∧
    (EsEquilibrioPago (pagoA true true) (pagoB true true) .honesto .honesto ∧
      ∀ a b : Actitud,
        EsEquilibrioPago (pagoA true true) (pagoB true true) a b →
        a = .honesto ∧ b = .honesto) := by
  refine ⟨by decide, ?_, ?_, ?_⟩
  · refine ⟨?_, ?_, by decide⟩
    · constructor <;> (intro x; cases x <;> decide)
    · constructor <;> (intro x; cases x <;> decide)
  · constructor
    · constructor <;> (intro x; cases x <;> decide)
    · constructor <;> (intro x; cases x <;> decide)
  · refine ⟨?_, ?_⟩
    · constructor <;> (intro x; cases x <;> decide)
    · intro a b ⟨hA, hB⟩
      cases a <;> cases b
      · exact ⟨rfl, rfl⟩
      · exact absurd (hB .honesto) (by decide)
      · exact absurd (hA .honesto) (by decide)
      · exact absurd (hA .honesto) (by decide)

end Estudio40
