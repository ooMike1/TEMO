import Estudio_v34.Poder

/-!
# Estudio v0.43 · Quien siente pero no puede cooperar ni pactar (cierre del hueco de la v0.19)

Recoge la exigencia budista de evitar el sufrimiento de todos los seres
sintientes (Śāntideva, citado en Goodman 2024) y cierra una pregunta abierta
desde la v0.19: ¿qué protección moral tiene un ser que siente pero no puede
firmar pactos ni aportar a la cooperación (bebés, personas con discapacidad
severa, animales sintientes)?
1. Las reglas basadas sólo en pacto (N4 aislada) o sólo en cooperación mutua
   (v0.19) dejan desprotegidos a los seres sintientes no cooperantes.
2. Proteger por sintiencia (N1 + no dañar) cubre a todos los seres que sienten,
   cooperen o no.
3. Límite honesto: proteger a quien no aporta beneficio mutuo no sale del puro
   interés ni de la reciprocidad comercial —exige aceptar N1 o cuidado universal—
   y, bajo «deber implica poder» (v0.34), otorga protección pasiva sin imponer
   deberes morales a quien no puede seguir normas.
-/

namespace Estudio43

/-- Rasgos relevantes de un ser frente a la comunidad moral. -/
structure Ser where
  siente : Bool
  puedePactar : Bool
  puedeCooperar : Bool
  puedeCumplirNormas : Bool
  deriving DecidableEq, Repr

/-- 1. Protección restringida a quienes pueden pactar. -/
def proteccionSoloPacto (s : Ser) : Bool := s.puedePactar

/-- 2. Protección restringida a quienes pueden cooperar. -/
def proteccionSoloCooperacion (s : Ser) : Bool := s.puedeCooperar

/-- 3. Protección basada en sintiencia (N1 y no dañar a todo ser sintiente). -/
def proteccionPorSintiencia (s : Ser) : Bool := s.siente

/-- Un ser sintiente vulnerable que no puede pactar, cooperar ni seguir normas. -/
def sintienteNoCooperante : Ser := ⟨true, false, false, false⟩

/-- Un agente moral adulto que siente, pacta, coopera y puede seguir normas. -/
def agenteCooperante : Ser := ⟨true, true, true, true⟩

/-- Un objeto inerte (no siente ni coopera). -/
def objetoInerte : Ser := ⟨false, false, false, false⟩

/-- Cumplimiento de normas en un mundo simple: sólo puede cumplir una norma
    quien tiene `puedeCumplirNormas = true`. -/
def cumpleSegunCapacidad (_m : Unit) (s : Ser) (_a : Unit) : Prop :=
  s.puedeCumplirNormas = true

/-- (1) Tanto `proteccionSoloPacto` como `proteccionSoloCooperacion` dejan sin
        protección a `sintienteNoCooperante`.
    (2) `proteccionPorSintiencia` protege a todo ser que siente (`s.siente = true`),
        incluyendo tanto a `agenteCooperante` como a `sintienteNoCooperante`, y
        no atribuye protección experiencial a `objetoInerte`.
    (3) Bajo «deber implica poder» (v0.34), un ser incapaz de cumplir normas
        (`puedeCumplirNormas = false`) no puede tener deberes morales, aunque
        esté protegido contra el daño (`proteccionPorSintiencia = true`). -/
theorem proteccion_de_no_cooperantes :
    (proteccionSoloPacto sintienteNoCooperante = false ∧
      proteccionSoloCooperacion sintienteNoCooperante = false) ∧
    ((∀ s : Ser, s.siente = true → proteccionPorSintiencia s = true) ∧
      proteccionPorSintiencia sintienteNoCooperante = true ∧
      proteccionPorSintiencia agenteCooperante = true ∧
      proteccionPorSintiencia objetoInerte = false) ∧
    (∀ debe : Ser → Unit → Prop,
      Estudio34.DeberImplicaPoder cumpleSegunCapacidad debe →
      ∀ s : Ser, s.puedeCumplirNormas = false → ¬ debe s ()) := by
  refine ⟨⟨rfl, rfl⟩, ⟨fun _ h => h, rfl, rfl, rfl⟩, ?_⟩
  intro debe dip s hno hdebe
  obtain ⟨_, hcumple⟩ := dip s () hdebe
  unfold cumpleSegunCapacidad at hcumple
  rw [hno] at hcumple
  exact nomatch hcumple

end Estudio43
