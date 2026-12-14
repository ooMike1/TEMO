import Estudio_v43.Interdependencia
import Estudio_v50.CuotasDesigualesYRegeneracion

/-!
# Estudio v0.56 · Cláusula lockeana, línea de referencia y escasez finita

Examina las condiciones clásicas que intentan justificar la apropiación privada
originaria sobre recursos naturales finitos:

1. **Cláusula de Locke bajo abundancia frente a saturación finita:** mientras el
   recurso abundante deja suficiente e igual de bueno para quien viene después
   (`tomado + necesario ≤ stock`), la apropiación supera la prueba; pero en todo
   stock finito `S` con necesidad `q ≥ 1`, tras `S / q` extracciones la siguiente
   necesidad viola la cláusula (`cumpleLocke = false`) y provoca colapso.
2. **Sensibilidad a la línea de base (Nozick / Cohen):** comparar el resultado
   bajo propiedad privada plena frente a un estado sin reglas (`bSin ≤ bPlena`)
   aprueba la apropiación aunque quede por debajo de otra institución cooperativa
   o compensada (`bPlena < bComp`).
3. **Límite del manantial vital (`Estudio_v50`):** cuando la suma de necesidades
   vitales cabe en el recurso (`nA + nB ≤ S`) pero un uso suntuario o acaparamiento
   `lujo` rebasa el techo (`S < nA + lujo + nB`), la apropiación excluyente viola
   la cobertura vital mientras priorizar la subsistencia evita el colapso.
4. **Colapso acumulativo sin coordinación (`Estudio_v43`):** para todo umbral
   `u ≥ 1`, ninguna extracción aislada de tamaño `1` colapsa el recurso, pero
   `u + 1` actos privados aislados lo destruyen; sólo cuotas sostenibles
   (`n * q ≤ u`) preservan el bien común.
-/

namespace Estudio56

/-- Cláusula de Locke («suficiente e igual de bueno»): tras apropiarse de
    `tomado`, queda margen en el stock `stock` para cubrir `necesario`. -/
def cumpleLocke (stock tomado necesario : Nat) : Bool :=
  decide (tomado + necesario ≤ stock)

/-- Comparación respecto a una línea de referencia institucional `lineaBase`:
    un régimen pasa el listón si produce al menos `lineaBase`. -/
def pasaReferencia (lineaBase resultado : Nat) : Bool :=
  decide (lineaBase ≤ resultado)

/-- (1) Bajo abundancia (`n * q + q ≤ S`), la cláusula de Locke se cumple y no hay
        colapso; bajo cualquier stock finito `S` con `q ≥ 1`, a lo sumo en `S / q`
        unidades apropiadas la siguiente necesidad `q` queda sin cobertura y el
        agregado rebasa `S`.
    (2) Sensibilidad a la línea de base: cuando `bSin ≤ bPlena < bComp`, el
        listón sin reglas aprueba la apropiación plena (`true`), el listón de
        alternativas cooperativas justas la rechaza (`false`), y `bComp` supera
        tanto a `bSin` como a `bPlena`.
    (3) En un recurso vital finito con `nA + nB ≤ S < nA + lujo + nB`, el exceso
        acaparador `lujo` expulsa al segundo sujeto de su subsistencia y colapsa
        el stock, mientras cubrir `(nA, nB)` sostiene a ambos (`Estudio_v50`).
    (4) Enlazado con `Estudio_v43`, ninguna acción aislada de tamaño `1` colapsa
        `u ≥ 1`, `u + 1` acciones individuales colapsan el recurso, y toda cuota
        sostenible (`n * q ≤ u`) lo mantiene intacto. -/
theorem provisos_escasez_y_subsistencia :
    ((∀ S n q : Nat, n * q + q ≤ S →
        cumpleLocke S (n * q) q = true ∧ Estudio43.colapsa S (n * q + q) = false) ∧
      (∀ S q : Nat, 1 ≤ q →
        (S / q) * q ≤ S ∧
        cumpleLocke S ((S / q) * q) q = false ∧
        Estudio43.colapsa S ((S / q) * q + q) = true)) ∧
    (∀ bSin bPlena bComp : Nat, bSin ≤ bPlena → bPlena < bComp →
      pasaReferencia bSin bPlena = true ∧
      pasaReferencia bComp bPlena = false ∧
      pasaReferencia bSin bComp = true ∧
      bPlena < bComp) ∧
    (∀ S nA nB lujo : Nat, nA + nB ≤ S → S < nA + lujo + nB →
      cumpleLocke S (nA + lujo) nB = false ∧
      Estudio43.colapsa S (nA + lujo + nB) = true ∧
      Estudio50.repartoVitalSostenible S nA nB nA nB = true ∧
      Estudio43.colapsa S (nA + nB) = false) ∧
    (∀ u : Nat, 1 ≤ u →
      Estudio43.colapsa u 1 = false ∧
      Estudio43.colapsa u (u + 1) = true ∧
      ∀ n q : Nat, Estudio43.EsCuotaSostenible u n q →
        Estudio43.colapsa u (n * q) = false) := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · intro S n q hle
    exact ⟨decide_eq_true hle, decide_eq_false (Nat.not_lt_of_ge hle)⟩
  · intro S q hq
    have hdiv := Nat.div_add_mod S q
    have hmod := Nat.mod_lt S (by omega : 0 < q)
    have hmul := Nat.mul_comm (S / q) q
    refine ⟨by omega, decide_eq_false (by omega), decide_eq_true (by omega)⟩
  · intro bSin bPlena bComp h1 h2
    exact ⟨decide_eq_true h1,
      decide_eq_false (Nat.not_le_of_gt h2),
      decide_eq_true (Nat.le_trans h1 (Nat.le_of_lt h2)),
      h2⟩
  · intro S nA nB lujo hsum hcol
    have h50 := Estudio50.cuotas_desiguales_y_regeneracion.2.1 S nA nB lujo hsum hcol
    refine ⟨decide_eq_false (by omega), h50.1, ?_, h50.2⟩
    simp [Estudio50.repartoVitalSostenible, hsum]
  · intro u hu
    exact ⟨(Estudio43.danos_por_interdependencia.1 u hu).1,
      Estudio43.danos_por_interdependencia.2.1 u hu,
      fun n q hsost => Estudio43.danos_por_interdependencia.2.2.1 u n q hsost⟩

end Estudio56
