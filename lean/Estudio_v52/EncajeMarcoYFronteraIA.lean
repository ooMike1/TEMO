import Estudio_v42.MapaFrontera
import Estudio_v46.CriterioLeySobrante
import Estudio_v52.EscudoPersonaJuridicaYOperador
import Estudio_v52.CreadorOperadorYTutela
import Estudio_v52.ResponsabilidadCivilYEstatutoMoral

/-!
# Estudio v0.52 · Encaje con los siete pilares, criterio legal y mapa en tres zonas

Comprueba cómo encaja la exigencia sobre sistemas autónomos de IA —operador
identificable con respaldo real, responsabilidad del creador por fallos o abusos
previsibles sin tutela monopolística y separación entre responsabilidad civil y
precaución moral— con el resto del estudio (`Estudio42` y `Estudio46`):
1. **Caracterización e independencia de cuatro requisitos (`ReglaGobernanzaIA`):**
   - `operadorConRespaldo` (titular identificable con solvencia o fondo, sin
     pantalla jurídica vacía),
   - `creadorPorPrevisibilidad` (responsabilidad de diseño/servicio sin tutela
     perpetua que ahogue modelos abiertos),
   - `separacionEstatutoMoral` (responsabilidad civil separada de precaución por
     sintiencia),
   - `controlYCompetenciaAbierta` (sin poder unilateral de tutela ni barreras
     fijas excluyentes).
   Prueba existencia no trivial (`marcoJustoIA`) e independencia estricta con
   cuatro patologías aisladas.
2. **Encaje con el criterio de ley justificada (`Estudio46`):** exigir un
   operador identificable con capacidad de reparación o fondo compartido ante
   sistemas autónomos que afectan a terceros supera los cuatro filtros de
   `Estudio46.esLeyJustificada` (protege a terceros, la moral informal sola no
   basta entre desconocidos, evita más daño que su coste y mantiene claridad y
   acceso para actores pequeños), mientras una tutela monopolística compleja
   resulta ley sobrante (`esLeySobrante = true`).
3. **Encaje con el mapa de las tres zonas (`Estudio42`):**
   - *Zona objetiva:* coherente con transparencia, revocación y veto a dañar
     terceros en toda sociedad válida (`CumpleMarco`).
   - *Zona de solapamiento (pluralismo razonable):* ante sistemas autónomos de
     riesgo intermedio (`u1 ≤ r < u2`), dos sociedades igualmente válidas
     (`sociedadBase` y `sociedadAlternativa`) pueden elegir umbrales distintos
     para exigir seguro o fondo previo obligatorio (`exigeFondoPrevioIA`).
   - *Zona subjetiva:* dentro de la misma sociedad válida (`sociedadBase`),
     emplear o no sistemas autónomos en la propia esfera privada sin dañar a
     terceros (`Estudio42.opcionPrivada true / false`) pertenece a la libertad
     personal.
-/

namespace Estudio52

/-- Perfil evaluable de una regulación sobre sistemas autónomos de IA. -/
structure ReglaGobernanzaIA where
  operadorConRespaldo        : Bool
  creadorPorPrevisibilidad   : Bool
  separacionEstatutoMoral    : Bool
  controlYCompetenciaAbierta : Bool
  deriving DecidableEq, Repr

/-- Una regla de gobernanza de IA encaja con el estudio si reúne las cuatro
    condiciones a la vez. -/
def esGobernanzaIACoherente (r : ReglaGobernanzaIA) : Bool :=
  r.operadorConRespaldo &&
  r.creadorPorPrevisibilidad &&
  r.separacionEstatutoMoral &&
  r.controlYCompetenciaAbierta

/-- Marco coherente con el resto del estudio. -/
def marcoJustoIA : ReglaGobernanzaIA :=
  { operadorConRespaldo        := true
  , creadorPorPrevisibilidad   := true
  , separacionEstatutoMoral    := true
  , controlYCompetenciaAbierta := true }

/-- Cuatro patologías que cumplen tres condiciones y fallan exactamente una. -/
def escudoPersonaVacia : ReglaGobernanzaIA :=
  { marcoJustoIA with operadorConRespaldo := false }

def tutelaCiegaLaboratorio : ReglaGobernanzaIA :=
  { marcoJustoIA with creadorPorPrevisibilidad := false }

def confusionPersonaMoral : ReglaGobernanzaIA :=
  { marcoJustoIA with separacionEstatutoMoral := false }

def tutelaSinContrapeso : ReglaGobernanzaIA :=
  { marcoJustoIA with controlYCompetenciaAbierta := false }

/-- Exigencia de operador identificable con respaldo evaluada bajo los cuatro
    filtros de `Estudio46.LeyEvaluada`. -/
def leyOperadorResponsableIA : Estudio46.LeyEvaluada :=
  { protegeTerceroOComun := true
  , moralSuficiente      := false
  , danoEvitadoExtra     := 12
  , costeTotal           := 2
  , complejidad          := 3
  , capacidadAuditoria   := 5
  , costeFijoCumplir     := 1
  , margenPequeno        := 4 }

/-- Tutela perpetua obligatoria del laboratorio evaluada bajo `Estudio46`:
    hipercompleja y con coste fijo de tutela que expulsa a pequeños equipos. -/
def leyTutelaObligatoriaLab : Estudio46.LeyEvaluada :=
  { leyOperadorResponsableIA with complejidad := 8, costeFijoCumplir := 6 }

/-- Umbral plural para exigir seguro o fondo previo obligatorio ante sistemas
    autónomos de riesgo intermedio `riesgo`. -/
def exigeFondoPrevioIA (umbral riesgo : Nat) : Bool :=
  decide (umbral ≤ riesgo)

/-- (1) Caracterización exacta, existencia e independencia de las cuatro
        condiciones de `esGobernanzaIACoherente`.
    (2) Encaje con los cuatro filtros de `Estudio46`: `leyOperadorResponsableIA`
        está justificada (`esLeyJustificada = true`, `esLeySobrante = false`),
        mientras `leyTutelaObligatoriaLab` es descartada como ley sobrante
        (`esLeySobrante = true`).
    (3) Mapa de las tres zonas (`Estudio42`): núcleo objetivo preservado en toda
        sociedad válida, pluralismo razonable sobre umbrales de fondo previo
        ante riesgos intermedios (`u1 ≤ r < u2`) y libertad privada en el uso
        personal de IA sin dañar a terceros. -/
theorem encaje_marco_y_frontera_ia :
    ((∀ r : ReglaGobernanzaIA,
        esGobernanzaIACoherente r = true ↔
          r.operadorConRespaldo = true ∧
          r.creadorPorPrevisibilidad = true ∧
          r.separacionEstatutoMoral = true ∧
          r.controlYCompetenciaAbierta = true) ∧
      esGobernanzaIACoherente marcoJustoIA = true ∧
      esGobernanzaIACoherente escudoPersonaVacia = false ∧
      esGobernanzaIACoherente tutelaCiegaLaboratorio = false ∧
      esGobernanzaIACoherente confusionPersonaMoral = false ∧
      esGobernanzaIACoherente tutelaSinContrapeso = false) ∧
    (Estudio46.esLeyJustificada leyOperadorResponsableIA = true ∧
      Estudio46.esLeySobrante leyOperadorResponsableIA = false ∧
      Estudio46.esLeyJustificada leyTutelaObligatoriaLab = false ∧
      Estudio46.esLeySobrante leyTutelaObligatoriaLab = true) ∧
    ((∀ s : Estudio42.SociedadModelo, Estudio42.CumpleMarco s →
        s.transparente = true ∧
        s.revocable = true ∧
        ¬ Estudio41.AdmisibleN3 ⟨100, 1⟩) ∧
      (∀ u1 u2 r : Nat, u1 ≤ r → r < u2 →
        Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio42.CumpleMarco Estudio42.sociedadAlternativa ∧
        exigeFondoPrevioIA u1 r = true ∧
        exigeFondoPrevioIA u2 r = false) ∧
      (Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada true) ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada false) ∧
        Estudio41.AdmisibleN3 ⟨2, 0⟩)) := by
  refine ⟨⟨?_, by decide, by decide, by decide, by decide, by decide⟩,
          ⟨by decide, by decide, by decide, by decide⟩, ?_⟩
  · intro r
    simp only [esGobernanzaIACoherente, Bool.and_eq_true, and_assoc]
  · refine ⟨?_, ?_, ?_⟩
    · intro s hs
      have hm := Estudio42.mapa_de_las_tres_zonas.1 s hs
      exact ⟨hm.1, hm.2.1, hm.2.2.2.1⟩
    · intro u1 u2 r hu1 hr2
      refine ⟨Estudio42.pluralidad_y_fronteras.2.1.1,
              Estudio42.pluralidad_y_fronteras.2.1.2.1, ?_, ?_⟩
      · simp [exigeFondoPrevioIA, hu1]
      · simp [exigeFondoPrevioIA, Nat.not_le_of_gt hr2]
    · exact ⟨Estudio42.mapa_de_las_tres_zonas.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.2.2.2.2⟩

end Estudio52
