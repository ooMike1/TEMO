/-!
# Estudio v0.44 · Ventaja del cálculo económico con precios frente a la asignación ciega

Formaliza el núcleo técnico del argumento del cálculo económico (Mises 1949;
Hayek 1945; Herzog 2025) sobre bienes sustituibles con escasez cambiante:
1. Cuando dos recursos sustituibles intercambian cuál es escaso (`cAlto`) y cuál
   es abundante (`cBajo < cAlto`) según el lugar o el momento, una asignación
   guiada por señales de precio que reflejan esa escasez nunca desperdicia más
   que ninguna alternativa en ningún estado.
2. Ningún plan fijo ciego (sin señal de precio) iguala esa eficiencia: para todo
   plan fijo existe al menos un estado de escasez en el que desperdicia
   estrictamente más, y su coste acumulado total es estrictamente mayor.
3. Límite exacto del argumento: cuando la escasez no cambia (`cBajo = cAlto`),
   las señales de precio no aportan ninguna ventaja sobre un plan fijo.
-/

namespace Estudio44

/-- Dos recursos sustituibles capaces de cubrir la misma necesidad material. -/
inductive Recurso where
  | recursoA
  | recursoB
  deriving DecidableEq, Repr

/-- Coste real (escasez efectiva) de usar el recurso `r` en un estado de escasez
    `estado : Bool`: en `false` es escaso `recursoA` y abundante `recursoB`; en
    `true` la escasez se invierte. -/
def costeReal (cBajo cAlto : Nat) : Bool → Recurso → Nat
  | false, .recursoA => cAlto
  | false, .recursoB => cBajo
  | true,  .recursoA => cBajo
  | true,  .recursoB => cAlto

/-- Asignación guiada por precios locales que reflejan la escasez real: elige el
    recurso sustituible más abundante (menor coste de oportunidad). -/
def eligeConPrecio : Bool → Recurso
  | false => .recursoB
  | true  => .recursoA

/-- Plan central fijo sin señales de precio: aplica siempre el mismo recurso `r`. -/
def planCiego (r : Recurso) : Bool → Recurso :=
  fun _ => r

/-- Desperdicio o coste acumulado al atravesar ambos estados de escasez. -/
def costeTotalDosEstados (cBajo cAlto : Nat) (regla : Bool → Recurso) : Nat :=
  costeReal cBajo cAlto false (regla false) +
  costeReal cBajo cAlto true (regla true)

/-- (1) En todo estado de escasez con `cBajo < cAlto`, guiarse por el precio nunca
        cuesta más que ninguna otra elección de recurso.
    (2) Para todo plan ciego fijo `r`, existe un estado de escasez en el que el
        cálculo con precios ahorra estrictamente recursos frente a `r`.
    (3) En el balance conjunto de ambos estados, el cálculo con precios produce un
        coste estrictamente menor que cualquier plan ciego fijo.
    (4) Límite honesto: si no existe diferencia de escasez (`cBajo = cAlto`), las
        señales de precio no aportan ninguna ventaja frente al plan ciego. -/
theorem ventaja_del_calculo_con_precios :
    (∀ cBajo cAlto : Nat, cBajo < cAlto →
      ∀ (e : Bool) (r : Recurso),
        costeReal cBajo cAlto e (eligeConPrecio e) ≤ costeReal cBajo cAlto e r) ∧
    (∀ cBajo cAlto : Nat, cBajo < cAlto →
      ∀ r : Recurso, ∃ e : Bool,
        costeReal cBajo cAlto e (eligeConPrecio e) < costeReal cBajo cAlto e r) ∧
    (∀ cBajo cAlto : Nat, cBajo < cAlto →
      ∀ r : Recurso,
        costeTotalDosEstados cBajo cAlto eligeConPrecio <
        costeTotalDosEstados cBajo cAlto (planCiego r)) ∧
    (∀ (c : Nat) (r : Recurso),
      costeTotalDosEstados c c eligeConPrecio =
      costeTotalDosEstados c c (planCiego r)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro cBajo cAlto hlt e r
    cases e <;> cases r
    · exact Nat.le_of_lt hlt
    · exact Nat.le_refl cBajo
    · exact Nat.le_refl cBajo
    · exact Nat.le_of_lt hlt
  · intro cBajo cAlto hlt r
    cases r
    · exact ⟨false, hlt⟩
    · exact ⟨true, hlt⟩
  · intro cBajo cAlto hlt r
    cases r
    · exact Nat.add_lt_add_right hlt cBajo
    · exact Nat.add_lt_add_left hlt cBajo
  · intro c r
    cases r <;> rfl

end Estudio44
