import Estudio_v47.AsimetriaYComposibilidad
import Estudio_v47.IdeasFuerzaYCorte
import Estudio_v47.CapturaDelCensor
import Estudio_v42.MapaFrontera

/-!
# Estudio v0.47 · Requisitos de la defensa legítima y frontera objetivo/subjetivo

Sintetiza los tres módulos anteriores en un criterio operativo de cuatro
requisitos independientes para distinguir una defensa legítima de la sociedad
abierta de un abuso censor (Popper 1945; Rawls 1971, § 35; Forst 2026; Howard
2024), y traza exactamente la frontera entre zona objetiva, solapamiento y
zona subjetiva (`Estudio42.MapaFrontera`):
1. **Cuatro requisitos independientes (`MedidaDefensa`):**
   - responde a conducta coactiva o peligro inminente sin margen de debate;
   - emplea un criterio verificable (`ambiguedad ≤ capacidadAuditoria`) con
     prueba pública;
   - somete al árbitro a control recíproco y revocación ciudadana;
   - es proporcionada (`costeMedida < danoEvitado`).
2. **Existencia no trivial e independencia estricta:** existe una defensa
   legítima que pasa los cuatro requisitos (refutando tanto la tolerancia
   indefensa como la tesis de que todo límite es igual de arbitrario), y fallar
   cualquiera de los cuatro convierte la medida en ilegítima (cuatro
   patologías independientes: censura de ideas, etiqueta vaga, censor sin
   control y represión desproporcionada).
3. **Estabilidad institucional de Rawls (1971, § 35) y mapa de tres zonas:**
   - **Zona objetiva:** si la amenaza coactiva alcanza o supera la solidez de
     las instituciones abiertas (`solidez ≤ amenaza`), la defensa se activa con
     independencia del margen de cautela elegido; si la amenaza más el margen
     queda por debajo de la solidez (`amenaza + margen < solidez`), no cabe
     restricción preventiva.
   - **Zona de solapamiento (pluralismo razonable, v0.42):** en la franja gris
     preventiva (`amenaza + m1 < solidez ≤ amenaza + m2`), dos sociedades
     igualmente válidas bajo `Estudio42.CumpleMarco` (`sociedadBase` y
     `sociedadAlternativa`) discrepan legítimamente sobre adelantar o esperar
     la medida preventiva.
   - **Zona subjetiva (esfera privada):** dentro de una misma sociedad válida,
     las elecciones privadas de crítica, asociación o distancia social sin
     coacción ni daño a terceros admiten libremente tanto una opción como su
     contraria (`Estudio42.opcionPrivada`).
-/

namespace Estudio47

/-- Perfil evaluable de una medida restrictiva propuesta «en defensa de la
    tolerancia». -/
structure MedidaDefensa where
  coaccionOInminencia  : Bool
  tienePruebaPublica   : Bool
  ambiguedad           : Nat
  capacidadAuditoria   : Nat
  controlReciproco     : Bool
  revocable            : Bool
  danoEvitado          : Nat
  costeMedida          : Nat
  deriving DecidableEq, Repr

/-- Requisito 1: actúa sobre fuerza, amenaza o daño inminente sin margen de
    debate (no sobre meras opiniones debatibles). -/
def pasaReqConducta (m : MedidaDefensa) : Bool :=
  m.coaccionOInminencia

/-- Requisito 2: prueba pública y criterio claro dentro de la capacidad
    ciudadana de auditoría. -/
def pasaReqClaridadYPrueba (m : MedidaDefensa) : Bool :=
  m.tienePruebaPublica &&
  Estudio46.transparenciaEfectiva m.ambiguedad m.capacidadAuditoria

/-- Requisito 3: el árbitro está sometido a contrapeso recíproco y revocación
    ciudadana. -/
def pasaReqControl (m : MedidaDefensa) : Bool :=
  m.controlReciproco && m.revocable

/-- Requisito 4: el coste de la restricción es estrictamente menor que el daño
    real que evita. -/
def pasaReqProporcionalidad (m : MedidaDefensa) : Bool :=
  decide (m.costeMedida < m.danoEvitado)

/-- Una defensa de la sociedad abierta es legítima si supera los cuatro
    requisitos a la vez. -/
def esDefensaLegitima (m : MedidaDefensa) : Bool :=
  pasaReqConducta m &&
  pasaReqClaridadYPrueba m &&
  pasaReqControl m &&
  pasaReqProporcionalidad m

/-- Ejemplo de defensa legítima de la sociedad abierta (supera los cuatro
    requisitos). -/
def defensaAbiertaValida : MedidaDefensa :=
  { coaccionOInminencia := true
  , tienePruebaPublica  := true
  , ambiguedad          := 2
  , capacidadAuditoria  := 5
  , controlReciproco    := true
  , revocable           := true
  , danoEvitado         := 10
  , costeMedida         := 2 }

/-- Cuatro patologías que cumplen tres requisitos y fallan uno solo cada una:
    censura de ideas debatibles, etiqueta vaga sin prueba auditable, censor sin
    control recíproco y represión desproporcionada. -/
def censuraDeIdeas : MedidaDefensa :=
  { defensaAbiertaValida with coaccionOInminencia := false }

def etiquetaVaga : MedidaDefensa :=
  { defensaAbiertaValida with ambiguedad := 8 }

def censorSinControl : MedidaDefensa :=
  { defensaAbiertaValida with revocable := false }

def represionDesproporcionada : MedidaDefensa :=
  { defensaAbiertaValida with costeMedida := 10 }

/-- Umbral de defensa preventiva inspirado en Rawls (1971, § 35): dada la
    solidez de las instituciones libres `solidez`, la magnitud de una amenaza
    intolerante `amenaza` y el margen de cautela `margen` de la sociedad, se
    activa restricción preventiva cuando `solidez ≤ amenaza + margen`. -/
def activaDefensaPreventiva (solidez margen amenaza : Nat) : Bool :=
  decide (solidez ≤ amenaza + margen)

/-- (1) Caracterización exacta de `esDefensaLegitima`.
    (2) Existencia no trivial: `defensaAbiertaValida` cumple los cuatro
        requisitos.
    (3) Independencia estricta de los cuatro requisitos: `censuraDeIdeas`,
        `etiquetaVaga`, `censorSinControl` y `represionDesproporcionada`
        cumplen tres requisitos cada una y fallan el restante, quedando
        descartadas (`false`).
    (4) Estabilidad institucional (Rawls 1971, § 35) y mapa de tres zonas
        (v0.42):
        - Zona objetiva: si `solidez ≤ amenaza`, se activa para todo margen;
          si `amenaza + margen < solidez`, no se activa.
        - Zona de solapamiento: en la franja gris (`amenaza + m1 < solidez` y
          `solidez ≤ amenaza + m2`), dos sociedades válidas (`sociedadBase` y
          `sociedadAlternativa`) discrepan con plena coherencia.
        - Zona subjetiva: en `sociedadBase`, ambas decisiones privadas de
          asociación o crítica no coactiva (`opcionPrivada true` y `false`)
          respetan la esfera privada sin daño a terceros. -/
theorem frontera_defensa_tolerancia :
    (∀ m : MedidaDefensa,
      esDefensaLegitima m = true ↔
        m.coaccionOInminencia = true ∧
        m.tienePruebaPublica = true ∧
        m.ambiguedad ≤ m.capacidadAuditoria ∧
        m.controlReciproco = true ∧
        m.revocable = true ∧
        m.costeMedida < m.danoEvitado) ∧
    (esDefensaLegitima defensaAbiertaValida = true) ∧
    ((esDefensaLegitima censuraDeIdeas = false ∧
        pasaReqClaridadYPrueba censuraDeIdeas = true ∧
        pasaReqControl censuraDeIdeas = true ∧
        pasaReqProporcionalidad censuraDeIdeas = true) ∧
      (esDefensaLegitima etiquetaVaga = false ∧
        pasaReqConducta etiquetaVaga = true ∧
        pasaReqControl etiquetaVaga = true ∧
        pasaReqProporcionalidad etiquetaVaga = true) ∧
      (esDefensaLegitima censorSinControl = false ∧
        pasaReqConducta censorSinControl = true ∧
        pasaReqClaridadYPrueba censorSinControl = true ∧
        pasaReqProporcionalidad censorSinControl = true) ∧
      (esDefensaLegitima represionDesproporcionada = false ∧
        pasaReqConducta represionDesproporcionada = true ∧
        pasaReqClaridadYPrueba represionDesproporcionada = true ∧
        pasaReqControl represionDesproporcionada = true)) ∧
    ((∀ solidez margen amenaza : Nat, solidez ≤ amenaza →
        activaDefensaPreventiva solidez margen amenaza = true) ∧
      (∀ solidez margen amenaza : Nat, amenaza + margen < solidez →
        activaDefensaPreventiva solidez margen amenaza = false) ∧
      (∀ solidez amenaza m1 m2 : Nat,
        amenaza + m1 < solidez → solidez ≤ amenaza + m2 →
        Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio42.CumpleMarco Estudio42.sociedadAlternativa ∧
        activaDefensaPreventiva solidez m1 amenaza = false ∧
        activaDefensaPreventiva solidez m2 amenaza = true) ∧
      (Estudio42.CumpleMarco Estudio42.sociedadBase ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada true) ∧
        Estudio41.RespetaEsfera (Estudio42.opcionPrivada false) ∧
        Estudio41.AdmisibleN3 ⟨2, 0⟩)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro m
    simp only [esDefensaLegitima, pasaReqConducta, pasaReqClaridadYPrueba,
      pasaReqControl, pasaReqProporcionalidad, Estudio46.transparenciaEfectiva,
      Bool.and_eq_true, decide_eq_true_eq, and_assoc]
  · decide
  · exact ⟨⟨by decide, by decide, by decide, by decide⟩,
           ⟨by decide, by decide, by decide, by decide⟩,
           ⟨by decide, by decide, by decide, by decide⟩,
           ⟨by decide, by decide, by decide, by decide⟩⟩
  · refine ⟨?_, ?_, ?_, ?_⟩
    · intro sol mar ame h
      simp [activaDefensaPreventiva]
      omega
    · intro sol mar ame h
      simp [activaDefensaPreventiva]
      omega
    · intro sol ame m1 m2 h1 h2
      refine ⟨Estudio42.pluralidad_y_fronteras.2.1.1,
              Estudio42.pluralidad_y_fronteras.2.1.2.1, ?_, ?_⟩
      · simp [activaDefensaPreventiva]; omega
      · simp [activaDefensaPreventiva, h2]
    · exact ⟨Estudio42.mapa_de_las_tres_zonas.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.2.1,
             Estudio42.mapa_de_las_tres_zonas.2.2.2.2.2.2.2⟩

end Estudio47
