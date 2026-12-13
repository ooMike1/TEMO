import Estudio_v37.Centralizado
import Estudio_v37.FalloLocal
import Estudio_v46.ComplejidadComoBarrera
import Estudio_v51.CaducidadYPodaNormativa

/-!
# Estudio v0.53 · Tensiones reales entre pilares y subsidiariedad sin etiquetas fijas

Corrige tres simplificaciones detectadas al auditar `v0.37`, `v0.42` y `v0.51`:
1. **Tensión real entre pilares (proteger frente a no saturar la transparencia):**
   `Estudio_v42` comprobó los pilares en paralelo sin cruzar su coste normativo.
   Aquí se prueba que existe un marco legal que preserve a la vez el suelo de
   garantías `Lmin` y la transparencia ciudadana `K` **si y sólo si** `Lmin ≤ K`.
   Cuando las garantías exigidas superan `K` (`K < Lmin`), **ningún** nivel de
   leyes `L` satisface ambos pilares a la vez.
2. **Dos palancas fuera del crecimiento lineal de v0.51:** frente al modelo
   rígido `L0 + t * a` de `Estudio_v51`, el corredor sano `Lmin ≤ L ≤ K` puede
   recuperarse tanto **consolidando normas dispersas** en una regla general más
   simple (`lNueva < k * lVieja`) como **ampliando la capacidad efectiva de
   auditoría** (`K + bonus`) mediante claridad, datos abiertos y vigilancia
   cívica independiente.
3. **Subsidiariedad sin tupla predefinida (corrección de v0.37):** en lugar de
   definir por decreto `centralUniforme := (false, true, true)`, se comparan
   cuatro arquitecturas con costes explícitos sobre `n` comunidades locales y un
   daño transfronterizo `dVecino`: centro uniforme (desajusta `nFallo`
   comunidades a coste `dLocal`), centro adaptativo (observa cada comunidad a
   coste `cObs` y evita todo desajuste), descentralización sin suelo (asume
   `dVecino`) y subsidiariedad (decide en local y paga `cSuelo` por el suelo
   común). Así se prueba que:
   - un centro adaptativo **puede** igualar las decisiones locales y, si
     `cObs = 0`, empata exactamente con la subsidiariedad (la ventaja de `v0.37`
     depende de la premisa epistémica de Hayek `0 < cObs`, no de una etiqueta);
   - si `n * cObs < nFallo * dLocal`, el centro adaptativo supera estrictamente
     al centro uniforme;
   - la subsidiariedad supera estrictamente a los tres rivales cuando
     `0 < n`, `0 < cObs`, `0 < nFallo`, `0 < dLocal` y `cSuelo < dVecino`, pero
     pierde su ventaja frente a lo local si el suelo común es demasiado pesado
     (`dVecino ≤ cSuelo`) o choca con la transparencia si `K < Lmin`.
-/

namespace Estudio53

/-- Un marco legal de complejidad `L` está dentro del corredor sano cuando
    preserva el suelo mínimo `Lmin` y no rebasa la capacidad de auditoría `K`. -/
def enCorredorSano (Lmin L K : Nat) : Prop :=
  Estudio51.preservaSueloMinimo L Lmin = true ∧
  Estudio46.transparenciaEfectiva L K = true

/-- Complejidad requerida para sostener `numGarantias` garantías independientes
    de complejidad `lPorRegla` cada una. -/
def complejidadGarantias (numGarantias lPorRegla : Nat) : Nat :=
  numGarantias * lPorRegla

/-- Centro adaptativo capaz de diferenciar su política entre comunidades cuando
    asume el coste de observación local. -/
def politicaCentroAdaptativo : Bool → Bool :=
  Estudio37.necesidadOpuesta

/-- Coste del centro uniforme: sostiene el suelo común (`cSuelo`) y desajusta
    `nFallo` comunidades locales (pérdida `dLocal` por comunidad). -/
def costeCentroUniforme (nFallo dLocal cSuelo : Nat) : Nat :=
  nFallo * dLocal + cSuelo

/-- Coste del centro adaptativo: observa las `n` comunidades (`n * cObs`) para
    evitar desajustes locales y sostiene el suelo común (`cSuelo`). -/
def costeCentroAdaptativo (n cObs cSuelo : Nat) : Nat :=
  n * cObs + cSuelo

/-- Coste de la descentralización sin suelo común: cero coste local y cero
    suelo común, pero asume el daño a terceros `dVecino`. -/
def costeLocalSinSuelo (dVecino : Nat) : Nat :=
  dVecino

/-- Coste de la subsidiariedad: decisión local sin observación central y suelo
    común mínimo (`cSuelo`) frente a daños a terceros. -/
def costeSubsidiaria (cSuelo : Nat) : Nat :=
  cSuelo

/-- (1) Tensión real entre pilares: existe un tamaño normativo `L` en el
        corredor sano si y sólo si `Lmin ≤ K`; en particular, si sostener
        `numGarantias` garantías exige `K < numGarantias * lPorRegla`, ningún
        `L` cumple a la vez protección y transparencia efectiva.
    (2) Palancas fuera del crecimiento lineal de v0.51: consolidar `k` normas
        dispersas (`K < k * lVieja`) en una regla general (`Lmin ≤ lNueva ≤ K`)
        o ampliar la capacidad de auditoría (`K < Lmin ≤ K + bonus`) reabren el
        corredor sano.
    (3) Corrección de la uniformidad por decreto de v0.37: un centro adaptativo
        acierta en ambas comunidades locales, empata exactamente con la
        subsidiariedad cuando `cObs = 0` y supera estrictamente al centro
        uniforme siempre que `n * cObs < nFallo * dLocal`.
    (4) Caracterización exacta de la subsidiariedad frente a los tres rivales
        y sus dos fallos límite: con `0 < n`, `0 < cObs`, `0 < nFallo`,
        `0 < dLocal`, la subsidiariedad supera estrictamente tanto al centro
        uniforme como al adaptativo, y supera a lo local sin suelo si y sólo si
        `cSuelo < dVecino`; además, si `dVecino ≤ cSuelo` lo local no empeora,
        y si `K < Lmin` ningún nivel normativo preserva a la vez el suelo y la
        transparencia aunque `cSuelo < dVecino`. -/
theorem tension_entre_pilares_y_limites :
    ((∀ Lmin K : Nat, (∃ L : Nat, enCorredorSano Lmin L K) ↔ Lmin ≤ K) ∧
      (∀ numGarantias lPorRegla K : Nat,
        K < complejidadGarantias numGarantias lPorRegla →
        ¬ ∃ L : Nat, enCorredorSano (complejidadGarantias numGarantias lPorRegla) L K)) ∧
    ((∀ Lmin k lVieja lNueva K : Nat,
        K < k * lVieja → Lmin ≤ lNueva → lNueva ≤ K →
        lNueva < k * lVieja ∧
        Estudio46.transparenciaEfectiva (k * lVieja) K = false ∧
        enCorredorSano Lmin lNueva K) ∧
      (∀ Lmin K bonus : Nat,
        K < Lmin → Lmin ≤ K + bonus →
        (¬ ∃ L : Nat, enCorredorSano Lmin L K) ∧
        enCorredorSano Lmin Lmin (K + bonus))) ∧
    ((∀ k : Bool, politicaCentroAdaptativo k = Estudio37.necesidadOpuesta k) ∧
      (∀ n cSuelo : Nat, costeCentroAdaptativo n 0 cSuelo = costeSubsidiaria cSuelo) ∧
      (∀ n cObs nFallo dLocal cSuelo : Nat,
        n * cObs < nFallo * dLocal →
        costeCentroAdaptativo n cObs cSuelo < costeCentroUniforme nFallo dLocal cSuelo)) ∧
    ((∀ n cObs nFallo dLocal dVecino cSuelo : Nat,
        0 < n → 0 < cObs → 0 < nFallo → 0 < dLocal →
        costeSubsidiaria cSuelo < costeCentroAdaptativo n cObs cSuelo ∧
        costeSubsidiaria cSuelo < costeCentroUniforme nFallo dLocal cSuelo ∧
        (costeSubsidiaria cSuelo < costeLocalSinSuelo dVecino ↔ cSuelo < dVecino)) ∧
      (∀ dVecino cSuelo : Nat, dVecino ≤ cSuelo →
        costeLocalSinSuelo dVecino ≤ costeSubsidiaria cSuelo) ∧
      (∀ Lmin K dVecino cSuelo : Nat,
        cSuelo < dVecino → K < Lmin →
        costeSubsidiaria cSuelo < costeLocalSinSuelo dVecino ∧
        ¬ ∃ L : Nat, enCorredorSano Lmin L K)) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · intro Lmin K
    constructor
    · rintro ⟨L, hmin, htr⟩
      simp only [Estudio51.preservaSueloMinimo, Estudio46.transparenciaEfectiva,
        decide_eq_true_eq] at hmin htr
      omega
    · intro hle
      refine ⟨Lmin, ?_, ?_⟩
      · simp [Estudio51.preservaSueloMinimo]
      · simp [Estudio46.transparenciaEfectiva, hle]
  · intro n l K hgt ⟨L, hmin, htr⟩
    simp only [Estudio51.preservaSueloMinimo, Estudio46.transparenciaEfectiva,
      decide_eq_true_eq] at hmin htr
    omega
  · intro Lmin k lVieja lNueva K hgt hmin hK
    refine ⟨by omega, ?_, ?_, ?_⟩
    · simp [Estudio46.transparenciaEfectiva]; omega
    · simp [Estudio51.preservaSueloMinimo, hmin]
    · simp [Estudio46.transparenciaEfectiva, hK]
  · intro Lmin K bonus hgt hle
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨L, hmin, htr⟩
      simp only [Estudio51.preservaSueloMinimo, Estudio46.transparenciaEfectiva,
        decide_eq_true_eq] at hmin htr
      omega
    · simp [Estudio51.preservaSueloMinimo]
    · simp [Estudio46.transparenciaEfectiva, hle]
  · intro k
    rfl
  · intro n cSuelo
    unfold costeCentroAdaptativo costeSubsidiaria
    simp
  · intro n cObs nFallo dLocal cSuelo hlt
    unfold costeCentroAdaptativo costeCentroUniforme
    omega
  · intro n cObs nFallo dLocal dVecino cSuelo hn hc hnf hd
    have hmul1 : 0 < n * cObs := Nat.mul_pos hn hc
    have hmul2 : 0 < nFallo * dLocal := Nat.mul_pos hnf hd
    refine ⟨?_, ?_, ?_⟩
    · unfold costeSubsidiaria costeCentroAdaptativo; omega
    · unfold costeSubsidiaria costeCentroUniforme; omega
    · unfold costeSubsidiaria costeLocalSinSuelo; rfl
  · intro dVecino cSuelo hle
    exact hle
  · intro Lmin K dVecino cSuelo hlt hgt
    refine ⟨hlt, ?_⟩
    rintro ⟨L, hmin, htr⟩
    simp only [Estudio51.preservaSueloMinimo, Estudio46.transparenciaEfectiva,
      decide_eq_true_eq] at hmin htr
    omega

end Estudio53
