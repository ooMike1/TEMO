import Estudio_v46.ComplejidadComoBarrera

/-!
# Estudio v0.51 · Acumulación normativa en el tiempo, caducidad y poda acotada

Extiende `Estudio46.ComplejidadComoBarrera` y `Estudio40.Contrapesos` a una
dinámica multiperiodo (`t : Nat`), formalizando por qué un Estado mínimo claro
(`L0 ≤ K`) no se mantiene transparente solo si las leyes se acumulan sin poda
(Fuller 1969 vía Rundle y Waldron 2026):
1. **Colapso en tiempo finito sin poda:** incluso partiendo de un marco claro
   (`L0 ≤ K`), añadir `a > 0` normas por periodo sin retirar ninguna supera la
   capacidad ciudadana de auditoría `K` en tiempo finito (`t = K - L0 + 1`),
   apaga la transparencia efectiva, reabre el equilibrio de colusión
   `(corrupto, corrupto)` pese a existir revocación formal y destruye la
   superioridad de la subsidiariedad.
2. **Preservación indefinida con caducidad/poda equilibrada (`a ≤ p`):** por
   inducción sobre `t : Nat`, si cada periodo la caducidad o simplificación
   retira al menos tantas normas como entran (`a ≤ p`), `L(t) ≤ K` vale para
   **todo** `t`, conservando `(honesto, honesto)` como único equilibrio y la
   superioridad de la subsidiariedad en todo instante.
3. **Contramodelo de poda insuficiente (`p < a`):** si la poda queda por debajo
   de las altas (`p < a`), el crecimiento neto `a - p ≥ 1` vuelve a colapsar la
   transparencia en tiempo finito.
4. **Límite contra la derogación ciega y solución acotada:** una poda ciega
   (`a < p`) sin suelo mínimo perfora el núcleo legal indispensable `Lmin > 0`
   en tiempo finito; sólo la **poda acotada al suelo mínimo**
   (`Lmin ≤ L0 ≤ K`, `a ≤ p`) preserva para todo `t : Nat` a la vez el suelo
   legal mínimo (`Lmin ≤ L`) y la transparencia efectiva (`L ≤ K`).
-/

namespace Estudio51

/-- Complejidad legal en el periodo `t` cuando se acumulan `a` normas nuevas por
    periodo sin ninguna caducidad ni poda. -/
def complejidadSinPoda (L0 a t : Nat) : Nat :=
  L0 + t * a

/-- Complejidad legal en el periodo `t` con altas `a` y poda/caducidad `p` por
    periodo (sin tope inferior). -/
def complejidadConPoda (L0 a p : Nat) : Nat → Nat
  | 0     => L0
  | t + 1 => complejidadConPoda L0 a p t + a - p

/-- Complejidad legal con poda acotada que nunca recorta por debajo del suelo
    legal mínimo `Lmin`. -/
def complejidadConPodaAcotada (Lmin L0 a p : Nat) : Nat → Nat
  | 0     => L0
  | t + 1 => max Lmin (complejidadConPodaAcotada Lmin L0 a p t + a - p)

/-- Comprueba si el marco legal conserva intacto el suelo legal mínimo `Lmin`. -/
def preservaSueloMinimo (L Lmin : Nat) : Bool :=
  decide (Lmin ≤ L)

private theorem poda_equilibrada_monotona (L0 a p : Nat) (hap : a ≤ p) :
    ∀ t : Nat, complejidadConPoda L0 a p t ≤ L0 := by
  intro t
  induction t with
  | zero => exact Nat.le_refl L0
  | succ t ih =>
      simp only [complejidadConPoda]
      omega

private theorem poda_insuficiente_formula (L0 a p : Nat) (hpa : p < a) :
    ∀ t : Nat, complejidadConPoda L0 a p t = L0 + t * (a - p) := by
  intro t
  induction t with
  | zero => simp [complejidadConPoda]
  | succ t ih =>
      simp only [complejidadConPoda, ih]
      have hstep : (t + 1) * (a - p) = t * (a - p) + (a - p) := by
        rw [Nat.add_mul, Nat.one_mul]
      omega

private theorem poda_ciega_decrece (L0 a p : Nat) (hap : a < p) :
    ∀ t : Nat, complejidadConPoda L0 a p t ≤ L0 - t := by
  intro t
  induction t with
  | zero => simp [complejidadConPoda]
  | succ t ih =>
      simp only [complejidadConPoda]
      omega

private theorem poda_acotada_invariante (Lmin L0 K a p : Nat)
    (hmin0 : Lmin ≤ L0) (h0K : L0 ≤ K) (hap : a ≤ p) :
    ∀ t : Nat,
      Lmin ≤ complejidadConPodaAcotada Lmin L0 a p t ∧
      complejidadConPodaAcotada Lmin L0 a p t ≤ K := by
  intro t
  induction t with
  | zero => exact ⟨hmin0, h0K⟩
  | succ t ih =>
      simp only [complejidadConPodaAcotada]
      constructor
      · exact Nat.le_max_left _ _
      · exact Nat.max_le.mpr ⟨Nat.le_trans hmin0 h0K, by omega⟩

/-- (1) Acumulación sin poda: incluso empezando en un marco transparente
        (`L0 ≤ K`), cualquier entrada positiva `0 < a` rebasa `K` en tiempo
        finito, apaga `Estudio46.transparenciaEfectiva`, reabre la colusión
        `(corrupto, corrupto)` en `Estudio40` y hace perder la superioridad de
        la subsidiariedad.
    (2) Caducidad/poda equilibrada (`a ≤ p`): preserva `L ≤ K`, la transparencia
        efectiva, el equilibrio único `(honesto, honesto)` y la superioridad de
        la subsidiariedad en todo periodo `t : Nat`.
    (3) Poda insuficiente (`p < a`): vuelve a rebasar `K` y apagar la
        transparencia en tiempo finito.
    (4) Poda ciega frente a poda acotada al suelo mínimo: sin tope inferior,
        `a < p` perfora cualquier suelo mínimo `0 < Lmin` en tiempo finito
        (`preservaSueloMinimo = false`), mientras `complejidadConPodaAcotada`
        con `Lmin ≤ L0 ≤ K` y `a ≤ p` mantiene para todo `t : Nat` tanto el
        suelo mínimo (`true`) como la transparencia efectiva (`true`). -/
theorem caducidad_y_poda_normativa :
    (∀ L0 K a : Nat, L0 ≤ K → 0 < a →
      ∃ t : Nat,
        K < complejidadSinPoda L0 a t ∧
        Estudio46.transparenciaEfectiva (complejidadSinPoda L0 a t) K = false ∧
        Estudio40.EsEquilibrioPago
          (Estudio40.pagoA (Estudio46.transparenciaEfectiva (complejidadSinPoda L0 a t) K) true)
          (Estudio40.pagoB (Estudio46.transparenciaEfectiva (complejidadSinPoda L0 a t) K) true)
          .corrupto .corrupto ∧
        ¬ Estudio33.supera
          (Estudio40.arquitecturaConControl (Estudio46.transparenciaEfectiva (complejidadSinPoda L0 a t) K) true)
          Estudio37.centralUniforme) ∧
    (∀ L0 K a p : Nat, L0 ≤ K → a ≤ p →
      ∀ t : Nat,
        complejidadConPoda L0 a p t ≤ K ∧
        Estudio46.transparenciaEfectiva (complejidadConPoda L0 a p t) K = true ∧
        (∀ x y : Estudio40.Actitud,
          Estudio40.EsEquilibrioPago
            (Estudio40.pagoA (Estudio46.transparenciaEfectiva (complejidadConPoda L0 a p t) K) true)
            (Estudio40.pagoB (Estudio46.transparenciaEfectiva (complejidadConPoda L0 a p t) K) true)
            x y →
          x = .honesto ∧ y = .honesto) ∧
        Estudio33.supera
          (Estudio40.arquitecturaConControl (Estudio46.transparenciaEfectiva (complejidadConPoda L0 a p t) K) true)
          Estudio37.centralUniforme) ∧
    (∀ L0 K a p : Nat, L0 ≤ K → p < a →
      ∃ t : Nat,
        K < complejidadConPoda L0 a p t ∧
        Estudio46.transparenciaEfectiva (complejidadConPoda L0 a p t) K = false) ∧
    ((∀ Lmin L0 a p : Nat, 0 < Lmin → a < p →
        ∃ t : Nat, preservaSueloMinimo (complejidadConPoda L0 a p t) Lmin = false) ∧
      (∀ Lmin L0 K a p : Nat, Lmin ≤ L0 → L0 ≤ K → a ≤ p →
        ∀ t : Nat,
          preservaSueloMinimo (complejidadConPodaAcotada Lmin L0 a p t) Lmin = true ∧
          Estudio46.transparenciaEfectiva (complejidadConPodaAcotada Lmin L0 a p t) K = true)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro L0 K a hLK ha
    refine ⟨K - L0 + 1, ?_⟩
    have hmul : K - L0 + 1 ≤ (K - L0 + 1) * a := Nat.le_mul_of_pos_right _ ha
    have hgt : K < complejidadSinPoda L0 a (K - L0 + 1) := by
      unfold complejidadSinPoda; omega
    have hfail := Estudio46.complejidad_legal_opacidad_y_barrera.2.1 _ K hgt
    exact ⟨hgt, hfail.1, hfail.2.1, hfail.2.2⟩
  · intro L0 K a p hLK hap t
    have hle : complejidadConPoda L0 a p t ≤ K :=
      Nat.le_trans (poda_equilibrada_monotona L0 a p hap t) hLK
    have hok := Estudio46.complejidad_legal_opacidad_y_barrera.1 _ K hle
    exact ⟨hle, hok.1, hok.2.1, hok.2.2.1⟩
  · intro L0 K a p hLK hpa
    refine ⟨K - L0 + 1, ?_⟩
    have hform := poda_insuficiente_formula L0 a p hpa (K - L0 + 1)
    have hpos : 0 < a - p := by omega
    have hmul : K - L0 + 1 ≤ (K - L0 + 1) * (a - p) := Nat.le_mul_of_pos_right _ hpos
    have hgt : K < complejidadConPoda L0 a p (K - L0 + 1) := by omega
    exact ⟨hgt, (Estudio46.complejidad_legal_opacidad_y_barrera.2.1 _ K hgt).1⟩
  · constructor
    · intro Lmin L0 a p hLmin hap
      refine ⟨L0, ?_⟩
      have hzero : complejidadConPoda L0 a p L0 ≤ 0 := by
        have h := poda_ciega_decrece L0 a p hap L0
        omega
      simp [preservaSueloMinimo]; omega
    · intro Lmin L0 K a p hmin0 h0K hap t
      have ⟨hlo, hhi⟩ := poda_acotada_invariante Lmin L0 K a p hmin0 h0K hap t
      exact ⟨by simp [preservaSueloMinimo, hlo],
             (Estudio46.complejidad_legal_opacidad_y_barrera.1 _ K hhi).1⟩

end Estudio51
