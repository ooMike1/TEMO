import Estudio_v17.Mercado

/-!
# Estudio v0.45 · Erosión del margen extraordinario por libre entrada y límites de la media

Formaliza el núcleo y los límites estadísticos de la hipótesis «un mercado libre
tiende a operar cerca del precio de coste y cuanto más cerca de cero está el
margen medio, mejor es el mercado» (Smith 1776, libro I, cap. VII; Herzog 2025):
1. Bajo competencia simétrica en precios (Bertrand discreto) sin barreras de
   entrada sobre un bien replicable de coste real completo `c`, operar al coste
   `(c, c)` es equilibrio con margen extraordinario `0`, maximiza el acceso
   frente a cualquier sobreprecio `p ≥ c` y ahorra `(p - c) * demanda p` a los
   compradores.
2. Ningún sobreprecio simétrico holgado (`c + 3 ≤ p` con demanda positiva) es
   equilibrio estable: cualquiera de los oferentes gana estrictamente más
   recortando el precio en `1` y capturando toda la demanda.
3. Límite estadístico de la media: un mercado sin rentas ni pérdidas (`[0, 0]`)
   y un mercado polarizado donde un monopolio extrae `+m` mientras otro se
   arruina `-m` (`[m, -m]`, para todo `m > 0`) tienen exactamente la misma suma
   y media de margen (`0`), aunque el segundo oculta una renta arbitraria `m`.
-/

namespace Estudio45

/-- Beneficio neto de la empresa 1 en competencia en precios discreta (Bertrand)
    con coste real completo `c` y precios `p₁, p₂ ≥ c`:
    - si `p₁ < p₂`, captura toda la demanda `demanda p₁`;
    - si `p₁ = p₂`, reparte la demanda a medias (división entera);
    - si `p₂ < p₁`, no vende nada (`0`). -/
def beneficioBertrand (demanda : Nat → Nat) (c p₁ p₂ : Nat) : Nat :=
  if p₁ < p₂ then (p₁ - c) * demanda p₁
  else if p₁ = p₂ then ((p₁ - c) * demanda p₁) / 2
  else 0

/-- Equilibrio simétrico de Nash en precios `≥ c`: ninguna empresa mejora
    desviándose sola a otro precio `p' ≥ c`. -/
def EsEquilibrioBertrand (demanda : Nat → Nat) (c p₁ p₂ : Nat) : Prop :=
  c ≤ p₁ ∧ c ≤ p₂ ∧
  (∀ p', c ≤ p' → beneficioBertrand demanda c p' p₂ ≤ beneficioBertrand demanda c p₁ p₂) ∧
  (∀ p', c ≤ p' → beneficioBertrand demanda c p' p₁ ≤ beneficioBertrand demanda c p₂ p₁)

/-- Suma total de márgenes (con signo) de un mercado representado como lista de
    márgenes netos por empresa. -/
def sumaMargenes (margenes : List Int) : Int :=
  margenes.sum

/-- Extracción positiva máxima (renta monopolística) presente en un mercado. -/
def rentaMaxima : List Int → Int
  | [] => 0
  | x :: xs => max x (rentaMaxima xs)

/-- Mercado simétrico sin rentas extraordinarias: dos empresas operando al coste. -/
def mercadoAlCoste : List Int := [0, 0]

/-- Mercado polarizado de media cero: un monopolio gana `+m` y otro pierde `-m`. -/
def mercadoPolarizado (m : Nat) : List Int := [(m : Int), -(m : Int)]

/-- (1) Operar al coste `(c, c)` es siempre equilibrio de Bertrand con margen `0`
        y beneficio extraordinario `0` (en `Estudio17.beneficio`), y bajo demanda
        decreciente da al menos tanto acceso como cualquier precio `p ≥ c` con
        un ahorro directo `(p - c) * demanda p` para los compradores.
    (2) Erosión de sobreprecios: bajo demanda decreciente, si `c + 3 ≤ p` y
        `0 < demanda p`, el par `(p, p)` nunca es equilibrio de Bertrand porque
        bajar el precio a `p - 1` aumenta estrictamente el beneficio.
    (3) Ceguera de la media sola: para todo `m > 0`, `mercadoAlCoste` y
        `mercadoPolarizado m` tienen exactamente la misma suma de márgenes (`0`),
        pero `mercadoPolarizado m` oculta una renta monopolística `m > 0`
        ausente en `mercadoAlCoste`. -/
theorem erosion_del_margen_y_limite_de_la_media :
    (∀ (demanda : Nat → Nat) (c : Nat),
      EsEquilibrioBertrand demanda c c c ∧
      Estudio17.beneficio c c (demanda c) = 0 ∧
      (Estudio17.Decreciente demanda →
        ∀ p : Nat, c ≤ p →
          demanda p ≤ demanda c ∧
          c * demanda p + (p - c) * demanda p = p * demanda p)) ∧
    (∀ (demanda : Nat → Nat) (c p : Nat),
      Estudio17.Decreciente demanda →
      c + 3 ≤ p →
      0 < demanda p →
      beneficioBertrand demanda c p p < beneficioBertrand demanda c (p - 1) p ∧
      ¬ EsEquilibrioBertrand demanda c p p) ∧
    (∀ m : Nat, 0 < m →
      sumaMargenes mercadoAlCoste = 0 ∧
      sumaMargenes (mercadoPolarizado m) = 0 ∧
      rentaMaxima mercadoAlCoste = 0 ∧
      rentaMaxima (mercadoPolarizado m) = (m : Int) ∧
      rentaMaxima mercadoAlCoste < rentaMaxima (mercadoPolarizado m)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro demanda c
    have heq : EsEquilibrioBertrand demanda c c c := by
      refine ⟨Nat.le_refl c, Nat.le_refl c, ?_, ?_⟩
      · intro p' hp'
        unfold beneficioBertrand
        have hnotlt : ¬ p' < c := Nat.not_lt_of_ge hp'
        simp [hnotlt]
        intro hpc
        subst hpc
        simp
      · intro p' hp'
        unfold beneficioBertrand
        have hnotlt : ¬ p' < c := Nat.not_lt_of_ge hp'
        simp [hnotlt]
        intro hpc
        subst hpc
        simp
    refine ⟨heq, ?_, ?_⟩
    · simp [Estudio17.beneficio]
    · intro hdec p hcp
      refine ⟨hdec c p hcp, ?_⟩
      rw [← Nat.add_mul, Nat.add_sub_of_le hcp]
  · intro demanda c p hdec hp hdp
    have hlt_sub : p - 1 < p := by omega
    have hd_le : demanda p ≤ demanda (p - 1) := hdec (p - 1) p (Nat.sub_le p 1)
    have hgain : beneficioBertrand demanda c p p < beneficioBertrand demanda c (p - 1) p := by
      unfold beneficioBertrand
      have hnotself : ¬ p < p := Nat.lt_irrefl p
      simp only [hnotself, ↓reduceIte, hlt_sub]
      have h1 : (p - c) * demanda p < 2 * ((p - 1 - c) * demanda p) := by
        have hk : p - c < 2 * (p - 1 - c) := by omega
        have hmul := Nat.mul_lt_mul_of_pos_right hk hdp
        simpa [Nat.mul_assoc] using hmul
      have h2 : 2 * ((p - 1 - c) * demanda p) ≤ 2 * ((p - 1 - c) * demanda (p - 1)) := by
        exact Nat.mul_le_mul_left 2 (Nat.mul_le_mul_left (p - 1 - c) hd_le)
      have h3 : (p - c) * demanda p < 2 * ((p - 1 - c) * demanda (p - 1)) :=
        Nat.lt_of_lt_of_le h1 h2
      omega
    refine ⟨hgain, ?_⟩
    intro heq
    have hle := heq.2.2.1 (p - 1) (by omega)
    exact Nat.not_lt_of_ge hle hgain
  · intro m hm
    refine ⟨rfl, ?_, rfl, ?_, ?_⟩
    · simp [sumaMargenes, mercadoPolarizado]
      omega
    · simp [rentaMaxima, mercadoPolarizado]
      omega
    · simp [rentaMaxima, mercadoAlCoste, mercadoPolarizado]
      omega

end Estudio45
