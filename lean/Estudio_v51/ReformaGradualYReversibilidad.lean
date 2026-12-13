import Estudio_v43.Interdependencia

/-!
# Estudio v0.51 · Reforma gradual reversible frente a reforma total e irreversibilidad

Formaliza el argumento de la ingeniería social gradual (*piecemeal social
engineering*, Popper 1945 vía Thornton 2026; «experimentos de vida» federales,
Follesdal 2022) bajo incertidumbre sobre si una reforma resultará beneficiosa o
dañina, junto con su coste real y su límite inverso:
1. **Acotación de catástrofe y evitación de ruina:** en una sociedad de `n ≥ 2`
   comunidades y horizonte `T ≥ 2`, probar una reforma incierta en `1` comunidad
   piloto y revertirla con coste `cRev` si falla pierde `d + cRev`, mientras
   imponerla de golpe a toda la sociedad sin marcha atrás pierde `n * T * d`.
   Siempre que `cRev < (n * T - 1) * d`, el piloto pierde estrictamente menos; y
   ante un umbral de ruina social `R` con `d + cRev ≤ R < n * T * d`, la reforma
   total arruina a la sociedad mientras el piloto evita la ruina.
2. **Condición exacta de reversibilidad:** `danoPiloto d cRev < danoTotal n T d`
   si y sólo si `cRev + d < n * T * d`; si el coste de deshacer el piloto iguala
   o rebasa el daño total, la ventaja en el peor caso desaparece.
3. **Coste explícito de prudencia (cuando la reforma sí es buena):** si la
   reforma produce ganancia `g > 0` por comunidad y periodo, esperar un periodo
   de prueba en `1` comunidad tiene un coste de oportunidad exacto de
   `(n - 1) * g` frente a aplicarla de golpe a las `n` comunidades.
4. **Límite inverso ante colapso irreversible con retraso (`Estudio43`):** si
   esperar un periodo de demora lleva la carga acumulada sobre el techo
   irrecuperable (`u < stock + cargaInercia`) mientras actuar de inmediato lo
   mantiene bajo techo (`stock + cargaSegura ≤ u`), la demora cruza el umbral
   de colapso (`true` frente a `false`).
-/

namespace Estudio51

/-- Ganancia acumulada de imponer de golpe una reforma beneficiosa en `n`
    comunidades durante `T` periodos (`g` por comunidad y periodo). -/
def gananciaTotal (n T g : Nat) : Nat :=
  n * T * g

/-- Daño acumulado de imponer de golpe y sin vuelta atrás una reforma dañina en
    `n` comunidades durante `T` periodos (`d` por comunidad y periodo). -/
def danoTotal (n T d : Nat) : Nat :=
  n * T * d

/-- Ganancia acumulada de un piloto local en `1` comunidad durante el periodo 1
    seguido de extensión a las `n` comunidades en los `T - 1` periodos
    restantes. -/
def gananciaPiloto (n T g : Nat) : Nat :=
  g + n * (T - 1) * g

/-- Daño acotado de un piloto local en `1` comunidad revertido tras el periodo 1
    con coste de reversión `cRev`. -/
def danoPiloto (d cRev : Nat) : Nat :=
  d + cRev

/-- Una pérdida arruina a la sociedad si supera el umbral soportable `R`. -/
def arruinaSociedad (R perdida : Nat) : Bool :=
  decide (R < perdida)

/-- (1) Si `2 ≤ n`, `2 ≤ T`, `0 < d`, el piloto es reversible con coste
        `cRev < (n * T - 1) * d` y `d + cRev ≤ R < n * T * d`, entonces el
        piloto pierde estrictamente menos que la reforma total irreversible y
        evita la ruina social que la reforma total provoca.
    (2) Equivalencia exacta de la ventaja en el peor caso: el piloto daña menos
        si y sólo si `d + cRev < n * T * d`.
    (3) Honestidad sobre el coste del piloto: cuando la reforma resulta
        beneficiosa (`0 < g`), el piloto deja de ganar exactamente `(n - 1) * g`
        en el periodo inicial (`gananciaPiloto < gananciaTotal`).
    (4) Límite contra «esperar siempre»: ante un umbral irreversible `u` que la
        inercia de demora rebasa (`u < stock + cargaInercia`) mientras la acción
        inmediata respeta (`stock + cargaSegura ≤ u`), demorar dispara el
        colapso en `Estudio43.colapsa`. -/
theorem reforma_gradual_y_reversibilidad :
    (∀ n T d cRev R : Nat,
      2 ≤ n → 2 ≤ T → 0 < d →
      cRev < (n * T - 1) * d →
      danoPiloto d cRev ≤ R →
      R < danoTotal n T d →
      danoPiloto d cRev < danoTotal n T d ∧
      arruinaSociedad R (danoPiloto d cRev) = false ∧
      arruinaSociedad R (danoTotal n T d) = true) ∧
    (∀ n T d cRev : Nat,
      danoPiloto d cRev < danoTotal n T d ↔ d + cRev < n * T * d) ∧
    (∀ n T g : Nat,
      2 ≤ n → 2 ≤ T → 0 < g →
      gananciaPiloto n T g + (n - 1) * g = gananciaTotal n T g ∧
      gananciaPiloto n T g < gananciaTotal n T g) ∧
    (∀ u stock cargaSegura cargaInercia : Nat,
      stock + cargaSegura ≤ u →
      u < stock + cargaInercia →
      Estudio43.colapsa u (stock + cargaSegura) = false ∧
      Estudio43.colapsa u (stock + cargaInercia) = true) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n T d cRev R hn hT hd hrev hRpil hRtot
    have hlt : danoPiloto d cRev < danoTotal n T d := Nat.lt_of_le_of_lt hRpil hRtot
    refine ⟨hlt, ?_, ?_⟩
    · simp [arruinaSociedad]; omega
    · simp [arruinaSociedad, hRtot]
  · intro n T d cRev
    rfl
  · intro n T g hn hT hg
    have hTsplit : 1 + (T - 1) = T := by omega
    have hnsplit : 1 + (n - 1) = n := by omega
    have heq : gananciaPiloto n T g + (n - 1) * g = gananciaTotal n T g := by
      unfold gananciaPiloto gananciaTotal
      calc
        g + n * (T - 1) * g + (n - 1) * g
            = (1 + (n - 1)) * g + n * (T - 1) * g := by
                rw [Nat.add_mul, Nat.one_mul]; omega
        _ = n * g + n * (T - 1) * g := by rw [hnsplit]
        _ = (n * 1 + n * (T - 1)) * g := by rw [Nat.mul_one, Nat.add_mul]
        _ = n * (1 + (T - 1)) * g := by rw [← Nat.mul_add]
        _ = n * T * g := by rw [hTsplit]
    have hpos : 0 < (n - 1) * g := Nat.mul_pos (by omega) hg
    exact ⟨heq, by omega⟩
  · intro u stock cargaSegura cargaInercia hseg hcol
    refine ⟨?_, ?_⟩
    · simp [Estudio43.colapsa]; omega
    · simp [Estudio43.colapsa, hcol]

end Estudio51
