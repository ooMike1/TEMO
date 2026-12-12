/- Estudio v0.19 · ¿Más conciencia hace mejor el universo?
   Un cambio de población. Cada ser que ya existe pasa de un nivel de vida a otro, y llegan
   seres nuevos, de los que se dice si sienten y su nivel. Los niveles son enteros: 0 es una
   vida neutra, y por encima la vida merece vivirse. La vía personal sólo usa la comparación
   que cada ser hace de su propia vida. La suma y la media comparan niveles de seres
   distintos: son hipótesis alternativas que el estudio no adopta. -/
namespace Estudio19

-- Cada ser que ya existe: su nivel antes y después del cambio.
abbrev Existentes := List (Int × Int)

-- Cada ser que llega: si siente y su nivel.
abbrev Nuevos := List (Bool × Int)

abbrev NadiePierde (e : Existentes) : Prop := ∀ p ∈ e, p.1 ≤ p.2
abbrev AlguienGana (e : Existentes) : Prop := ∃ p ∈ e, p.1 < p.2
abbrev MerecenVivirse (n : Nuevos) : Prop := ∀ x ∈ n, x.1 = true → 0 < x.2

-- Vía personal: mejor para alguien, peor para nadie, y quien llega sintiendo vive una vida
-- que merece vivirse.
abbrev Personal (e : Existentes) (n : Nuevos) : Prop :=
  NadiePierde e ∧ AlguienGana e ∧ MerecenVivirse n

def antes : Existentes → Int
  | [] => 0
  | p :: e => p.1 + antes e

def despues : Existentes → Int
  | [] => 0
  | p :: e => p.2 + despues e

-- Suma de los niveles de los nuevos que sienten, y cuántos son.
def llegan : Nuevos → Int
  | [] => 0
  | (true, c) :: n => c + llegan n
  | (false, _) :: n => llegan n

def cuantos : Nuevos → Nat
  | [] => 0
  | (true, _) :: n => cuantos n + 1
  | (false, _) :: n => cuantos n

-- Hipótesis alternativas: sube la suma de los niveles, o sube su media.
abbrev SumaSube (e : Existentes) (n : Nuevos) : Prop := antes e < despues e + llegan n
abbrev MediaSube (e : Existentes) (n : Nuevos) : Prop :=
  antes e * ((e.length + cuantos n : Nat) : Int) < (despues e + llegan n) * (e.length : Int)

-- Si nadie pierde, la suma de los que ya existen no baja, y sube si alguien gana.
theorem si_nadie_pierde (e : Existentes) (h : NadiePierde e) :
    antes e ≤ despues e ∧ (AlguienGana e → antes e < despues e) := by
  have no_baja : ∀ e : Existentes, NadiePierde e → antes e ≤ despues e := by
    intro e h
    induction e with
    | nil => exact Int.le_refl 0
    | cons p e ih =>
      have hp := h p (List.mem_cons_self ..)
      have := ih fun q hq => h q (List.mem_cons_of_mem _ hq)
      simp only [antes, despues]; omega
  refine ⟨no_baja e h, fun g => ?_⟩
  induction e with
  | nil => obtain ⟨_, m, _⟩ := g; nomatch m
  | cons p e ih =>
    have hp := h p (List.mem_cons_self ..)
    have h' : NadiePierde e := fun q hq => h q (List.mem_cons_of_mem _ hq)
    obtain ⟨q, hq, lt⟩ := g
    simp only [antes, despues]
    rcases List.mem_cons.mp hq with rfl | hq
    · have := no_baja e h'; omega
    · have := ih h' ⟨q, hq, lt⟩; omega

-- Si las vidas de los nuevos que sienten merecen vivirse, sus niveles no restan.
theorem si_merecen_vivirse (n : Nuevos) (h : MerecenVivirse n) : 0 ≤ llegan n := by
  induction n with
  | nil => exact Int.le_refl 0
  | cons x n ih =>
    have := ih fun y hy => h y (List.mem_cons_of_mem _ hy)
    obtain ⟨s, c⟩ := x
    cases s
    · simp only [llegan]; exact this
    · have : 0 < c := h (true, c) (List.mem_cons_self ..) rfl
      simp only [llegan]; omega

-- La vía de la cooperación no necesita sumar, y si se suma, la suma está de acuerdo. La media
-- puede condenar un cambio en el que todos los que ya existen ganan. La suma puede aprobar un
-- cambio en el que pierden.
theorem la_cooperacion_basta_sin_sumar :
    (∀ e n, Personal e n → SumaSube e n) ∧
    (Personal [(10, 11)] [(true, 1)] ∧ SumaSube [(10, 11)] [(true, 1)] ∧
      ¬ MediaSube [(10, 11)] [(true, 1)]) ∧
    (SumaSube [(10, 9)] [(true, 5)] ∧ ¬ Personal [(10, 9)] [(true, 5)]) :=
  ⟨fun e n ⟨h, g, m⟩ => by
      have := (si_nadie_pierde e h).2 g
      have := si_merecen_vivirse n m
      show antes e < despues e + llegan n
      omega,
    by decide, by decide⟩

-- La vía de la cooperación no ve quién siente. Si los nuevos no sienten, como una máquina,
-- sólo cuenta lo que su llegada hace a los que ya existen. Si alguien pierde, no aprueba nada,
-- sea cual sea la vida de quien llega. Por eso aprueba la máquina que coopera y no al ser que
-- siente y necesita cuidados, que la suma sí aprueba. Con la misma ganancia para quien ya
-- existe, no aprueba crear una vida que no merece vivirse. Y ningún criterio aprueba añadir
-- una vida que no merece vivirse sin cambiar nada más: más conciencia no siempre es mejor.
theorem la_cooperacion_no_ve_quien_siente :
    (∀ e (n : Nuevos), (∀ x ∈ n, x.1 = false) →
      (Personal e n ↔ NadiePierde e ∧ AlguienGana e)) ∧
    (∀ e n, (∃ p ∈ e, p.2 < p.1) → ¬ Personal e n) ∧
    (Personal [(10, 11)] [(false, 0)] ∧ ¬ Personal [(10, 11)] [(true, -5)] ∧
      ¬ Personal [(10, 9)] [(true, 8)] ∧ SumaSube [(10, 9)] [(true, 8)]) ∧
    (¬ Personal [(5, 5)] [(true, -3)] ∧ ¬ SumaSube [(5, 5)] [(true, -3)] ∧
      ¬ MediaSube [(5, 5)] [(true, -3)]) :=
  ⟨fun _ _ m => ⟨fun ⟨h, g, _⟩ => ⟨h, g⟩,
      fun ⟨h, g⟩ => ⟨h, g, fun x hx s => by simp [m x hx] at s⟩⟩,
    fun _ _ ⟨p, hp, lt⟩ ⟨h, _, _⟩ => absurd (h p hp) (Int.not_le.mpr lt),
    by decide, by decide⟩

end Estudio19
