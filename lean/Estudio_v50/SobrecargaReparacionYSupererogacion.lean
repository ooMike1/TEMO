import Estudio_v43.Interdependencia

/-!
# Estudio v0.50 · Sobrecarga, deber de reparación y regeneración supererogatoria

Separa tres niveles normativos que suelen confundirse al hablar de «dejar el
mundo con menos contaminación de la que encontramos» (Caney 2020, § 5.2.1;
Heyd 2024; v0.22, v0.36, v0.39):
1. **Infracción por exceso (deber exigible de reparar):** cuando la huella neta
   supera la cuota sostenible (`cuota + limpieza < emision`), existe un exceso
   dañino `emision - limpieza > cuota` que corresponde reducir o compensar
   (principio de quien contamina por encima del umbral repara su exceso).
2. **Cumplimiento justo (sin exceso):** cuando `emision ≤ cuota + limpieza`, la
   huella neta se mantiene dentro de la cuota sostenible (`colapsa cuota
   (emision - limpieza) = false`): la persona cumple con el deber de no dañar.
3. **Regeneración supererogatoria (huella neta negativa):** cuando la limpieza
   supera a la propia emisión (`emision < limpieza`), se retira un saldo neto
   `limpieza - emision > 0` que reduce una sobrecarga previa positiva
   (`sobrecargaPrevia - (limpieza - emision) < sobrecargaPrevia`). Es una
   acción moralmente valiosa que va más allá del deber exigible de no dañar
   (Heyd 2024; amor práctico, v0.36).
4. **Límite de justicia ante deuda ecológica heredada (v0.39):** cuando una
   sobrecarga heredada `D` supera el umbral de ruina `u` de una persona
   inocente (`u < D`), cargársela entera la arruina; repartirla en un grupo de
   `n ≥ 1` participantes con cuota asumible (`c ≤ u` y `D ≤ n * c`) restaura el
   entorno sin arruinar a nadie.
-/

namespace Estudio50

/-- Clasificación normativa de una huella individual con emisión bruta `emision`,
    absorción/limpieza propia `limpieza` y cuota sostenible `cuota`. -/
inductive ClaseHuella where
  | excesoDanino
  | cumplimientoJusto
  | regeneracionSupererogatoria
  deriving DecidableEq, Repr

/-- Clasifica la conducta ecológica en las tres categorías normativas:
    - `excesoDanino` si la huella neta supera la cuota (`cuota + limpieza < emision`);
    - `regeneracionSupererogatoria` si limpia estrictamente más de lo que emite
      (`emision < limpieza`);
    - `cumplimientoJusto` si se mantiene en `0 ≤ emision - limpieza ≤ cuota`. -/
def clasificarHuella (cuota emision limpieza : Nat) : ClaseHuella :=
  if cuota + limpieza < emision then .excesoDanino
  else if emision < limpieza then .regeneracionSupererogatoria
  else .cumplimientoJusto

/-- Sobrecarga ambiental restante tras aplicar una regeneración neta
    `limpieza - emision` sobre una deuda ecológica previa `sobrecargaPrevia`. -/
def sobrecargaTrasRegenerar (sobrecargaPrevia emision limpieza : Nat) : Nat :=
  sobrecargaPrevia - (limpieza - emision)

/-- (1) Deber de reparación ante exceso: si `cuota + limpieza < emision`, la
        conducta es `excesoDanino` y supera la cuota sostenible
        (`Estudio43.colapsa cuota (emision - limpieza) = true`), mientras
        compensar hasta `emision ≤ cuota + limpieza` elimina el colapso
        (`false`).
    (2) Cumplimiento justo: si `limpieza ≤ emision` y `emision ≤ cuota + limpieza`,
        se clasifica como `cumplimientoJusto` y no colapsa la cuota (`false`).
    (3) Regeneración supererogatoria (huella neta negativa): si `emision < limpieza`,
        se clasifica como `regeneracionSupererogatoria` (no hay exceso) y ante
        toda sobrecarga previa `0 < D` reduce estrictamente la contaminación
        acumulada (`sobrecargaTrasRegenerar D emision limpieza < D`).
    (4) Límite frente a ruina de inocentes por deuda heredada (v0.39): si
        `u < D`, `c ≤ u` y `D ≤ n * c`, un inocente solo acotado a su umbral
        `u` no puede absorber la sobrecarga (`0 < sobrecargaTrasRegenerar D 0 u`),
        mientras el reparto compartido de `n` aportaciones asumibles (`c ≤ u`)
        elimina por completo la sobrecarga (`sobrecargaTrasRegenerar D 0 (n * c) = 0`)
        sin arruinar a nadie. -/
theorem sobrecarga_reparacion_y_supererogacion :
    (∀ cuota emision limpieza : Nat, cuota + limpieza < emision →
      clasificarHuella cuota emision limpieza = .excesoDanino ∧
      Estudio43.colapsa cuota (emision - limpieza) = true) ∧
    (∀ cuota emision limpieza : Nat, limpieza ≤ emision → emision ≤ cuota + limpieza →
      clasificarHuella cuota emision limpieza = .cumplimientoJusto ∧
      Estudio43.colapsa cuota (emision - limpieza) = false) ∧
    (∀ cuota emision limpieza D : Nat, emision < limpieza → 0 < D →
      clasificarHuella cuota emision limpieza = .regeneracionSupererogatoria ∧
      Estudio43.colapsa cuota (emision - limpieza) = false ∧
      sobrecargaTrasRegenerar D emision limpieza < D) ∧
    (∀ u D n c : Nat, u < D → c ≤ u → D ≤ n * c →
      0 < sobrecargaTrasRegenerar D 0 u ∧
      sobrecargaTrasRegenerar D 0 (n * c) = 0 ∧
      c ≤ u) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro q e l hlt
    refine ⟨?_, ?_⟩
    · simp [clasificarHuella, hlt]
    · simp [Estudio43.colapsa]
      omega
  · intro q e l hle1 hle2
    have h1 : ¬ (q + l < e) := by omega
    have h2 : ¬ (e < l) := by omega
    refine ⟨?_, ?_⟩
    · simp [clasificarHuella, h1, h2]
    · simp [Estudio43.colapsa]
      omega
  · intro q e l D hel hD
    have h1 : ¬ (q + l < e) := by omega
    refine ⟨?_, ?_, ?_⟩
    · simp [clasificarHuella, h1, hel]
    · simp [Estudio43.colapsa]
      omega
    · simp [sobrecargaTrasRegenerar]
      omega
  · intro u D n c huD hcu hDnc
    refine ⟨?_, ?_, hcu⟩
    · simp [sobrecargaTrasRegenerar]
      omega
    · simp [sobrecargaTrasRegenerar]
      omega

end Estudio50
