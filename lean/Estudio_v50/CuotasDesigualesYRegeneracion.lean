import Estudio_v43.Interdependencia

/-!
# Estudio v0.50 · Cuotas sostenibles con necesidades desiguales y regeneración solidaria

Cierra la pregunta abierta en la v0.43 sobre cómo repartir cuotas sostenibles
cuando los participantes tienen necesidades vitales desiguales (Shue 2014 vía
Caney 2020, § 6.1; Meyer 2026 [2003], § 4.3) y formaliza el valor estructural
de la huella neta negativa (regeneración):
1. **Fallo del reparto igualitario ciego ante necesidades vitales desiguales:**
   si dos personas tienen necesidades mínimas `nA` y `nB` que juntas caben en
   el techo sostenible (`nA + nB ≤ u`), pero el reparto igualitario estricto
   `u / 2` queda por debajo de la necesidad vital de la persona más vulnerable
   (`u / 2 < nB`), la cuota igualitaria falla en cubrir el mínimo vital de B;
   en cambio, asignar por prioridad de subsistencia `(nA, nB)` cubre ambos
   mínimos vitales sin colapsar el entorno (`Estudio43.colapsa u (nA + nB) = false`).
2. **Prioridad de subsistencia sobre emisiones de lujo (Shue 2014):** cuando
   cubrir ambas necesidades vitales cabe en `u`, añadir un consumo de lujo
   `lujo` que rebasa el techo (`u < nA + lujo + nB`) colapsa el bien común;
   retirar el lujo devuelve la sostenibilidad sin recortar ninguna necesidad
   básica.
3. **Efecto solidario de la huella neta negativa (regeneración activa):** si
   la carga vital total supera el techo natural `u` (`u < cargaBasica`), pero
   una acción regeneradora aporta absorción neta `reg > 0` tal que
   `cargaBasica ≤ u + reg`, la regeneración pasa el sistema de colapso (`true`)
   a sostenibilidad (`false`), ampliando el margen vital disponible para todos.
-/

namespace Estudio50

/-- Un reparto `(cA, cB)` satisface ambos mínimos vitales `(nA, nB)` dentro del
    techo ecológico `u` si cubre a ambos sin provocar colapso. -/
def repartoVitalSostenible (u nA nB cA cB : Nat) : Bool :=
  decide (nA ≤ cA ∧ nB ≤ cB ∧ cA + cB ≤ u)

/-- (1) Reparto igualitario ciego frente a prioridad de subsistencia (cierra
        la pregunta abierta de v0.43): siempre que `nA + nB ≤ u` y `u / 2 < nB`,
        la cuota igualitaria `(u / 2, u / 2)` deja descubierta la necesidad
        vital de B (`repartoVitalSostenible = false`), mientras asignar según
        prioridad vital `(nA, nB)` cubre a ambos y evita el colapso
        (`repartoVitalSostenible = true` y `Estudio43.colapsa u (nA + nB) = false`).
    (2) Prioridad de subsistencia frente a lujo (Shue 2014): con `nA + nB ≤ u`
        y `u < nA + lujo + nB`, el lujo provoca colapso (`true`), mientras
        mantener sólo la subsistencia evita el colapso (`false`).
    (3) Regeneración solidaria (huella neta negativa): si `u < cargaBasica`
        pero `cargaBasica ≤ u + reg`, sin regeneración el entorno colapsa
        (`true`), mientras la absorción neta `reg` amplía la capacidad efectiva
        a `u + reg` y suprime el colapso (`false`). -/
theorem cuotas_desiguales_y_regeneracion :
    (∀ u nA nB : Nat, nA + nB ≤ u → u / 2 < nB →
      repartoVitalSostenible u nA nB (u / 2) (u / 2) = false ∧
      repartoVitalSostenible u nA nB nA nB = true ∧
      Estudio43.colapsa u (nA + nB) = false) ∧
    (∀ u nA nB lujo : Nat, nA + nB ≤ u → u < nA + lujo + nB →
      Estudio43.colapsa u (nA + lujo + nB) = true ∧
      Estudio43.colapsa u (nA + nB) = false) ∧
    (∀ u cargaBasica reg : Nat, u < cargaBasica → cargaBasica ≤ u + reg →
      Estudio43.colapsa u cargaBasica = true ∧
      Estudio43.colapsa (u + reg) cargaBasica = false) := by
  refine ⟨?_, ?_, ?_⟩
  · intro u nA nB hsum hlt
    refine ⟨?_, ?_, ?_⟩
    · simp [repartoVitalSostenible]
      omega
    · simp [repartoVitalSostenible, hsum]
    · simp [Estudio43.colapsa]
      omega
  · intro u nA nB lujo hsum hcol
    refine ⟨?_, ?_⟩
    · simp [Estudio43.colapsa, hcol]
    · simp [Estudio43.colapsa]
      omega
  · intro u carga reg hcol hreg
    refine ⟨?_, ?_⟩
    · simp [Estudio43.colapsa, hcol]
    · simp [Estudio43.colapsa]
      omega

end Estudio50
