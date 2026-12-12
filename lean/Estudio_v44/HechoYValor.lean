import Estudio_v44.Calculo
import Estudio_v28.Moral

/-!
# Estudio v0.44 · Del hecho económico al juicio de valor: la premisa que hace falta

Conecta el resultado técnico de `Calculo.lean` con la frontera entre hechos y
valores (v0.4, v0.28; Mongin 2006):
1. Que el cálculo con precios reduzca el desperdicio es un hecho descriptivo.
2. Ese hecho por sí solo es compatible con un criterio neutral (que constata
   menos desperdicio sin declarar mejor ningún mundo) e incluso con un criterio
   valorativo opuesto (que antepone otro fin a la eficiencia).
3. En cuanto se añade de forma explícita la premisa de valor N1 («menos
   desperdicio de recursos útiles es mejor»), la conclusión de que el mundo con
   cálculo económico es mejor que el mundo ciego pasa a ser una deducción lógica
   obligada y objetiva para todos los observadores que comparten esa premisa
   (`Estudio28.Objetivo`).
-/

namespace Estudio44

/-- Criterio de valoración sobre niveles de desperdicio: `mejor d1 d2` expresa
    que un resultado con desperdicio `d1` es preferible a uno con `d2`. -/
abbrev CriterioValor := Nat → Nat → Prop

/-- Premisa valorativa explícita (versión económica de N1 / «no desperdiciar»):
    menos desperdicio es estrictamente mejor que más desperdicio. -/
def PremisaNoDesperdiciar (mejor : CriterioValor) : Prop :=
  ∀ d1 d2 : Nat, d1 < d2 → mejor d1 d2

/-- 1. Criterio estrictamente descriptivo o neutral: registra hechos sin emitir
    juicio de valor sobre qué mundo es mejor. -/
def criterioNeutral : CriterioValor :=
  fun _ _ => False

/-- 2. Criterio contrario a la eficiencia (prefiere mayor gasto o sacrificio
    material frente al ahorro). -/
def criterioAntieficiencia : CriterioValor :=
  fun d1 d2 => d2 < d1

/-- 3. Criterio que adopta explícitamente N1 («no desperdiciar»). -/
def criterioNoDesperdiciar : CriterioValor :=
  fun d1 d2 => d1 < d2

/-- (1) Hecho descriptivo compatible con neutralidad valorativa: aun cuando el
        cálculo con precios produce estrictamente menos desperdicio (`dCon < dSin`),
        el criterio neutral no declara mejor ninguno de los dos mundos.
    (2) El mismo hecho descriptivo es compatible con un criterio valorativo opuesto
        (`criterioAntieficiencia`) que prefiere el mundo con mayor desperdicio.
    (3) Con la premisa valorativa explícita `PremisaNoDesperdiciar`, para todo
        `cBajo < cAlto` y todo plan ciego `r`, el mundo con precios es
        estrictamente mejor; además, `criterioNoDesperdiciar` satisface esa premisa.
    (4) Objetividad condicional (`Estudio28.Objetivo`): si todas las perspectivas de
        un grupo comparten criterios que satisfacen `PremisaNoDesperdiciar`, su
        juicio sobre la ventaja del cálculo con precios es objetivo (no varía de
        una persona a otra). -/
theorem hecho_no_basta_sin_premisa :
    (∀ cBajo cAlto : Nat, cBajo < cAlto → ∀ r : Recurso,
      let dCon := costeTotalDosEstados cBajo cAlto eligeConPrecio
      let dSin := costeTotalDosEstados cBajo cAlto (planCiego r)
      dCon < dSin ∧ ¬ criterioNeutral dCon dSin ∧ ¬ criterioNeutral dSin dCon) ∧
    (∀ cBajo cAlto : Nat, cBajo < cAlto → ∀ r : Recurso,
      let dCon := costeTotalDosEstados cBajo cAlto eligeConPrecio
      let dSin := costeTotalDosEstados cBajo cAlto (planCiego r)
      dCon < dSin ∧ criterioAntieficiencia dSin dCon) ∧
    (PremisaNoDesperdiciar criterioNoDesperdiciar ∧
      ∀ (mejor : CriterioValor), PremisaNoDesperdiciar mejor →
        ∀ cBajo cAlto : Nat, cBajo < cAlto → ∀ r : Recurso,
          mejor (costeTotalDosEstados cBajo cAlto eligeConPrecio)
                (costeTotalDosEstados cBajo cAlto (planCiego r))) ∧
    (∀ {P : Type} (criterioDe : P → CriterioValor),
      (∀ p : P, PremisaNoDesperdiciar (criterioDe p)) →
      ∀ cBajo cAlto : Nat, cBajo < cAlto →
        Estudio28.Objetivo (fun (p : P) (r : Recurso) =>
          criterioDe p
            (costeTotalDosEstados cBajo cAlto eligeConPrecio)
            (costeTotalDosEstados cBajo cAlto (planCiego r)))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro cBajo cAlto hlt r
    exact ⟨ventaja_del_calculo_con_precios.2.2.1 cBajo cAlto hlt r,
      fun h => h, fun h => h⟩
  · intro cBajo cAlto hlt r
    have h := ventaja_del_calculo_con_precios.2.2.1 cBajo cAlto hlt r
    exact ⟨h, h⟩
  · refine ⟨fun _ _ h => h, ?_⟩
    intro mejor hprem cBajo cAlto hlt r
    exact hprem _ _ (ventaja_del_calculo_con_precios.2.2.1 cBajo cAlto hlt r)
  · intro P criterioDe hprem cBajo cAlto hlt p q r
    have hd := ventaja_del_calculo_con_precios.2.2.1 cBajo cAlto hlt r
    exact ⟨fun _ => hprem q _ _ hd, fun _ => hprem p _ _ hd⟩

end Estudio44
