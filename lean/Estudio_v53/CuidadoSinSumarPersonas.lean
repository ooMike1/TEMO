import Estudio_v36.Cuidado
import Estudio_v36.Parcialidad

/-!
# Estudio v0.53 · Cuidado mutuo sin sumar personas (corrección del sesgo aditivo de v0.36)

La síntesis del estudio rechaza sumar el bienestar de unas personas para
compensar el daño hecho a otras (separación entre personas; Rawls 1971). Sin
embargo, `Estudio_v36` modeló el cuidado mutuo y universal mediante la suma
`u true + u false`. Este módulo audita y corrige ese supuesto oculto:
1. **Límite del cuidado aditivo de v0.36:** para todo nivel `b > 0` y todo
   `extra`, `Estudio36.valUniversal` prefiere sacrificar a una persona hasta `0`
   (`perfil 0 (2 * b + 1 + extra)`) antes que mantener a ambas en `b`.
2. **Cuidado no aditivo (leximin):** compara primero el nivel de quien está peor
   (`minBien`) y, en caso de empate, el de la otra persona (`maxBien`), sin
   sumar jamás el bienestar de una persona con el de otra. Es estrictamente
   anónimo bajo cualquier cambio de nombres (`Estudio34.Perm Bool`) y jamás
   sacrifica a nadie por debajo de `b` por grande que sea la ganancia ajena.
3. **Cooperación sin suma interpersonal — y el coste exacto de quitar la suma:**
   sobre el juego entrometido de `Estudio_v35`, el cuidado mutuo no aditivo
   sigue estabilizando `(false, false)` como equilibrio de Nash, **único**
   óptimo de Pareto y opción sin superar en `Estudio35.mejorMinimo` (disuelve
   el choque de Sen sin sumar personas). Pero saca a la luz una diferencia
   estructural oculta en la v0.36: `(true, true)` pasa a ser también equilibrio
   de coordinación (caza del ciervo), porque la v0.36 sólo eliminaba `(true, true)`
   al exigir que uno se sacrificara hasta `0` para subir la suma de `2` a `3`.
4. **Protección del cuidado unilateral:** precisamente por no exigir
   autosacrificio para inflar la suma, el cuidado unilateral no aditivo frente
   al egoísta de v0.35 converge al equilibrio único `(true, true)` (donde Ana
   conserva `1 > 0`, evitando caer a `0` como en v0.36), aunque sigue perdiendo
   frente a la cooperación mutua `(false, false)` (`1 < 2`).
-/

namespace Estudio53

/-- Nivel de la persona peor situada en un reparto entre dos personas. -/
def minBien (u : Bool → Nat) : Nat :=
  min (u true) (u false)

/-- Nivel de la persona mejor situada en un reparto entre dos personas. -/
def maxBien (u : Bool → Nat) : Nat :=
  max (u true) (u false)

/-- Criterio de cuidado no aditivo (leximin): mejora estrictamente al que está
    peor o, a igual mínimo, mejora a la otra persona, sin sumar jamás personas. -/
def prefLeximin (x y : Bool → Nat) : Prop :=
  minBien y < minBien x ∨ (minBien y = minBien x ∧ maxBien y < maxBien x)

/-- Perfil de bienestares individuales generado por cada estado de `Estudio_v35`. -/
def perfilEstado (s : Bool × Bool) : Bool → Nat :=
  fun i => Estudio35.valorEntrometido i s

/-- Preferencias estrictas bajo cuidado mutuo no aditivo sobre `Estudio_v35`. -/
abbrev prefCuidadoNoAditivo (_ : Bool) (x y : Bool × Bool) : Prop :=
  prefLeximin (perfilEstado x) (perfilEstado y)

/-- Preferencias bajo cuidado unilateral no aditivo: Ana (`true`) aplica cuidado
    no aditivo (`prefLeximin`) y Bruno (`false`) conserva su preferencia
    entrometida de `Estudio_v35`. -/
abbrev prefCuidadoNoAditivoUnilateral : Bool → (Bool × Bool) → (Bool × Bool) → Prop
  | true,  x, y => prefLeximin (perfilEstado x) (perfilEstado y)
  | false, x, y => Estudio35.prefEntrometido false x y

private theorem minMax_perm (σ : Estudio34.Perm Bool) (u : Bool → Nat) :
    minBien (Estudio34.renombraF σ u) = minBien u ∧
    maxBien (Estudio34.renombraF σ u) = maxBien u := by
  unfold minBien maxBien Estudio34.renombraF
  have hne : σ.inv true ≠ σ.inv false := fun h => by
    have h1 := congrArg σ.f h
    rw [σ.der, σ.der] at h1
    exact nomatch h1
  cases ht : σ.inv true <;> cases hf : σ.inv false
  · exact absurd (ht.trans hf.symm) hne
  · exact ⟨Nat.min_comm _ _, Nat.max_comm _ _⟩
  · exact ⟨rfl, rfl⟩
  · exact absurd (ht.trans hf.symm) hne

/-- (1) Defecto de la suma interpersonal de v0.36: para todo `b > 0` y todo
        `extra`, `valUniversal` prefiere reducir a una persona a `0` a cambio
        de dar `2 * b + 1 + extra` a la otra frente a mantener a ambas en `b`.
    (2) Anonimato y separación de personas del cuidado no aditivo: `prefLeximin`
        es invariante bajo toda permutación de nombres `σ` y, para cualesquiera
        `a < b` y cualquier `c` (por grande que sea), prefiere `perfil b b` a
        `perfil a c` (jamás sacrifica a quien está peor por inflar la suma).
    (3) Cooperación mutua sin sumar personas sobre `Estudio_v35`: `(false, false)`
        es equilibrio de Nash, único óptimo de Pareto y opción sin superar en
        `Estudio35.mejorMinimo`; además `(true, true)` permanece como equilibrio
        de coordinación (caza del ciervo), mostrando qué hacía en secreto la
        suma de v0.36.
    (4) Cuidado unilateral sin servidumbre total: frente al egoísta de v0.35,
        el equilibrio único es `(true, true)` (donde Ana conserva `1 > 0`, frente
        al `0` sufrido bajo el cuidado aditivo de v0.36), aunque sigue perdiendo
        frente a la cooperación mutua `(false, false)` (`1 < 2`). -/
theorem cuidado_sin_sumar_personas :
    (∀ b extra : Nat, 0 < b →
      Estudio36.prefierePor Estudio36.valUniversal
        (Estudio36.perfil 0 (2 * b + 1 + extra)) (Estudio36.perfil b b)) ∧
    ((∀ (σ : Estudio34.Perm Bool) (x y : Bool → Nat),
        prefLeximin (Estudio34.renombraF σ x) (Estudio34.renombraF σ y) ↔ prefLeximin x y) ∧
      (∀ a b c : Nat, a < b →
        prefLeximin (Estudio36.perfil b b) (Estudio36.perfil a c))) ∧
    (Estudio35.Equilibrio prefCuidadoNoAditivo (false, false) ∧
      Estudio35.OptimoPareto prefCuidadoNoAditivo (false, false) ∧
      (∀ s, s ≠ (false, false) → ∀ i, prefCuidadoNoAditivo i (false, false) s) ∧
      Estudio32.MejorConocido (fun _ => True)
        (Estudio35.mejorMinimo prefCuidadoNoAditivo) (false, false) ∧
      Estudio35.Equilibrio prefCuidadoNoAditivo (true, true)) ∧
    (Estudio35.Equilibrio prefCuidadoNoAditivoUnilateral (true, true) ∧
      (∀ s, Estudio35.Equilibrio prefCuidadoNoAditivoUnilateral s → s = (true, true)) ∧
      Estudio35.valorEntrometido true (false, true) <
        Estudio35.valorEntrometido true (true, true) ∧
      Estudio35.valorEntrometido true (true, true) <
        Estudio35.valorEntrometido true (false, false)) := by
  refine ⟨?_, ⟨?_, ?_⟩, ?_, ?_⟩
  · intro b extra _
    simp [Estudio36.prefierePor, Estudio36.valUniversal, Estudio36.perfil]
    omega
  · intro σ x y
    have ⟨hxmin, hxmax⟩ := minMax_perm σ x
    have ⟨hymin, hymax⟩ := minMax_perm σ y
    unfold prefLeximin
    rw [hxmin, hxmax, hymin, hymax]
  · intro a b c hab
    left
    simp [minBien, Estudio36.perfil]
    omega
  · have eqFF : Estudio35.Equilibrio prefCuidadoNoAditivo (false, false) := by
      refine ⟨fun a' => ?_, fun b' => ?_⟩
      · cases a' <;> simp [prefCuidadoNoAditivo, prefLeximin, minBien, maxBien, perfilEstado,
          Estudio35.valorEntrometido]
      · cases b' <;> simp [prefCuidadoNoAditivo, prefLeximin, minBien, maxBien, perfilEstado,
          Estudio35.valorEntrometido]
    have domFF : ∀ s, s ≠ (false, false) → ∀ i, prefCuidadoNoAditivo i (false, false) s := by
      rintro ⟨a, b⟩ hne i
      cases a <;> cases b
      · exact absurd rfl hne
      · left; simp [minBien, perfilEstado, Estudio35.valorEntrometido]
      · left; simp [minBien, perfilEstado, Estudio35.valorEntrometido]
      · left; simp [minBien, perfilEstado, Estudio35.valorEntrometido]
    have parFF : Estudio35.OptimoPareto prefCuidadoNoAditivo (false, false) := by
      rintro ⟨a, b⟩ hall
      have h := hall true
      cases a <;> cases b <;> simp [prefCuidadoNoAditivo, prefLeximin, minBien, maxBien,
        perfilEstado, Estudio35.valorEntrometido] at h
    have nsFF : Estudio32.MejorConocido (fun _ => True)
        (Estudio35.mejorMinimo prefCuidadoNoAditivo) (false, false) := by
      refine ⟨trivial, fun y _ h => ?_⟩
      rcases y with ⟨a, b⟩
      rcases h with hall | ⟨_, hA⟩ | ⟨_, hB⟩
      · exact parFF (a, b) hall
      · cases a <;> cases b <;> simp [prefCuidadoNoAditivo, prefLeximin, minBien, maxBien,
          perfilEstado, Estudio35.valorEntrometido] at hA
      · cases a <;> cases b <;> simp [prefCuidadoNoAditivo, prefLeximin, minBien, maxBien,
          perfilEstado, Estudio35.valorEntrometido] at hB
    have eqTT : Estudio35.Equilibrio prefCuidadoNoAditivo (true, true) := by
      refine ⟨fun a' => ?_, fun b' => ?_⟩
      · cases a' <;> simp [prefCuidadoNoAditivo, prefLeximin, minBien, maxBien, perfilEstado,
          Estudio35.valorEntrometido]
      · cases b' <;> simp [prefCuidadoNoAditivo, prefLeximin, minBien, maxBien, perfilEstado,
          Estudio35.valorEntrometido]
    exact ⟨eqFF, parFF, domFF, nsFF, eqTT⟩
  · have eqTT : Estudio35.Equilibrio prefCuidadoNoAditivoUnilateral (true, true) := by
      refine ⟨fun a' => ?_, fun b' => ?_⟩
      · cases a' <;> simp [prefCuidadoNoAditivoUnilateral, prefLeximin, minBien, maxBien,
          perfilEstado, Estudio35.valorEntrometido]
      · cases b' <;> simp [prefCuidadoNoAditivoUnilateral, Estudio35.prefEntrometido,
          Estudio35.valorEntrometido]
    have unicoTT : ∀ s, Estudio35.Equilibrio prefCuidadoNoAditivoUnilateral s → s = (true, true) := by
      rintro ⟨a, b⟩ ⟨hA, hB⟩
      cases a <;> cases b
      · exfalso
        apply hB true
        decide
      · exfalso
        apply hA true
        left
        simp [minBien, perfilEstado, Estudio35.valorEntrometido]
      · exfalso
        apply hB true
        decide
      · rfl
    exact ⟨eqTT, unicoTT, by decide, by decide⟩

end Estudio53
