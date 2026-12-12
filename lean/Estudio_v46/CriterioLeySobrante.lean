import Estudio_v46.PresionSocialYLimites
import Estudio_v46.DesplazamientoMoral
import Estudio_v46.ComplejidadComoBarrera
import Estudio_v42.MapaFrontera

/-!
# Estudio v0.46 · Criterio de cuatro filtros para ley sobrante y frontera subjetiva

Reúne los resultados anteriores en un criterio operativo de cuatro filtros para
evaluar cuándo una norma coercitiva está justificada o sobra (Mill 1859;
Stanton-Ife 2022; Fuller 1969 vía Rundle 2026) y traza su frontera exacta entre
zona objetiva y zona subjetiva (v0.42):
1. **Filtro 1 (tercero o bien común):** protege a terceros ajenos al pacto,
   seres vulnerables o un bien compartido (`protegeTerceroOComun = true`).
2. **Filtro 2 (insuficiencia moral):** la presión social o el acuerdo libre no
   bastan por sí solos (`moralSuficiente = false`).
3. **Filtro 3 (balance de coste neto):** el coste total de cumplir y vigilar es
   estrictamente menor que el daño extra evitado (`costeTotal < danoEvitadoExtra`).
4. **Filtro 4 (claridad y acceso igualitario):** mantiene la complejidad dentro
   de la capacidad ciudadana de auditoría (`complejidad ≤ capacidadAuditoria`) y
   el coste fijo de cumplimiento dentro de lo asumible por actores pequeños
   (`costeFijoCumplir ≤ margenPequeno`).

Prueba además:
- **Independencia de los cuatro filtros:** fallar uno solo, cumpliendo los otros
  tres, basta para que la ley sea sobrante (`esLeySobrante = true`).
- **Refutación de «cero leyes»:** existe un suelo legal mínimo que supera los
  cuatro filtros (`esLeyJustificada = true`) y evita un daño neto estricto.
- **Frontera subjetiva en casos grises (v0.42):** cuando los filtros objetivos
  pasan pero el riesgo es intermedio, dos sociedades válidas con distinto umbral
  de precaución discrepan legítimamente sobre conservar o simplificar la norma.
-/

namespace Estudio46

/-- Perfil evaluable de una ley coercitiva candidata. -/
structure LeyEvaluada where
  protegeTerceroOComun : Bool
  moralSuficiente      : Bool
  danoEvitadoExtra     : Nat
  costeTotal           : Nat
  complejidad          : Nat
  capacidadAuditoria   : Nat
  costeFijoCumplir     : Nat
  margenPequeno        : Nat
  deriving DecidableEq, Repr

/-- Filtro 1: protege a terceros, vulnerables o bienes comunes. -/
def pasaFiltroTercero (l : LeyEvaluada) : Bool :=
  l.protegeTerceroOComun

/-- Filtro 2: la moral compartida y el acuerdo libre no bastan por sí solos. -/
def pasaFiltroAlternativa (l : LeyEvaluada) : Bool :=
  !l.moralSuficiente

/-- Filtro 3: el coste total es estrictamente menor que el daño extra evitado. -/
def pasaFiltroCoste (l : LeyEvaluada) : Bool :=
  decide (l.costeTotal < l.danoEvitadoExtra)

/-- Filtro 4: conserva transparencia efectiva y no expulsa a pequeños actores. -/
def pasaFiltroClaridadYAcceso (l : LeyEvaluada) : Bool :=
  transparenciaEfectiva l.complejidad l.capacidadAuditoria &&
  viableBajoNorma l.margenPequeno l.costeFijoCumplir

/-- Una ley coercitiva pasa el criterio si supera los cuatro filtros a la vez. -/
def esLeyJustificada (l : LeyEvaluada) : Bool :=
  pasaFiltroTercero l &&
  pasaFiltroAlternativa l &&
  pasaFiltroCoste l &&
  pasaFiltroClaridadYAcceso l

/-- Una ley es sobrante si suspende al menos uno de los cuatro filtros. -/
def esLeySobrante (l : LeyEvaluada) : Bool :=
  !esLeyJustificada l

/-- Ejemplo de suelo legal mínimo necesario (supera los cuatro filtros). -/
def leySueloMinimo : LeyEvaluada :=
  { protegeTerceroOComun := true
  , moralSuficiente      := false
  , danoEvitadoExtra     := 10
  , costeTotal           := 2
  , complejidad          := 3
  , capacidadAuditoria   := 5
  , costeFijoCumplir     := 1
  , margenPequeno        := 4 }

/-- Cuatro leyes sobrantes que fallan exactamente un filtro cada una:
    intrusiva (filtro 1), redundante ante moral suficiente (filtro 2),
    desproporcionada en coste (filtro 3) y opaca/excluyente (filtro 4). -/
def leyIntrusiva : LeyEvaluada := { leySueloMinimo with protegeTerceroOComun := false }
def leyRedundanteMoral : LeyEvaluada := { leySueloMinimo with moralSuficiente := true }
def leyCostosa : LeyEvaluada := { leySueloMinimo with costeTotal := 10 }
def leyHipercompleja : LeyEvaluada := { leySueloMinimo with complejidad := 8, costeFijoCumplir := 6 }

/-- Regla de precaución para casos grises: se mantiene una norma preventiva si
    el riesgo estimado alcanza el umbral de precaución elegido por la sociedad. -/
def apruebaPrecaucion (umbral riesgo : Nat) : Bool :=
  decide (umbral ≤ riesgo)

/-- (1) Caracterización exacta del criterio de cuatro filtros: una ley está
        justificada si y sólo si supera simultáneamente los cuatro requisitos.
    (2) Existencia de núcleo necesario: `leySueloMinimo` supera los cuatro
        filtros (refutando que «toda ley sobra»).
    (3) Independencia de los cuatro filtros: cada una de las cuatro patologías
        (`leyIntrusiva`, `leyRedundanteMoral`, `leyCostosa`, `leyHipercompleja`)
        cumple los otros tres filtros y sin embargo queda marcada como sobrante.
    (4) Frontera objetiva/subjetiva (v0.42): para todo par de umbrales de
        precaución `u1 < u2` y riesgo intermedio `u1 ≤ r < u2`, dos sociedades
        igualmente válidas bajo `Estudio42.CumpleMarco` pueden discrepar
        legítimamente sobre conservar o simplificar la regla preventiva. -/
theorem criterio_ley_sobrante_y_frontera :
    (∀ l : LeyEvaluada,
      esLeyJustificada l = true ↔
        l.protegeTerceroOComun = true ∧
        l.moralSuficiente = false ∧
        l.costeTotal < l.danoEvitadoExtra ∧
        l.complejidad ≤ l.capacidadAuditoria ∧
        l.costeFijoCumplir ≤ l.margenPequeno) ∧
    (esLeyJustificada leySueloMinimo = true ∧
      esLeySobrante leySueloMinimo = false) ∧
    (esLeySobrante leyIntrusiva = true ∧
      pasaFiltroAlternativa leyIntrusiva = true ∧
      pasaFiltroCoste leyIntrusiva = true ∧
      pasaFiltroClaridadYAcceso leyIntrusiva = true) ∧
    (esLeySobrante leyRedundanteMoral = true ∧
      pasaFiltroTercero leyRedundanteMoral = true ∧
      pasaFiltroCoste leyRedundanteMoral = true ∧
      pasaFiltroClaridadYAcceso leyRedundanteMoral = true) ∧
    (esLeySobrante leyCostosa = true ∧
      pasaFiltroTercero leyCostosa = true ∧
      pasaFiltroAlternativa leyCostosa = true ∧
      pasaFiltroClaridadYAcceso leyCostosa = true) ∧
    (esLeySobrante leyHipercompleja = true ∧
      pasaFiltroTercero leyHipercompleja = true ∧
      pasaFiltroAlternativa leyHipercompleja = true ∧
      pasaFiltroCoste leyHipercompleja = true) ∧
    (∀ u1 u2 r : Nat, u1 ≤ r → r < u2 →
      Estudio42.CumpleMarco Estudio42.sociedadBase ∧
      Estudio42.CumpleMarco Estudio42.sociedadAlternativa ∧
      apruebaPrecaucion u1 r = true ∧
      apruebaPrecaucion u2 r = false) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro l
    simp only [esLeyJustificada, pasaFiltroTercero, pasaFiltroAlternativa,
      pasaFiltroCoste, pasaFiltroClaridadYAcceso, transparenciaEfectiva,
      viableBajoNorma, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq,
      and_assoc]
  · exact ⟨by decide, by decide⟩
  · exact ⟨by decide, by decide, by decide, by decide⟩
  · exact ⟨by decide, by decide, by decide, by decide⟩
  · exact ⟨by decide, by decide, by decide, by decide⟩
  · exact ⟨by decide, by decide, by decide, by decide⟩
  · intro u1 u2 r hu1 hr2
    refine ⟨Estudio42.pluralidad_y_fronteras.2.1.1,
            Estudio42.pluralidad_y_fronteras.2.1.2.1, ?_, ?_⟩
    · simp [apruebaPrecaucion, hu1]
    · simp [apruebaPrecaucion]
      omega

end Estudio46
