import Estudio_v38.Cadena
import Estudio_v40.Contrapesos
import Estudio_v46.ComplejidadComoBarrera

/-!
# Estudio v0.52 · Separación entre creador y operador frente a tutela obligatoria del laboratorio

Analiza la segunda mitad de la propuesta: obligar al laboratorio creador de una
IA a tutelar y responder perpetuamente por todo sistema autónomo derivado de su
modelo, frente a separar la responsabilidad del creador (fallos o abusos
previsibles de diseño/servicio) de la del operador que despliega y dirige la IA
en un caso concreto (`Estudio38.Cadena`, `Estudio40.Contrapesos` y
`Estudio46.ComplejidadComoBarrera`):
1. **Fallo de la tutela perpetua ciega del creador (`Estudio38.soloCausa`):**
   hacer responsable al laboratorio prudente ante un abuso imprevisible cometido
   por un operador libre que adapta un modelo abierto (`prudente`) impone
   responsabilidad sin previsibilidad (`soloCausa` sin `responsabilidadPrevisible`).
2. **Responsabilidad compartida ante fallo o abuso previsible (`Estudio38`):**
   cuando el riesgo sí era previsible al entregar el sistema o servicio
   (`complice`), el corte total por tercero libre (`cortePorTercero`) eximiría
   indebidamente al laboratorio; la regla de previsibilidad responsabiliza al
   laboratorio **sin exonerar jamás al operador** (`respondeB`).
3. **Barrera oligopólica contra modelos abiertos y pequeños laboratorios
   (`Estudio46.viableBajoNorma`):** si la tutela continua impone un coste fijo
   `fTutela` que supera el margen de un laboratorio pequeño o académico
   (`fDiseno ≤ mPeq < fTutela ≤ mGra`), expulsa al pequeño (`false`) y blinda al
   grande (`true`), mientras la diligencia razonable de diseño (`fDiseno`) deja
   abierta la competencia a ambos (`true`, `true`).
4. **Riesgo de concentración de poder por tutela unilateral (`Estudio40`):**
   dar al laboratorio un poder de tutela o apagado unilateral sin contrapesos
   reproduce el incentivo estricto de abuso de un árbitro único
   (`Estudio40.pagoUnico .honesto < Estudio40.pagoUnico .corrupto`).
-/

namespace Estudio52

/-- Modelo abierto prudente entregado por un laboratorio (A) y usado de forma
    abusiva e imprevisible por un operador libre (B). -/
def despliegueAbiertoImprevisible : Estudio38.Transmision :=
  ⟨true, false, true, true⟩

/-- Sistema o servicio entregado por un laboratorio (A) con fallo o abuso
    previsible, explotado por un operador libre (B). -/
def despliegueConRiesgoPrevisible : Estudio38.Transmision :=
  ⟨true, true, true, true⟩

/-- (1) Tutela ciega del creador (`soloCausa`): responsabiliza al laboratorio
        prudente en `despliegueAbiertoImprevisible`, mientras la regla por
        previsibilidad lo absuelve (`¬ responsabilidadPrevisible`) manteniendo
        responsable al operador (`respondeB`).
    (2) Exoneración total del creador (`cortePorTercero`): absuelve al
        laboratorio imprudente en `despliegueConRiesgoPrevisible`, mientras la
        regla por previsibilidad responsabiliza a ambos (creador y operador,
        nunca sustituyendo al operador).
    (3) Barrera contra pequeños laboratorios y código abierto
        (`Estudio46.viableBajoNorma`): `fDiseno ≤ mPeq < fTutela ≤ mGra` expulsa
        al pequeño (`false`) y conserva al grande (`true`), mientras la
        diligencia de diseño permite competir a ambos.
    (4) Concentración de poder por tutela unilateral sin contrapesos:
        `Estudio40.pagoUnico .honesto < Estudio40.pagoUnico .corrupto`. -/
theorem creador_operador_y_tutela :
    (Estudio38.soloCausa despliegueAbiertoImprevisible ∧
      ¬ Estudio38.responsabilidadPrevisible despliegueAbiertoImprevisible ∧
      Estudio38.respondeB despliegueAbiertoImprevisible) ∧
    (¬ Estudio38.cortePorTercero despliegueConRiesgoPrevisible ∧
      Estudio38.responsabilidadPrevisible despliegueConRiesgoPrevisible ∧
      Estudio38.respondeB despliegueConRiesgoPrevisible) ∧
    (∀ t : Estudio38.Transmision,
      Estudio38.responsabilidadPrevisible t → t.libreB = true → Estudio38.respondeB t) ∧
    (∀ fDiseno fTutela mPeq mGra : Nat,
      fDiseno ≤ mPeq → mPeq < fTutela → fTutela ≤ mGra →
      Estudio46.viableBajoNorma mPeq fDiseno = true ∧
      Estudio46.viableBajoNorma mGra fDiseno = true ∧
      Estudio46.viableBajoNorma mPeq fTutela = false ∧
      Estudio46.viableBajoNorma mGra fTutela = true) ∧
    (Estudio40.pagoUnico .honesto < Estudio40.pagoUnico .corrupto) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨Estudio38.responsabilidad_en_cadena.1.1,
           Estudio38.responsabilidad_en_cadena.1.2,
           ⟨rfl, rfl⟩⟩
  · exact ⟨Estudio38.responsabilidad_en_cadena.2.1.1,
           Estudio38.responsabilidad_en_cadena.2.1.2,
           ⟨rfl, rfl⟩⟩
  · exact Estudio38.responsabilidad_en_cadena.2.2.1
  · intro fD fT mP mG hDmP hmPfT hfTmG
    exact Estudio46.complejidad_legal_opacidad_y_barrera.2.2.1 fD fT mP mG hDmP hmPfT hfTmG
  · exact Estudio40.contrapesos_y_colusion.1

end Estudio52
