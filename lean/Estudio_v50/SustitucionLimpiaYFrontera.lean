import Estudio_v50.LimiteMinimizacionExtrema
import Estudio_v50.CuotasDesigualesYRegeneracion
import Estudio_v50.SobrecargaReparacionYSupererogacion
import Estudio_v42.MapaFrontera

/-!
# Estudio v0.50 · Sustitución limpia frente a recorte vital y mapa en tres zonas

Sintetiza los tres módulos anteriores mostrando por qué reducir la huella por
unidad de bienestar (sustitución limpia) supera tanto a contaminar sin límite
como a sacrificar necesidades vitales, fija cuatro requisitos independientes de
una regla ecológica coherente y la ubica en el mapa de tres zonas
(`Estudio42.MapaFrontera`):
1. **Dominancia de la sustitución limpia:** dada una necesidad vital `v > 0` y
   un techo ecológico `u`, un proceso limpio (`bienestar = v`, `huella = hL ≤ u`)
   evita el colapso a diferencia del proceso sucio (`u < hS`) y conserva
   estrictamente más bienestar vital que recortar la actividad vital (`0 < v`).
2. **Cuatro requisitos independientes (`ReglaEcologica`):**
   - respeta el mínimo vital sin sacrificar vidas (`respetaMinimoVital`),
   - respeta el techo sostenible colectivo (`respetaTechoSostenible`),
   - separa deber de no dañar / reparar de la regeneración supererogatoria
     (`separaDeberDeGenerosidad`),
   - prioriza subsistencia sobre lujo sin arruinar inocentes
     (`repartoProporcionado`).
   Prueba existencia no trivial (`marcoEcologicoJusto`) e independencia
   estricta mediante cuatro patologías (`ecologismoAntivital`,
   `extraccionSinTecho`, `exigenciaSinTope`, `cargaRuinaInocente`).
3. **Mapa de las tres zonas (v0.42):**
   - *Zona objetiva:* evitar el colapso común, respetar el mínimo vital y no
     imponer deberes imposibles.
   - *Zona de solapamiento (pluralismo razonable):* por encima del techo
     sostenible, dos sociedades válidas (`sociedadBase` y
     `sociedadAlternativa`) pueden elegir legítimamente márgenes preventivos
     distintos (`apruebaMargenVerde`) ante un riesgo intermedio `u1 ≤ r < u2`.
   - *Zona subjetiva:* dentro de la misma sociedad válida (`sociedadBase`),
     dedicar tiempo y medios propios a proyectos de regeneración neta negativa
     más allá de la propia cuota justa (`opcionPrivada true`) o a otros fines
     legítimos sin dañar a terceros (`false`) es una decisión libre.
-/

namespace Estudio50

/-- Perfil evaluable de una regla moral o institucional sobre huella ecológica. -/
structure ReglaEcologica where
  respetaMinimoVital       : Bool
  respetaTechoSostenible   : Bool
  separaDeberDeGenerosidad : Bool
  repartoProporcionado     : Bool
  deriving DecidableEq, Repr

/-- Una regla ecológica es coherente con el marco si cumple las cuatro
    condiciones a la vez. -/
def esReglaEcologicaCoherente (r : ReglaEcologica) : Bool :=
  r.respetaMinimoVital &&
  r.respetaTechoSostenible &&
  r.separaDeberDeGenerosidad &&
  r.repartoProporcionado

/-- Ejemplo válido que cumple las cuatro condiciones. -/
def marcoEcologicoJusto : ReglaEcologica :=
  { respetaMinimoVital       := true
  , respetaTechoSostenible   := true
  , separaDeberDeGenerosidad := true
  , repartoProporcionado     := true }

/-- Cuatro patologías que cumplen tres condiciones y fallan exactamente una:
    minimización antivital, extracción sin techo, exigencia regenerativa sin
    tope y reparto que arruina a inocentes. -/
def ecologismoAntivital : ReglaEcologica :=
  { marcoEcologicoJusto with respetaMinimoVital := false }

def extraccionSinTecho : ReglaEcologica :=
  { marcoEcologicoJusto with respetaTechoSostenible := false }

def exigenciaSinTope : ReglaEcologica :=
  { marcoEcologicoJusto with separaDeberDeGenerosidad := false }

def cargaRuinaInocente : ReglaEcologica :=
  { marcoEcologicoJusto with repartoProporcionado := false }

/-- Margen preventivo verde por encima del mínimo sostenible: una sociedad con
    umbral de precaución `umbral` adopta una restricción preventiva extra ante
    un riesgo ecológico `riesgo` cuando `umbral ≤ riesgo`. -/
def apruebaMargenVerde (umbral riesgo : Nat) : Bool :=
  decide (umbral ≤ riesgo)

/-- (1) Dominancia de la sustitución limpia: para todo bienestar vital `v > 0`,
        techo `u` y huellas `hL ≤ u < hS`, el proceso limpio evita el colapso
        (`false`, frente a `true` del sucio) y preserva estrictamente más
        bienestar vital que el recorte (`noVivir.bienestar < v`).
    (2) Caracterización exacta, existencia no trivial e independencia estricta
        de las cuatro condiciones de `esReglaEcologicaCoherente`.
    (3) Mapa de las tres zonas (v0.42):
        - Zona objetiva: en toda sociedad válida (`CumpleMarco s`), se mantiene
          el veto a dañar terceros (`¬ AdmisibleN3`) junto con transparencia y
          revocación en las reglas comunes.
        - Zona de solapamiento: para todo riesgo intermedio `u1 ≤ r < u2`, dos
          sociedades igualmente válidas (`sociedadBase` y `sociedadAlternativa`)
          discrepan legítimamente sobre el margen preventivo extra.
        - Zona subjetiva: en `sociedadBase`, emprender proyectos voluntarios de
          huella neta negativa más allá de la cuota justa (`opcionPrivada true`)
          o elegir otros fines pacíficos (`false`) es plenamente legítimo. -/
theorem sustitucion_limpia_y_frontera :
    (∀ v u hL hS : Nat, 0 < v → hL ≤ u → u < hS →
      Estudio43.colapsa u hS = true ∧
      Estudio43.colapsa u hL = false ∧
      noVivir.bienestar < (vivirBasico v hL).bienestar) ∧
    ((∀ r : ReglaEcologica,
        esReglaEcologicaCoherente r = true ↔
          r.respetaMinimoVital = true ∧
          r.respetaTechoSostenible = true ∧
          r.separaDeberDeGenerosidad = true ∧
          r.repartoProporcionado = true) ∧
      esReglaEcologicaCoherente marcoEcologicoJusto = true ∧
      esReglaEcologicaCoherente ecologismoAntivital = false ∧
      esReglaEcologicaCoherente extraccionSinTecho = false ∧
      esReglaEcologicaCoherente exigenciaSinTope = false ∧
      esReglaEcologicaCoherente cargaRuinaInocente = false) ∧
    ((∀ s : Estudio42.SociedadModelo, Estudio42.CumpleMarco s →
        s.transparente = true ∧
        s.revocable = true ∧
        ¬ Estudio41.AdmisibleN3 ⟨100, 1⟩) ∧
      (∀ u1 u2 r : Nat, u1 ≤ r → r < u2 →
        Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio42.CumpleMarco Estudio42.sociedadAlternativa ∧
        apruebaMargenVerde u1 r = true ∧
        apruebaMargenVerde u2 r = false) ∧
      (Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada true) ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada false) ∧
        Estudio41.AdmisibleN3 ⟨2, 0⟩)) := by
  refine ⟨?_, ⟨?_, by decide, by decide, by decide, by decide, by decide⟩, ?_⟩
  · intro v u hL hS hv hLu huS
    refine ⟨?_, ?_, hv⟩
    · simp [Estudio43.colapsa, huS]
    · simp [Estudio43.colapsa]
      omega
  · intro r
    simp only [esReglaEcologicaCoherente, Bool.and_eq_true, and_assoc]
  · refine ⟨?_, ?_, ?_⟩
    · intro s hs
      have hm := Estudio42.mapa_de_las_tres_zonas.1 s hs
      exact ⟨hm.1, hm.2.1, hm.2.2.2.1⟩
    · intro u1 u2 r hu1 hr2
      refine ⟨Estudio42.pluralidad_y_fronteras.2.1.1,
              Estudio42.pluralidad_y_fronteras.2.1.2.1, ?_, ?_⟩
      · simp [apruebaMargenVerde, hu1]
      · simp [apruebaMargenVerde]; omega
    · exact ⟨Estudio42.mapa_de_las_tres_zonas.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.2.2.2.2⟩

end Estudio50
