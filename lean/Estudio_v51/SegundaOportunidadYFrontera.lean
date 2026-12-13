import Estudio_v39.Respaldo
import Estudio_v42.MapaFrontera
import Estudio_v51.ReformaGradualYReversibilidad
import Estudio_v51.CaducidadYPodaNormativa
import Estudio_v51.PortabilidadYMonopolioDeRed

/-!
# Estudio v0.51 · Suelo vital, segunda oportunidad ante deudas y mapa en tres zonas

Cierra la cuestión abierta en la v0.39 sobre el límite de subsistencia y la
segunda oportunidad al recobrar deudas de un culpable, e integra los cuatro
módulos de reforma prudente sobre el mapa de tres zonas (`Estudio42`):
1. **Paradoja del cobro asfixiante frente al suelo vital protegido:** cuando un
   culpable debe `D > ing`, gana `ing` por periodo y necesita un mínimo vital
   `0 < mVital < ing`, embargarlo entero en el periodo 1 lo hunde bajo el mínimo
   vital (`0 < mVital`), destruye su capacidad productiva futura y recobra sólo
   `ing`. Proteger su mínimo vital y cobrar sobre el excedente `ing - mVital`
   durante `T` periodos conserva su subsistencia y, siempre que
   `ing < T * (ing - mVital)`, **recobra estrictamente más dinero para la
   víctima o el fondo** (`ing < min D (T * (ing - mVital))`).
2. **Límite frente al perdón ciego (`Estudio39`) y frente a la deuda perpetua:**
   el perdón instantáneo sin esfuerzo borra la responsabilidad material del
   culpable (`Estudio39.respaldo_sin_perdon`), mientras que ante deudas que
   exceden todo el excedente de un horizonte vital `H` (`H * exc < D`), sin
   segunda oportunidad queda saldo perpetuo (`0 < D - H * exc`) pese al esfuerzo
   máximo sostenible.
3. **Caracterización e independencia de cuatro requisitos de reforma prudente
   (`ReglaReformaPrudente`):** piloto reversible, caducidad normativa acotada,
   portabilidad frente al encierro de red y suelo vital con segunda oportunidad.
   Prueba existencia no trivial (`reformaPrudenteJusta`) e independencia estricta
   mediante cuatro patologías aisladas.
4. **Ubicación en el mapa de tres zonas (v0.42):**
   - *Zona objetiva:* transparencia, revocación y veto a dañar terceros.
   - *Zona de solapamiento (pluralismo razonable):* dos sociedades válidas
     (`sociedadBase` y `sociedadAlternativa`) pueden fijar plazos distintos de
     caducidad normativa o de segunda oportunidad ante un plazo intermedio
     (`p1 < p ≤ p2`).
   - *Zona subjetiva:* en la misma sociedad válida, condonar voluntariamente una
     deuda propia o iniciar un experimento cívico voluntario sin imponerlo a
     terceros pertenece a la esfera privada libre.
-/

namespace Estudio51

/-- Recobro total de un embargo asfixiante que toma todo el ingreso del periodo
    1 (`ing`), deja al deudor por debajo del mínimo vital y anula su generación
    futura. -/
def recobroAsfixiante (D ing : Nat) : Nat :=
  if D ≤ ing then D else ing

/-- Recobro total en `T` periodos respetando cada periodo el mínimo vital
    `mVital` del deudor y aplicando el excedente `ing - mVital` al pago de `D`. -/
def recobroConSueloVital (D ing mVital T : Nat) : Nat :=
  if D ≤ T * (ing - mVital) then D else T * (ing - mVital)

/-- Saldo que seguiría pendiente tras aportar todo el excedente `exc` durante un
    horizonte completo de `H` periodos si no existiera segunda oportunidad. -/
def saldoSinSegundaOportunidad (D exc H : Nat) : Nat :=
  D - H * exc

/-- Perfil evaluable de una estrategia institucional de reforma y mantenimiento
    en el tiempo. -/
structure ReglaReformaPrudente where
  pilotoReversible             : Bool
  caducidadNormativa           : Bool
  salidaPortabilidad           : Bool
  sueloVitalYSegundaOportunidad : Bool
  deriving DecidableEq, Repr

/-- Una estrategia de reforma en el tiempo cumple el marco prudente si reúne
    simultáneamente las cuatro salvaguardas. -/
def esReformaPrudente (r : ReglaReformaPrudente) : Bool :=
  r.pilotoReversible &&
  r.caducidadNormativa &&
  r.salidaPortabilidad &&
  r.sueloVitalYSegundaOportunidad

/-- Estrategia válida que cumple las cuatro salvaguardas. -/
def reformaPrudenteJusta : ReglaReformaPrudente :=
  { pilotoReversible             := true
  , caducidadNormativa           := true
  , salidaPortabilidad           := true
  , sueloVitalYSegundaOportunidad := true }

/-- Cuatro patologías que cumplen tres salvaguardas y fallan exactamente una. -/
def reformaTotalCiega : ReglaReformaPrudente :=
  { reformaPrudenteJusta with pilotoReversible := false }

def acumulacionSinPoda : ReglaReformaPrudente :=
  { reformaPrudenteJusta with caducidadNormativa := false }

def encierroDeRed : ReglaReformaPrudente :=
  { reformaPrudenteJusta with salidaPortabilidad := false }

def deudaAsfixiante : ReglaReformaPrudente :=
  { reformaPrudenteJusta with sueloVitalYSegundaOportunidad := false }

/-- Regla de plazo en zona plural: una sociedad con plazo máximo `plazoMax`
    considera suficientemente corto un horizonte de revisión o segunda
    oportunidad `plazo` cuando `plazo ≤ plazoMax`. -/
def apruebaPlazo (plazoMax plazo : Nat) : Bool :=
  decide (plazo ≤ plazoMax)

/-- (1) Paradoja del cobro asfixiante: con `0 < mVital < ing < D` y
        `ing < T * (ing - mVital)`, proteger el mínimo vital del deudor no sólo
        respeta su subsistencia, sino que recobra estrictamente más dinero para
        la víctima o el fondo que asfixiarlo (`recobroAsfixiante < recobroConSueloVital`).
    (2) Contraste con los dos extremos: el perdón ciego borra la responsabilidad
        (`Estudio39.respaldo_sin_perdon`) mientras el cobro con suelo vital logra
        recobro positivo (`0 < recobroConSueloVital`); y ante una deuda impagable
        en un horizonte vital completo (`H * exc < D`), sin segunda oportunidad
        permanece deuda perpetua (`0 < saldoSinSegundaOportunidad`).
    (3) Caracterización exacta, existencia e independencia estricta de las
        cuatro salvaguardas de `esReformaPrudente`.
    (4) Mapa de las tres zonas (`Estudio42`): núcleo objetivo común, pluralismo
        razonable sobre plazos intermedios (`p1 < p ≤ p2`) y libertad privada
        para condonar voluntariamente deudas propias o impulsar pilotos
        voluntarios sin coacción. -/
theorem segunda_oportunidad_y_frontera :
    (∀ D ing mVital T : Nat,
      0 < mVital → mVital < ing → ing < D → ing < T * (ing - mVital) →
      recobroAsfixiante D ing < recobroConSueloVital D ing mVital T ∧
      0 < recobroConSueloVital D ing mVital T) ∧
    ((∀ dano recursos : Nat, recursos < dano →
        (Estudio39.fondoConPerdon dano recursos).pagaCulpableHoy +
          (Estudio39.fondoConPerdon dano recursos).deudaPendienteCulpable = 0 ∧
        ¬ Estudio39.CumpleRespaldoJusto dano recursos (Estudio39.fondoConPerdon dano recursos)) ∧
      (∀ D ing mVital T : Nat, 0 < D → mVital < ing → 0 < T →
        0 < recobroConSueloVital D ing mVital T) ∧
      (∀ D exc H : Nat, H * exc < D →
        0 < saldoSinSegundaOportunidad D exc H)) ∧
    ((∀ r : ReglaReformaPrudente,
        esReformaPrudente r = true ↔
          r.pilotoReversible = true ∧
          r.caducidadNormativa = true ∧
          r.salidaPortabilidad = true ∧
          r.sueloVitalYSegundaOportunidad = true) ∧
      esReformaPrudente reformaPrudenteJusta = true ∧
      esReformaPrudente reformaTotalCiega = false ∧
      esReformaPrudente acumulacionSinPoda = false ∧
      esReformaPrudente encierroDeRed = false ∧
      esReformaPrudente deudaAsfixiante = false) ∧
    ((∀ s : Estudio42.SociedadModelo, Estudio42.CumpleMarco s →
        s.transparente = true ∧
        s.revocable = true ∧
        ¬ Estudio41.AdmisibleN3 ⟨100, 1⟩) ∧
      (∀ p1 p p2 : Nat, p1 < p → p ≤ p2 →
        Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio42.CumpleMarco Estudio42.sociedadAlternativa ∧
        apruebaPlazo p1 p = false ∧
        apruebaPlazo p2 p = true) ∧
      (Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada true) ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada false) ∧
        Estudio41.AdmisibleN3 ⟨2, 0⟩)) := by
  refine ⟨?_, ⟨?_, ?_, ?_⟩, ⟨?_, by decide, by decide, by decide, by decide, by decide⟩, ?_⟩
  · intro D ing mVital T _ _ hingD hingT
    have hasf : recobroAsfixiante D ing = ing :=
      if_neg (Nat.not_le_of_gt hingD)
    rw [hasf]
    unfold recobroConSueloVital
    split
    · exact ⟨hingD, Nat.lt_of_le_of_lt (Nat.zero_le ing) hingD⟩
    · exact ⟨hingT, Nat.lt_of_le_of_lt (Nat.zero_le ing) hingT⟩
  · intro dano recursos hlt
    have h := Estudio39.respaldo_sin_perdon.2.1 dano recursos hlt
    exact ⟨h.2.1, h.2.2⟩
  · intro D ing mVital T hD hmi hT
    have hmul : 0 < T * (ing - mVital) := Nat.mul_pos hT (Nat.sub_pos_of_lt hmi)
    unfold recobroConSueloVital
    split
    · exact hD
    · exact hmul
  · intro D exc H hHD
    unfold saldoSinSegundaOportunidad
    exact Nat.sub_pos_of_lt hHD
  · intro r
    simp only [esReformaPrudente, Bool.and_eq_true, and_assoc]
  · refine ⟨?_, ?_, ?_⟩
    · intro s hs
      have hm := Estudio42.mapa_de_las_tres_zonas.1 s hs
      exact ⟨hm.1, hm.2.1, hm.2.2.2.1⟩
    · intro p1 p p2 hp1 hp2
      refine ⟨Estudio42.pluralidad_y_fronteras.2.1.1,
              Estudio42.pluralidad_y_fronteras.2.1.2.1, ?_, ?_⟩
      · simp [apruebaPlazo, Nat.not_le_of_gt hp1]
      · simp [apruebaPlazo, hp2]
    · exact ⟨Estudio42.mapa_de_las_tres_zonas.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.2.2.2.2⟩

end Estudio51
