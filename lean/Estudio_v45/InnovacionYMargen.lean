import Estudio_v17.Mercado

/-!
# Estudio v0.45 · Paradoja del margen cero instantáneo e innovación dinámica

Formaliza el choque entre «margen cero inmediato» y la creación de bienes nuevos
que exigen un coste fijo de invención `F > 0` (v0.17; Schumpeter vía SEP):
1. Forzar precio de coste (`q ≤ c`) desde el primer momento impide amortizar `F`
   y reduce el acceso a `0` (`Estudio17.el_precio_que_impide_inventar`).
2. En un horizonte de dos periodos, la **competencia dinámica** —margen temporal
   `p₁ > c` que amortiza `F` en el periodo 1 seguido de erosión competitiva al
   coste `c` en el periodo 2— supera estrictamente en acceso total tanto al margen
   cero forzado (`0`) como al monopolio permanente (`2 * D(p₁)`), manteniendo una
   suma de márgenes estrictamente positiva y estrictamente menor que la del
   monopolio permanente.
3. Vía alternativa explícita: si el coste fijo `F` se financia por adelantado
   fuera del precio unitario (fondo común, cooperativa de usuarios o mecenazgo),
   operar a precio de coste `c` desde el periodo 1 alcanza el acceso máximo
   `2 * D(c)`.
-/

namespace Estudio45

/-- Acceso acumulado en dos periodos cuando inventar cuesta `F` y se cobra `p₁`
    en el periodo 1 y `p₂` en el periodo 2 (si los márgenes acumulados no cubren
    `F`, el bien no se inventa y el acceso total es `0`). -/
def accesoDosPeriodos (demanda : Nat → Nat) (c F p₁ p₂ : Nat) : Nat :=
  if F ≤ (p₁ - c) * demanda p₁ + (p₂ - c) * demanda p₂
  then demanda p₁ + demanda p₂
  else 0

/-- Suma de márgenes unitarios sobre el coste `c` en los dos periodos. -/
def margenAcumuladoDosPeriodos (c p₁ p₂ : Nat) : Nat :=
  (p₁ - c) + (p₂ - c)

/-- Acceso acumulado en dos periodos cuando el coste fijo `F` ya fue cubierto
    por financiación previa independiente del precio unitario. -/
def accesoConFinanciacionPrevia (demanda : Nat → Nat) (p₁ p₂ : Nat) : Nat :=
  demanda p₁ + demanda p₂

/-- (1) Margen cero inmediato impide inventar (v0.17): para todo `F > 0` y
        `q ≤ c`, el acceso es `0`, mientras cualquier precio viable `p₁` logra
        acceso positivo.
    (2) Superioridad de la competencia dinámica `(p₁, c)`: si `p₁` amortiza `F`
        en el periodo 1 (`F ≤ (p₁ - c) * demanda p₁`) y bajar al coste amplía el
        acceso (`demanda p₁ < demanda c`), entonces:
        - margen cero forzado `(c, c)` da acceso `0`;
        - monopolio permanente `(p₁, p₁)` da acceso `2 * demanda p₁ > 0`;
        - competencia dinámica `(p₁, c)` da `demanda p₁ + demanda c`,
          estrictamente mayor que ambos extremos;
        - su margen acumulado es estrictamente positivo (`0 < p₁ - c`) y
          estrictamente menor que el del monopolio permanente (`p₁ - c < 2*(p₁ - c)`).
    (3) Si `F` se financia previamente aparte, operar a coste `(c, c)` logra el
        acceso máximo `2 * demanda c`, estrictamente superior incluso a `(p₁, c)`. -/
theorem margen_temporal_e_innovacion :
    (∀ (demanda : Nat → Nat) (c F p₁ q : Nat),
      0 < F →
      F ≤ (p₁ - c) * demanda p₁ →
      q ≤ c →
      Estudio17.acceso demanda c F q = 0 ∧
      0 < Estudio17.acceso demanda c F p₁) ∧
    (∀ (demanda : Nat → Nat) (c F p₁ : Nat),
      0 < F →
      F ≤ (p₁ - c) * demanda p₁ →
      demanda p₁ < demanda c →
      accesoDosPeriodos demanda c F c c = 0 ∧
      accesoDosPeriodos demanda c F c c < accesoDosPeriodos demanda c F p₁ p₁ ∧
      accesoDosPeriodos demanda c F p₁ p₁ < accesoDosPeriodos demanda c F p₁ c ∧
      0 < margenAcumuladoDosPeriodos c p₁ c ∧
      margenAcumuladoDosPeriodos c p₁ c < margenAcumuladoDosPeriodos c p₁ p₁) ∧
    (∀ (demanda : Nat → Nat) (c F p₁ : Nat),
      0 < F →
      F ≤ (p₁ - c) * demanda p₁ →
      demanda p₁ < demanda c →
      accesoDosPeriodos demanda c F p₁ c < accesoConFinanciacionPrevia demanda c c) := by
  refine ⟨?_, ?_, ?_⟩
  · intro demanda c F p₁ q hF hcubre hq
    exact Estudio17.el_precio_que_impide_inventar demanda c F hF p₁ q hcubre hq
  · intro demanda c F p₁ hF hcubre hmas
    have hdpos : 0 < demanda p₁ := by
      rcases Nat.eq_zero_or_pos (demanda p₁) with h | h
      · rw [h, Nat.mul_zero] at hcubre; omega
      · exact h
    have hmpos : 0 < p₁ - c := by
      rcases Nat.eq_zero_or_pos (p₁ - c) with h | h
      · rw [h, Nat.zero_mul] at hcubre; omega
      · exact h
    have h0 : accesoDosPeriodos demanda c F c c = 0 := by
      unfold accesoDosPeriodos
      simp only [Nat.sub_self, Nat.zero_mul, Nat.add_zero]
      have hnot : ¬ F ≤ 0 := by omega
      exact if_neg hnot
    have hcubre_mono : F ≤ (p₁ - c) * demanda p₁ + (p₁ - c) * demanda p₁ :=
      Nat.le_trans hcubre (Nat.le_add_right _ _)
    have hcubre_din : F ≤ (p₁ - c) * demanda p₁ + (c - c) * demanda c := by
      simpa [Nat.sub_self] using hcubre
    have hmono : accesoDosPeriodos demanda c F p₁ p₁ = demanda p₁ + demanda p₁ :=
      if_pos hcubre_mono
    have hdin : accesoDosPeriodos demanda c F p₁ c = demanda p₁ + demanda c :=
      if_pos hcubre_din
    refine ⟨h0, ?_, ?_, ?_, ?_⟩
    · rw [h0, hmono]; omega
    · rw [hmono, hdin]; exact Nat.add_lt_add_left hmas (demanda p₁)
    · unfold margenAcumuladoDosPeriodos; omega
    · unfold margenAcumuladoDosPeriodos; omega
  · intro demanda c F p₁ _ hcubre hmas
    have hcubre_din : F ≤ (p₁ - c) * demanda p₁ + (c - c) * demanda c := by
      simpa [Nat.sub_self] using hcubre
    have hdin : accesoDosPeriodos demanda c F p₁ c = demanda p₁ + demanda c :=
      if_pos hcubre_din
    rw [hdin]
    unfold accesoConFinanciacionPrevia
    exact Nat.add_lt_add_right hmas (demanda c)

end Estudio45
