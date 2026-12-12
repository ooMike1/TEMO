/-!
# Estudio v0.39 · ¿Qué sociedad responde? Vínculo de actividad frente a terceros ajenos

Un accidente sin culpa exige saber qué grupo responde legítimamente. Cargar el
coste a un tercero ajeno que no participa en la actividad, no recibe beneficio
ni aceptó un seguro mutuo lo deja estrictamente peor sin vínculo causal ni
consentimiento (choca con N3). En cambio, un fondo ligado a quienes comparten
la actividad y sus ventajas —o aceptan un pacto mutuo (N4)— cubre el daño sin
empeorar a los participantes y sin tocar a los ajenos. Si el infortunio es
puramente ajeno a toda actividad y pacto, obligar a un extraño exige una
premisa normativa adicional (N1 o cuidado mutuo, v0.36).
-/

namespace Estudio39

/-- Situación de una persona respecto a una actividad o fondo común. -/
structure Miembro where
  participa : Bool
  acuerdo : Bool
  beneficio : Nat
  deriving DecidableEq, Repr

/-- Una regla de reparto asigna una cuota a cada perfil de miembro. -/
abbrev ReglaCuota := Miembro → Nat

/-- Persona completamente ajena: no participa, no pactó ni obtiene beneficio. -/
def esAjeno (m : Miembro) : Prop :=
  m.participa = false ∧ m.acuerdo = false ∧ m.beneficio = 0

/-- Una regla respeta a los terceros ajenos si no les cobra nada. -/
def RespetaAjenos (r : ReglaCuota) : Prop :=
  ∀ m : Miembro, esAjeno m → r m = 0

/-- Una regla es voluntariamente beneficiosa para quienes participan con
    beneficio suficiente si su cuota no supera su beneficio. -/
def NoEmpeoraParticipantes (r : ReglaCuota) : Prop :=
  ∀ m : Miembro, m.participa = true → r m ≤ m.beneficio

/-- Regla universal ciega: cobra una cuota fija `c` a todo el mundo, participe o no. -/
def cobroUniversal (c : Nat) : ReglaCuota := fun _ => c

/-- Regla ligada a la actividad o pacto: cobra `c` hasta el tope `m.beneficio` si
    participa, `c` si pactó voluntariamente, y `0` a quien es ajeno. -/
def fondoActividad (c : Nat) : ReglaCuota := fun m =>
  if m.participa then (if c ≤ m.beneficio then c else m.beneficio)
  else if m.acuerdo then c
  else 0

/-- Delimitación de quién responde legítimamente por un daño sin culpa. -/
theorem quien_responde_por_el_dano :
    -- 1. Cobrar cuota positiva a un tercero ajeno lo deja estrictamente peor
    --    que su beneficio (0) sin vínculo ni consentimiento.
    (∀ r : ReglaCuota, ∀ m : Miembro,
      esAjeno m → r m > 0 → m.beneficio < r m) ∧
    -- 2. Todo cobro universal con cuota `c > 0` viola el respeto a los ajenos.
    (∀ c : Nat, c > 0 → ¬ RespetaAjenos (cobroUniversal c)) ∧
    -- 3. El fondo ligado a la actividad respeta a los ajenos y nunca empeora a
    --    ningún participante respecto a no tener la actividad.
    (∀ c : Nat,
      RespetaAjenos (fondoActividad c) ∧ NoEmpeoraParticipantes (fondoActividad c)) ∧
    -- 4. Frontera objetivo/subjetivo: si nadie participa ni pactó (infortunio
    --    puro sin actividad compartida ni seguro previo), cualquier regla que
    --    respete a los ajenos recauda exactamente 0.
    (∀ r : ReglaCuota, RespetaAjenos r →
      ∀ m : Miembro, esAjeno m → r m = 0) ∧
    -- 5. En cambio, con un participante que obtiene beneficio 5 y un ajeno,
    --    el fondo de cuota 2 recauda 2 del participante (saldo positivo) y 0 del ajeno.
    (fondoActividad 2 { participa := true, acuerdo := false, beneficio := 5 } = 2 ∧
      fondoActividad 2 { participa := false, acuerdo := false, beneficio := 0 } = 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro r m haj hpos
    rw [haj.2.2]
    exact hpos
  · intro c hpos hresp
    have h0 : c = 0 := hresp { participa := false, acuerdo := false, beneficio := 0 } ⟨rfl, rfl, rfl⟩
    rw [h0] at hpos
    exact Nat.not_lt_zero 0 hpos
  · intro c
    refine ⟨?_, ?_⟩
    · intro m haj
      dsimp [fondoActividad]
      rw [haj.1, haj.2.1]
      rfl
    · intro m hpart
      dsimp [fondoActividad]
      rw [hpart]
      dsimp
      split
      · assumption
      · exact Nat.le_refl _
  · intro r hresp m haj
    exact hresp m haj
  · exact ⟨by decide, by decide⟩

end Estudio39
