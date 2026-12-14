import Estudio_v42.MapaFrontera
import Estudio_v46.CriterioLeySobrante
import Estudio_v56.UnilateralExclusionAndFirstArrival
import Estudio_v56.ProvisosAndScarcity
import Estudio_v56.AddedValueVsRawResource

/-!
# Estudio v0.56 · Regímenes legítimos de recursos, pluralismo institucional y mapa de tres zonas

Reúne las condiciones de legitimidad sobre la apropiación y uso de recursos
naturales y las integra en el criterio de leyes sobrantes (`Estudio_v46`) y el
mapa de las tres zonas (`Estudio_v42`):

1. **Caracterización e independencia de cuatro requisitos de legitimidad:**
   proteger el valor añadido (`protegeValorAnadido`), garantizar la subsistencia
   vital (`garantizaSubsistencia`), respetar límites ecológicos compartidos
   (`respetaTechoEcologico`) y compensar o acordar la exclusión sobre recursos
   escasos no creados (`compensaOAcuerdaExclusion`), probando la independencia
   estricta mediante cuatro fallos aislados.
2. **Pluralismo institucional válido:** tres diseños institucionales distintos
   —propiedad privada acotada, uso privado con renta sobre el recurso puro y
   gestión común local— cumplen simultáneamente los cuatro requisitos sin que
   la lógica imponga un único molde.
3. **Filtros de ley sobrante (`Estudio_v46`):** una regla mínima para proteger
   lo vital, los bienes comunes y compensar la exclusión supera los cuatro
   filtros (`esLeyJustificada = true`), mientras una burocracia valuatoria opaca
   y pesada queda marcada como sobrante (`esLeySobrante = true`).
4. **Encaje en el mapa de las tres zonas (`Estudio_v42`):**
   - *Zona objetiva:* transparencia, revocación y veto contra dañar a terceros
     en toda sociedad válida `Estudio42.CumpleMarco`.
   - *Zona de solapamiento (pluralismo razonable):* porcentaje o umbral de renta
     natural (`apruebaCuotaRentaNatural`) y elección entre diseños válidos.
   - *Zona subjetiva:* destino libre de los frutos propios legítimos en la
     esfera privada sin dañar a terceros.
-/

namespace Estudio56

/-- Perfil normativo de un régimen sobre el uso y apropiación de recursos naturales. -/
structure RegimenPropiedadNatural where
  protegeValorAnadido       : Bool
  garantizaSubsistencia     : Bool
  respetaTechoEcologico     : Bool
  compensaOAcuerdaExclusion : Bool
  deriving DecidableEq, Repr

/-- Un régimen de propiedad natural es legítimo si cumple las cuatro condiciones. -/
def esRegimenLegitimo (r : RegimenPropiedadNatural) : Bool :=
  r.protegeValorAnadido &&
  r.garantizaSubsistencia &&
  r.respetaTechoEcologico &&
  r.compensaOAcuerdaExclusion

/-- Marco que satisface simultáneamente las cuatro condiciones de legitimidad. -/
def marcoLegitimoRecursos : RegimenPropiedadNatural :=
  { protegeValorAnadido := true
  , garantizaSubsistencia := true
  , respetaTechoEcologico := true
  , compensaOAcuerdaExclusion := true }

/-- Cuatro patologías aisladas que suspenden exactamente un requisito cada una. -/
def falloConfiscacionTrabajo : RegimenPropiedadNatural :=
  { marcoLegitimoRecursos with protegeValorAnadido := false }

def falloAcaparamientoVital : RegimenPropiedadNatural :=
  { marcoLegitimoRecursos with garantizaSubsistencia := false }

def falloColapsoComun : RegimenPropiedadNatural :=
  { marcoLegitimoRecursos with respetaTechoEcologico := false }

def falloExclusionGratuita : RegimenPropiedadNatural :=
  { marcoLegitimoRecursos with compensaOAcuerdaExclusion := false }

/-- Tres diseños institucionales distintos compatibles con un suelo común justo. -/
inductive FormaInstitucional where
  | propiedadAcotada
  | usoPrivadoConRentaNatural
  | gestionComunLocal
  deriving DecidableEq, Repr

/-- Diseño institucional completo de acceso a recursos naturales. -/
structure DisenoInstitucionalRecursos where
  forma   : FormaInstitucional
  regimen : RegimenPropiedadNatural
  deriving DecidableEq, Repr

def disenoPropiedadAcotada : DisenoInstitucionalRecursos :=
  { forma := .propiedadAcotada, regimen := marcoLegitimoRecursos }

def disenoRentaNatural : DisenoInstitucionalRecursos :=
  { forma := .usoPrivadoConRentaNatural, regimen := marcoLegitimoRecursos }

def disenoComunalLocal : DisenoInstitucionalRecursos :=
  { forma := .gestionComunLocal, regimen := marcoLegitimoRecursos }

/-- Regla común mínima para proteger subsistencia, bienes comunes y cuentas
    claras de exclusión, evaluada bajo `Estudio46.LeyEvaluada`. -/
def reglaMinimaRecursos : Estudio46.LeyEvaluada :=
  { protegeTerceroOComun := true
  , moralSuficiente      := false
  , danoEvitadoExtra     := 10
  , costeTotal           := 2
  , complejidad          := 3
  , capacidadAuditoria   := 5
  , costeFijoCumplir     := 1
  , margenPequeno        := 4 }

/-- Burocracia opaca de licencias y tasación compleja que excede la auditoría
    ciudadana y expulsa al actor pequeño (`Estudio46`). -/
def burocraciaOpacaRecursos : Estudio46.LeyEvaluada :=
  { reglaMinimaRecursos with complejidad := 8, costeFijoCumplir := 6 }

/-- Umbral plural en zona de solapamiento para el porcentaje `porcentaje` de
    renta pura del recurso retenido o compartido. -/
def apruebaCuotaRentaNatural (umbral porcentaje : Nat) : Bool :=
  decide (umbral ≤ porcentaje)

/-- (1) Caracterización exacta, existencia e independencia estricta de las cuatro
        condiciones de `esRegimenLegitimo`.
    (2) Tres formas institucionales distintas (`propiedadAcotada`,
        `usoPrivadoConRentaNatural`, `gestionComunLocal`) satisfacen el marco
        legítimo.
    (3) Encaje en el criterio de cuatro filtros (`Estudio_v46`): la regla mínima
        supera los cuatro filtros mientras la burocracia opaca resulta sobrante.
    (4) Encaje en el mapa de las tres zonas (`Estudio_v42`): invariantes
        objetivas (`transparente`, `revocable`, veto a dañar terceros),
        pluralismo razonable en umbrales de cuota natural (`u1 ≤ p < u2`), y
        libertad privada sobre los frutos legítimos propios. -/
theorem regimenes_propiedad_y_tres_zonas :
    ((∀ r : RegimenPropiedadNatural,
        esRegimenLegitimo r = true ↔
          r.protegeValorAnadido = true ∧
          r.garantizaSubsistencia = true ∧
          r.respetaTechoEcologico = true ∧
          r.compensaOAcuerdaExclusion = true) ∧
      esRegimenLegitimo marcoLegitimoRecursos = true ∧
      esRegimenLegitimo falloConfiscacionTrabajo = false ∧
      esRegimenLegitimo falloAcaparamientoVital = false ∧
      esRegimenLegitimo falloColapsoComun = false ∧
      esRegimenLegitimo falloExclusionGratuita = false) ∧
    (esRegimenLegitimo disenoPropiedadAcotada.regimen = true ∧
      esRegimenLegitimo disenoRentaNatural.regimen = true ∧
      esRegimenLegitimo disenoComunalLocal.regimen = true ∧
      disenoPropiedadAcotada.forma ≠ disenoRentaNatural.forma ∧
      disenoRentaNatural.forma ≠ disenoComunalLocal.forma ∧
      disenoPropiedadAcotada.forma ≠ disenoComunalLocal.forma) ∧
    (Estudio46.esLeyJustificada reglaMinimaRecursos = true ∧
      Estudio46.esLeySobrante reglaMinimaRecursos = false ∧
      Estudio46.esLeySobrante burocraciaOpacaRecursos = true) ∧
    ((∀ s : Estudio42.SociedadModelo, Estudio42.CumpleMarco s →
        s.transparente = true ∧
        s.revocable = true ∧
        ¬ Estudio41.AdmisibleN3 ⟨100, 1⟩) ∧
      (∀ u1 u2 p : Nat, u1 ≤ p → p < u2 →
        Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio42.CumpleMarco Estudio42.sociedadAlternativa ∧
        apruebaCuotaRentaNatural u1 p = true ∧
        apruebaCuotaRentaNatural u2 p = false) ∧
      (Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada true) ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada false) ∧
        Estudio41.AdmisibleN3 ⟨2, 0⟩)) := by
  refine ⟨⟨?_, by decide, by decide, by decide, by decide, by decide⟩,
    ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩,
    ⟨by decide, by decide, by decide⟩,
    ⟨?_, ?_, ?_⟩⟩
  · intro r
    simp only [esRegimenLegitimo, Bool.and_eq_true, and_assoc]
  · intro s hs
    have hm := Estudio42.mapa_de_las_tres_zonas.1 s hs
    exact ⟨hm.1, hm.2.1, hm.2.2.2.1⟩
  · intro u1 u2 p hu1 hp2
    refine ⟨Estudio42.pluralidad_y_fronteras.2.1.1,
            Estudio42.pluralidad_y_fronteras.2.1.2.1, ?_, ?_⟩
    · simp [apruebaCuotaRentaNatural, hu1]
    · simp [apruebaCuotaRentaNatural, Nat.not_le_of_gt hp2]
  · exact ⟨Estudio42.mapa_de_las_tres_zonas.2.2.1,
           Estudio42.mapa_de_las_tres_zonas.2.2.2.1,
           Estudio42.mapa_de_las_tres_zonas.2.2.2.2.1,
           Estudio42.mapa_de_las_tres_zonas.2.2.2.2.2.2.2⟩

end Estudio56
