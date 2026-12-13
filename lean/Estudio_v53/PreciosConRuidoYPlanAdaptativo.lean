import Estudio_v44.Calculo

/-!
# Estudio v0.53 · Precios con ruido frente a planificación adaptativa

Endurece `Estudio_v44.Calculo` retirando la comparación extrema entre precios
infalibles (`eligeConPrecio`) y un plan completamente inmóvil (`planCiego`):
1. **Modelo paramétrico con errores y gestión:** en `T` episodios de escasez
   cambiante (`cBajo < cAlto`), todo mecanismo de asignación (precios o plan
   adaptativo) comete `errores ≤ T` fallos de señal o retraso informativo y
   asume un coste de gestión `gestion`.
2. **Equivalencia exacta bajo igual gestión:** con igual coste de gestión, el
   sistema de precios desperdicia menos que un plan adaptativo si y sólo si
   comete estrictamente menos errores de escasez (`ePrecio < ePlan`).
3. **Contramodelo con precios distorsionados:** si burbujas, monopolios o
   externalidades hacen que el precio yerre más veces que un plan adaptativo
   (`ePlan < ePrecio`) por encima de la diferencia de gestión, el plan
   adaptativo desperdicia estrictamente menos que los precios distorsionados.
4. **Premisa real de Hayek y empate informativo:** la ventaja de `v0.44`
   descansa en la premisa epistémica de conocimiento disperso (`ePrecio < ePlan`)
   y menor fricción administrativa; a igual tasa de acierto gana quien tenga
   menor coste de gestión, y sin variación de escasez (`cBajo = cAlto`) el
   acierto no ahorra nada.
-/

namespace Estudio53

/-- Coste total de un mecanismo de asignación en `T` episodios con `errores`
    desaciertos de escasez (`cAlto` en error, `cBajo` en acierto) más coste de
    gestión `gestion`. -/
def costeAsignacion (T errores cBajo cAlto gestion : Nat) : Nat :=
  (T - errores) * cBajo + errores * cAlto + gestion

private theorem coste_identidad (T errores cBajo cAlto gestion : Nat)
    (he : errores ≤ T) (hc : cBajo ≤ cAlto) :
    costeAsignacion T errores cBajo cAlto gestion =
      T * cBajo + errores * (cAlto - cBajo) + gestion := by
  unfold costeAsignacion
  have h1 : (T - errores) * cBajo + errores * cBajo = T * cBajo := by
    rw [← Nat.add_mul, Nat.sub_add_cancel he]
  have h2 : errores * cBajo + errores * (cAlto - cBajo) = errores * cAlto := by
    rw [← Nat.mul_add, Nat.add_sub_cancel' hc]
  rw [← h2, ← Nat.add_assoc ((T - errores) * cBajo), h1]

/-- (1) Caracterización exacta bajo igual coste de gestión (`cBajo < cAlto`):
        los precios desperdician menos que un plan adaptativo si y sólo si
        cometen estrictamente menos errores de escasez (`ePrecio < ePlan`).
    (2) Contramodelo con precios distorsionados (`ePlan < ePrecio`): cuando la
        diferencia de acierto supera el sobrecoste de gestión del plan
        (`gPlan < gPrecio + (ePrecio - ePlan) * (cAlto - cBajo)`), el plan
        adaptativo desperdicia estrictamente menos que los precios.
    (3) Condición exacta de Hayek (conocimiento disperso), desempate por coste
        de gestión cuando ambos mecanismos empatan en acierto (`g1 < g2`) y
        vínculo exacto con `Estudio44.Calculo` (caso `T = 2, g = 0, ePrecio = 0,
        ePlan = 1`).
    (4) Límite sin variación de escasez (`cBajo = cAlto`): el número de errores
        desaparece por completo del coste (`T * c + g`). -/
theorem precios_con_ruido_y_plan_adaptativo :
    (∀ T cBajo cAlto g ePrecio ePlan : Nat,
      cBajo < cAlto → ePrecio ≤ T → ePlan ≤ T →
      (costeAsignacion T ePrecio cBajo cAlto g <
        costeAsignacion T ePlan cBajo cAlto g ↔ ePrecio < ePlan)) ∧
    (∀ T cBajo cAlto gPrecio gPlan ePrecio ePlan : Nat,
      cBajo < cAlto → ePlan < ePrecio → ePrecio ≤ T →
      gPlan < gPrecio + (ePrecio - ePlan) * (cAlto - cBajo) →
      costeAsignacion T ePlan cBajo cAlto gPlan <
        costeAsignacion T ePrecio cBajo cAlto gPrecio) ∧
    ((∀ T cBajo cAlto gPrecio gPlan ePrecio ePlan : Nat,
        cBajo < cAlto → ePrecio ≤ ePlan → ePlan ≤ T →
        gPrecio < gPlan + (ePlan - ePrecio) * (cAlto - cBajo) →
        costeAsignacion T ePrecio cBajo cAlto gPrecio <
          costeAsignacion T ePlan cBajo cAlto gPlan) ∧
      (∀ T cBajo cAlto e g1 g2 : Nat,
        cBajo ≤ cAlto → e ≤ T →
        (costeAsignacion T e cBajo cAlto g1 <
          costeAsignacion T e cBajo cAlto g2 ↔ g1 < g2)) ∧
      (∀ cBajo cAlto : Nat, ∀ r : Estudio44.Recurso,
        costeAsignacion 2 0 cBajo cAlto 0 =
          Estudio44.costeTotalDosEstados cBajo cAlto Estudio44.eligeConPrecio ∧
        costeAsignacion 2 1 cBajo cAlto 0 =
          Estudio44.costeTotalDosEstados cBajo cAlto (Estudio44.planCiego r))) ∧
    (∀ T e1 e2 c g : Nat, e1 ≤ T → e2 ≤ T →
      costeAsignacion T e1 c c g = T * c + g ∧
      costeAsignacion T e1 c c g = costeAsignacion T e2 c c g) := by
  refine ⟨?_, ?_, ⟨?_, ?_, ?_⟩, ?_⟩
  · intro T cBajo cAlto g eP ePl hlt heP hePl
    rw [coste_identidad T eP cBajo cAlto g heP (Nat.le_of_lt hlt),
        coste_identidad T ePl cBajo cAlto g hePl (Nat.le_of_lt hlt)]
    have hdiff : 0 < cAlto - cBajo := by omega
    constructor
    · intro hcost
      have hmul : eP * (cAlto - cBajo) < ePl * (cAlto - cBajo) := by omega
      exact Nat.lt_of_mul_lt_mul_right hmul
    · intro he
      have hmul : eP * (cAlto - cBajo) < ePl * (cAlto - cBajo) :=
        Nat.mul_lt_mul_of_pos_right he hdiff
      omega
  · intro T cBajo cAlto gP gPl eP ePl hlt he heP hg
    have hePl : ePl ≤ T := Nat.le_trans (Nat.le_of_lt he) heP
    rw [coste_identidad T ePl cBajo cAlto gPl hePl (Nat.le_of_lt hlt),
        coste_identidad T eP cBajo cAlto gP heP (Nat.le_of_lt hlt)]
    have hsub : ePl * (cAlto - cBajo) + (eP - ePl) * (cAlto - cBajo) = eP * (cAlto - cBajo) := by
      rw [← Nat.add_mul, Nat.add_sub_cancel' (Nat.le_of_lt he)]
    omega
  · intro T cBajo cAlto gP gPl eP ePl hlt he hePl hg
    have heP : eP ≤ T := Nat.le_trans he hePl
    rw [coste_identidad T eP cBajo cAlto gP heP (Nat.le_of_lt hlt),
        coste_identidad T ePl cBajo cAlto gPl hePl (Nat.le_of_lt hlt)]
    have hsub : eP * (cAlto - cBajo) + (ePl - eP) * (cAlto - cBajo) = ePl * (cAlto - cBajo) := by
      rw [← Nat.add_mul, Nat.add_sub_cancel' he]
    omega
  · intro T cBajo cAlto e g1 g2 hle he
    rw [coste_identidad T e cBajo cAlto g1 he hle,
        coste_identidad T e cBajo cAlto g2 he hle]
    omega
  · intro cBajo cAlto r
    constructor
    · simp [costeAsignacion, Estudio44.costeTotalDosEstados, Estudio44.costeReal,
        Estudio44.eligeConPrecio]
      omega
    · cases r <;>
        simp [costeAsignacion, Estudio44.costeTotalDosEstados, Estudio44.costeReal,
          Estudio44.planCiego] <;> omega
  · intro T e1 e2 c g he1 he2
    have h1 := coste_identidad T e1 c c g he1 (Nat.le_refl c)
    have h2 := coste_identidad T e2 c c g he2 (Nat.le_refl c)
    simp only [Nat.sub_self, Nat.mul_zero, Nat.add_zero] at h1 h2
    exact ⟨h1, h1.trans h2.symm⟩

end Estudio53
