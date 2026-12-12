import Estudio_v38.Previsibilidad

/-!
# Estudio v0.39 · Accidentes sin culpa y reparto del golpe

En un accidente imprevisible (`previsible = 0`, `dano > 0`), ni la víctima ni
el causante tienen culpa (v0.38). Si sólo se reparte la carga entre esos dos
inocentes, un daño mayor que el doble del umbral soportable arruina al menos a
uno de los dos. Un fondo compartido entre quienes participan en la actividad
común repara por completo a la víctima, mantiene a todos por debajo del umbral
de ruina y deja a cada participante con saldo neto positivo.
-/

namespace Estudio39

open Estudio38

/-- Reparto bilateral de un daño `d` entre el causante inocente (`pA`) y la
    víctima inocente (`pV`): ambos cubren exactamente `d`. -/
def RepartoBilateral (d pA pV : Nat) : Prop :=
  pA + pV = d

/-- Un reparto bilateral sin ruina mantiene a los dos inocentes por debajo o en
    el umbral soportable `u`. -/
def SinRuinaBilateral (u pA pV : Nat) : Prop :=
  pA ≤ u ∧ pV ≤ u

/-- Un fondo compartido entre `n` participantes con cuota `c` y beneficio `b`
    de la actividad común repara un daño `d` sin arruinar ni empeorar a nadie. -/
def FondoCompartidoValido (d u n c b : Nat) : Prop :=
  d ≤ n * c ∧ c ≤ u ∧ c ≤ b

/-- Un accidente imprevisible deja culpa cero, impide cualquier reparto
    bilateral sin ruina cuando `d > 2 * u`, y admite un fondo compartido que
    repara el daño entero sin arruinar ni empeorar a ningún participante. -/
theorem empate_entre_inocentes :
    -- 1. En todo accidente imprevisible el causante no tiene culpa, aunque haya daño real.
    (∀ d : Nat, d > 0 →
      culpa { previsible := 0, dano := d } = 0 ∧
      reparacion { previsible := 0, dano := d } = d) ∧
    -- 2. Imposibilidad bilateral general: si `2 * u < d`, ningún reparto entre
    --    dos inocentes evita arruinar al menos a uno por encima de `u`.
    (∀ d u pA pV : Nat,
      RepartoBilateral d pA pV → 2 * u < d → ¬ SinRuinaBilateral u pA pV) ∧
    -- 3. En particular, dejar sin pago al causante arruina a la víctima y hacer
    --    pagar todo al causante arruina al causante.
    (∀ d u : Nat, u < d →
      ¬ SinRuinaBilateral u 0 d ∧ ¬ SinRuinaBilateral u d 0) ∧
    -- 4. Suficiencia general del reparto colectivo: si `n` miembros aportan `c`
    --    con `d ≤ n * c`, `c ≤ u` y `c ≤ b`, todos quedan sin ruina y con saldo no negativo.
    (∀ d u n c b : Nat,
      d ≤ n * c → c ≤ u → c ≤ b → FondoCompartidoValido d u n c b) ∧
    -- 5. Testigo concreto: daño 10, umbral 4, 5 miembros, cuota 2, beneficio 3.
    ((∀ pA pV : Nat, RepartoBilateral 10 pA pV → ¬ SinRuinaBilateral 4 pA pV) ∧
      FondoCompartidoValido 10 4 5 2 3) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro d _
    exact ⟨rfl, rfl⟩
  · intro d u pA pV hrep hgt hsr
    have hsum : pA + pV ≤ u + u := Nat.add_le_add hsr.1 hsr.2
    rw [hrep, ← Nat.two_mul] at hsum
    exact Nat.not_lt.2 hsum hgt
  · intro d u hlt
    exact ⟨fun h => Nat.not_lt.2 h.2 hlt, fun h => Nat.not_lt.2 h.1 hlt⟩
  · intro d u n c b hcov hruin hben
    exact ⟨hcov, hruin, hben⟩
  · refine ⟨?_, ?_⟩
    · intro pA pV hrep hsr
      have hsum : pA + pV ≤ 4 + 4 := Nat.add_le_add hsr.1 hsr.2
      rw [hrep] at hsum
      exact absurd hsum (by decide)
    · exact ⟨by decide, by decide, by decide⟩

end Estudio39
