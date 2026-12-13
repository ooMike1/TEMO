import Estudio_v49.VerificacionSinArbitro
import Estudio_v49.FronteraMundoFisico
import Estudio_v49.ConcentracionYComunes
import Estudio_v42.MapaFrontera

/-!
# Estudio v0.49 · Condiciones de uso adecuado y mapa en tres zonas

Sintetiza los tres módulos anteriores en un criterio operativo de cuatro
condiciones independientes que fijan cuándo un registro abierto sin árbitro
único aporta valor real sin requerir arbitraje externo de fondo (Nakamoto 2008;
de Bruin, Herzog, O'Neill y Sandberg 2023 [2018]), y traza la frontera entre
zona objetiva, solapamiento y zona subjetiva (`Estudio42.MapaFrontera`):
1. **Cuatro condiciones independientes (`CasoRegistro`):**
   - verifica hechos puramente digitales internos al registro
     (`hechoPuramenteDigital`);
   - mantiene validación dispersa sin captura mayoritaria
     (`poderAtacante < poderHonesto`);
   - respeta límites frente a daños no asumidos en bienes comunes físicos
     (`externosCubiertos`);
   - opera bajo participación voluntaria e informada (`participacionVoluntaria`).
2. **Existencia no trivial e independencia estricta:** `registroAbiertoValido`
   supera las cuatro condiciones, mientras cuatro patologías independientes
   (`contratoFisicoSinOraculo`, `redCapturadaPorMayoria`,
   `consumoSinLimiteComun` y `adopcionForzada`) cumplen tres y fallan una sola
   cada una.
3. **Mapa de las tres zonas (v0.42):**
   - *Zona objetiva:* en toda sociedad válida (`CumpleMarco s`), los asuntos
     físicos comunes siguen requiriendo transparencia verificable, revocación y
     veto a dañar terceros (`Estudio42.MapaFrontera`).
   - *Zona de solapamiento (pluralismo razonable):* ante un riesgo intermedio
     de fraude (`u1 ≤ r < u2`), dos sociedades válidas (`sociedadBase` y
     `sociedadAlternativa`) pueden elegir legítimamente de modo distinto entre
     priorizar pagos directos irreversibles (`prefiereIrreversible`) o exigir
     mediación reversible.
   - *Zona subjetiva:* dentro de la misma sociedad válida (`sociedadBase`),
     elegir libremente un medio de pago abierto sin intermediario
     (`opcionPrivada true`) o un sistema mediado con marcha atrás (`false`),
     sin dañar a terceros, es una elección privada legítima.
-/

namespace Estudio49

/-- Perfil evaluable de un caso de uso para un registro abierto sin árbitro
    único (como una cadena de bloques). -/
structure CasoRegistro where
  hechoPuramenteDigital   : Bool
  poderHonesto            : Nat
  poderAtacante           : Nat
  externosCubiertos       : Bool
  participacionVoluntaria : Bool
  deriving DecidableEq, Repr

/-- Un uso de registro abierto sin árbitro único se sostiene por sí solo si
    supera las cuatro condiciones a la vez. -/
def esAdecuadoSinArbitro (r : CasoRegistro) : Bool :=
  r.hechoPuramenteDigital &&
  redSegura r.poderHonesto r.poderAtacante &&
  r.externosCubiertos &&
  r.participacionVoluntaria

/-- Ejemplo válido: libro contable o medio de pago puramente digital, con
    validación dispersa, sin daños externos no cubiertos y de uso voluntario. -/
def registroAbiertoValido : CasoRegistro :=
  { hechoPuramenteDigital   := true
  , poderHonesto            := 70
  , poderAtacante           := 30
  , externosCubiertos       := true
  , participacionVoluntaria := true }

/-- Cuatro patologías que cumplen tres condiciones y fallan exactamente una:
    pretender juzgar hechos físicos sin oráculo, red capturada por mayoría,
    impacto sin límite sobre bienes comunes y adopción obligatoria sin N4. -/
def contratoFisicoSinOraculo : CasoRegistro :=
  { registroAbiertoValido with hechoPuramenteDigital := false }

def redCapturadaPorMayoria : CasoRegistro :=
  { registroAbiertoValido with poderAtacante := 70 }

def consumoSinLimiteComun : CasoRegistro :=
  { registroAbiertoValido with externosCubiertos := false }

def adopcionForzada : CasoRegistro :=
  { registroAbiertoValido with participacionVoluntaria := false }

/-- Regla de preferencia entre pago directo irreversible y sistema con
    mediación: una sociedad con umbral de tolerancia al riesgo `umbral` elige
    el pago irreversible cuando el riesgo estimado `riesgo < umbral`. -/
def prefiereIrreversible (umbral riesgo : Nat) : Bool :=
  decide (riesgo < umbral)

/-- (1) Caracterización exacta de `esAdecuadoSinArbitro`.
    (2) Existencia no trivial (`registroAbiertoValido`) e independencia
        estricta de las cuatro condiciones mediante cuatro patologías que
        fallan exactamente una condición cada una.
    (3) Mapa de las tres zonas (v0.42):
        - Zona objetiva: toda sociedad válida sigue exigiendo transparencia,
          revocación y respeto a terceros (la tecnología no sustituye el suelo
          común físico).
        - Zona de solapamiento: para todo riesgo intermedio `u1 ≤ r < u2`, dos
          sociedades válidas (`sociedadBase` y `sociedadAlternativa`) discrepan
          con coherencia sobre preferir pago irreversible o mediado.
        - Zona subjetiva: dentro de `sociedadBase`, elegir voluntariamente un
          medio digital abierto (`opcionPrivada true`) o un sistema mediado
          (`false`) sin dañar a terceros es plenamente legítimo. -/
theorem herramienta_digital_y_frontera :
    (∀ r : CasoRegistro,
      esAdecuadoSinArbitro r = true ↔
        r.hechoPuramenteDigital = true ∧
        r.poderAtacante < r.poderHonesto ∧
        r.externosCubiertos = true ∧
        r.participacionVoluntaria = true) ∧
    (esAdecuadoSinArbitro registroAbiertoValido = true ∧
      esAdecuadoSinArbitro contratoFisicoSinOraculo = false ∧
      esAdecuadoSinArbitro redCapturadaPorMayoria = false ∧
      esAdecuadoSinArbitro consumoSinLimiteComun = false ∧
      esAdecuadoSinArbitro adopcionForzada = false) ∧
    ((∀ s : Estudio42.SociedadModelo, Estudio42.CumpleMarco s →
        s.transparente = true ∧
        s.revocable = true ∧
        ¬ Estudio41.AdmisibleN3 ⟨100, 1⟩) ∧
      (∀ u1 u2 r : Nat, u1 ≤ r → r < u2 →
        Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio42.CumpleMarco Estudio42.sociedadAlternativa ∧
        prefiereIrreversible u1 r = false ∧
        prefiereIrreversible u2 r = true) ∧
      (Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada true) ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada false) ∧
        Estudio41.AdmisibleN3 ⟨2, 0⟩)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro r
    simp only [esAdecuadoSinArbitro, redSegura, Bool.and_eq_true,
      decide_eq_true_eq, and_assoc]
  · exact ⟨by decide, by decide, by decide, by decide, by decide⟩
  · refine ⟨?_, ?_, ?_⟩
    · intro s hs
      have hm := Estudio42.mapa_de_las_tres_zonas.1 s hs
      exact ⟨hm.1, hm.2.1, hm.2.2.2.1⟩
    · intro u1 u2 r hu1 hr2
      refine ⟨Estudio42.pluralidad_y_fronteras.2.1.1,
              Estudio42.pluralidad_y_fronteras.2.1.2.1, ?_, ?_⟩
      · simp [prefiereIrreversible]; omega
      · simp [prefiereIrreversible, hr2]
    · exact ⟨Estudio42.mapa_de_las_tres_zonas.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.2.2.2.2⟩

end Estudio49
