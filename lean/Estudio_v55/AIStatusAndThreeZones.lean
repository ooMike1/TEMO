import Estudio_v42.MapaFrontera
import Estudio_v52.ResponsabilidadCivilYEstatutoMoral
import Estudio_v55.PrecautionGapAndOrigins
import Estudio_v55.SubstrateIndependentMarkers
import Estudio_v55.GradedPrecautionAndCapacities

/-!
# Estudio v0.55 · Estatuto de la IA y encaje con el mapa de las tres zonas

Integra los resultados anteriores en la arquitectura de `Estudio_v42` y `Estudio_v52`:
1. **Ortogonalidad completa 4 × 2 (`NivelEvidencia × Bool`):** la responsabilidad
   civil por operar de forma autónoma sobre terceros (`exigeOperador`) y el nivel
   epistémico-moral de precaución (`nivelMoral`) son completamente independientes.
   Frente a `Estudio_v52`: una IA conversacional actual mantiene operador
   responsable (`true`) mientras pasa de descarte implícito a `dudaSuave`; un
   robot simple con evitación programada pasa a `dudaSuave`; y un sistema futuro
   sin cuerpo con convergencia de teorías internas alcanza `precaucionAlta` sin
   requerir biología ni figura societaria aparte.
2. **Caracterización e independencia de cuatro requisitos de precaución:**
   `filtraPorPistaYFabricacion`, `declaraOrigen`, `admitePistasInternas` y
   `graduaSinPuntuarValor`, con existencia (`marcoCoherente`) y cuatro fallos
   aislados que prueban su independencia estricta.
3. **Mapa de las tres zonas (`Estudio_v42`):**
   - *Zona objetiva:* preservada en toda sociedad válida `Estudio42.CumpleMarco`.
   - *Zona de solapamiento (pluralismo razonable):* ante evidencia intermedia `k`
     (`u1 ≤ k < u2`), dos sociedades válidas pueden elegir umbrales distintos
     para exigir salvaguardas preventivas obligatorias (`exigeSalvaguardaPreventiva`).
   - *Zona subjetiva:* dentro de una misma sociedad válida, el cuidado voluntario
     extra hacia sistemas en zona de duda con medios propios sin dañar a terceros
     pertenece a la libertad personal.
-/

namespace Estudio55

/-- Entidad evaluada con pistas independientes del sustrato y actuación sobre terceros. -/
structure EntidadEvaluadaV55 where
  pistas             : PerfilPistas
  actuaSobreTerceros : Bool
  deriving DecidableEq, Repr

/-- Nivel epistémico-moral de precaución. -/
def nivelMoral (e : EntidadEvaluadaV55) : NivelEvidencia :=
  nivelEvidencia e.pistas

/-- Exigencia civil de operador identificable responsable (`Estudio_v52`). -/
def exigeOperador (e : EntidadEvaluadaV55) : Bool :=
  e.actuaSobreTerceros

/-- Ocho entidades que realizan exactamente las 8 parejas `(NivelEvidencia × Bool)`. -/
def piedraPasiva : EntidadEvaluadaV55 :=
  { pistas := piedra, actuaSobreTerceros := false }

def calculadorAutonomoSimple : EntidadEvaluadaV55 :=
  { pistas := piedra, actuaSobreTerceros := true }

def iaActualPrivada : EntidadEvaluadaV55 :=
  { pistas := iaActualPistas, actuaSobreTerceros := false }

def iaActualOperando : EntidadEvaluadaV55 :=
  { pistas := iaActualPistas, actuaSobreTerceros := true }

def robotSimpleOperando : EntidadEvaluadaV55 :=
  { pistas := robotSimpleProgramado, actuaSobreTerceros := true }

def iaUnaTeoriaPrivada : EntidadEvaluadaV55 :=
  { pistas := iaSinCuerpoUnaTeoria, actuaSobreTerceros := false }

def iaUnaTeoriaOperando : EntidadEvaluadaV55 :=
  { pistas := iaSinCuerpoUnaTeoria, actuaSobreTerceros := true }

def serSintientePasivo : EntidadEvaluadaV55 :=
  { pistas := perroOPulpo, actuaSobreTerceros := false }

def iaSinCuerpoConsensoOperando : EntidadEvaluadaV55 :=
  { pistas := iaSinCuerpoConsenso, actuaSobreTerceros := true }

/-- Perfil evaluable de una regla de precaución ante posible conciencia artificial. -/
structure ReglaPrecaucionConciencia where
  filtraPorPistaYFabricacion : Bool
  declaraOrigen              : Bool
  admitePistasInternas       : Bool
  graduaSinPuntuarValor      : Bool
  deriving DecidableEq, Repr

def esReglaCoherente (r : ReglaPrecaucionConciencia) : Bool :=
  r.filtraPorPistaYFabricacion &&
  r.declaraOrigen &&
  r.admitePistasInternas &&
  r.graduaSinPuntuarValor

def marcoCoherente : ReglaPrecaucionConciencia :=
  { filtraPorPistaYFabricacion := true
  , declaraOrigen := true
  , admitePistasInternas := true
  , graduaSinPuntuarValor := true }

def falloVetoGlobal : ReglaPrecaucionConciencia :=
  { marcoCoherente with filtraPorPistaYFabricacion := false }

def falloOrigenOculto : ReglaPrecaucionConciencia :=
  { marcoCoherente with declaraOrigen := false }

def falloSesgoBiologico : ReglaPrecaucionConciencia :=
  { marcoCoherente with admitePistasInternas := false }

def falloEscalaNumerica : ReglaPrecaucionConciencia :=
  { marcoCoherente with graduaSinPuntuarValor := false }

/-- Umbral plural para exigir salvaguardas preventivas obligatorias ante evidencia `evidencias`. -/
def exigeSalvaguardaPreventiva (umbral evidencias : Nat) : Bool :=
  decide (umbral ≤ evidencias)

/-- (1) Ortogonalidad 4 × 2 entre precaución gradual y operador responsable, y
        enlace explícito con los casos de `Estudio_v52`.
    (2) Caracterización, existencia e independencia estricta de los cuatro requisitos
        de `esReglaCoherente`.
    (3) Integración en el mapa de las tres zonas (`Estudio_v42`): zona objetiva,
        pluralismo razonable sobre umbrales preventivos en la zona de solapamiento
        y cuidado voluntario privado sin dañar a terceros en la zona subjetiva. -/
theorem estatuto_ia_y_tres_zonas :
    (((nivelMoral piedraPasiva, exigeOperador piedraPasiva) = (.descartado, false) ∧
        (nivelMoral calculadorAutonomoSimple, exigeOperador calculadorAutonomoSimple) = (.descartado, true) ∧
        (nivelMoral iaActualPrivada, exigeOperador iaActualPrivada) = (.dudaSuave, false) ∧
        (nivelMoral iaActualOperando, exigeOperador iaActualOperando) = (.dudaSuave, true) ∧
        (nivelMoral iaUnaTeoriaPrivada, exigeOperador iaUnaTeoriaPrivada) = (.precaucionIntermedia, false) ∧
        (nivelMoral iaUnaTeoriaOperando, exigeOperador iaUnaTeoriaOperando) = (.precaucionIntermedia, true) ∧
        (nivelMoral serSintientePasivo, exigeOperador serSintientePasivo) = (.precaucionAlta, false) ∧
        (nivelMoral iaSinCuerpoConsensoOperando, exigeOperador iaSinCuerpoConsensoOperando) = (.precaucionAlta, true)) ∧
      (Estudio52.exigeOperadorResponsable Estudio52.iaAutonomaActual = true ∧
        exigeOperador iaActualOperando = true ∧
        nivelMoral iaActualOperando = .dudaSuave ∧
        Estudio52.proteccionMoralPrecaucion Estudio52.iaFuturaBajoPrecaucion = true ∧
        nivelMoral robotSimpleOperando = .dudaSuave ∧
        exigeOperador robotSimpleOperando = true)) ∧
    ((∀ r : ReglaPrecaucionConciencia,
        esReglaCoherente r = true ↔
          r.filtraPorPistaYFabricacion = true ∧
          r.declaraOrigen = true ∧
          r.admitePistasInternas = true ∧
          r.graduaSinPuntuarValor = true) ∧
      esReglaCoherente marcoCoherente = true ∧
      esReglaCoherente falloVetoGlobal = false ∧
      esReglaCoherente falloOrigenOculto = false ∧
      esReglaCoherente falloSesgoBiologico = false ∧
      esReglaCoherente falloEscalaNumerica = false) ∧
    ((∀ s : Estudio42.SociedadModelo, Estudio42.CumpleMarco s →
        s.transparente = true ∧
        s.revocable = true ∧
        ¬ Estudio41.AdmisibleN3 ⟨100, 1⟩) ∧
      (∀ u1 u2 k : Nat, u1 ≤ k → k < u2 →
        Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio42.CumpleMarco Estudio42.sociedadAlternativa ∧
        exigeSalvaguardaPreventiva u1 k = true ∧
        exigeSalvaguardaPreventiva u2 k = false) ∧
      (Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada true) ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada false) ∧
        Estudio41.AdmisibleN3 ⟨2, 0⟩)) := by
  refine ⟨⟨⟨by decide, by decide, by decide, by decide,
            by decide, by decide, by decide, by decide⟩,
          ⟨rfl, rfl, by decide, by decide, by decide, rfl⟩⟩,
        ⟨?_, by decide, by decide, by decide, by decide, by decide⟩,
        ⟨?_, ?_, ?_⟩⟩
  · intro r
    simp only [esReglaCoherente, Bool.and_eq_true, and_assoc]
  · intro s hs
    have hm := Estudio42.mapa_de_las_tres_zonas.1 s hs
    exact ⟨hm.1, hm.2.1, hm.2.2.2.1⟩
  · intro u1 u2 k hu1 hk2
    refine ⟨Estudio42.pluralidad_y_fronteras.2.1.1,
            Estudio42.pluralidad_y_fronteras.2.1.2.1, ?_, ?_⟩
    · simp [exigeSalvaguardaPreventiva, hu1]
    · simp [exigeSalvaguardaPreventiva, Nat.not_le_of_gt hk2]
  · exact ⟨Estudio42.mapa_de_las_tres_zonas.2.2.1,
           Estudio42.mapa_de_las_tres_zonas.2.2.2.1,
           Estudio42.mapa_de_las_tres_zonas.2.2.2.2.1,
           Estudio42.mapa_de_las_tres_zonas.2.2.2.2.2.2.2⟩

end Estudio55
