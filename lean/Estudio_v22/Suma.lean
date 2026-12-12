import Estudio_v22.Desperdicio

/- Estudio v0.22 · El deber de hacer lo que más suma. Una opción es debida según la suma si ninguna
   otra disponible suma más entre quien elige y el otro. Ayudar cuesta k a quien elige y da b al
   otro; no ayudar deja a los dos como estaban. -/
namespace Estudio22

abbrev DebidaSuma (ops : List (Int × Int)) (x : Int × Int) : Prop :=
  x ∈ ops ∧ ∀ y ∈ ops, suma y ≤ suma x

def ayuda (k b : Int) : List (Int × Int) := [(0, 0), (-k, b)]

theorem mem_ayuda (k b : Int) (y : Int × Int) : y ∈ ayuda k b ↔ y = (0, 0) ∨ y = (-k, b) := by
  simp only [ayuda, List.mem_cons, List.not_mem_nil, or_false]

-- Si ayudar no cuesta menos de nada, la regla de no desperdiciar obliga a ayudar sólo si no cuesta
-- nada y sirve de algo; la suma, siempre que lo que da supere lo que cuesta.
theorem cuando_obliga_ayudar (k b : Int) (hk : 0 ≤ k) :
    (¬ Permitida (ayuda k b) (0, 0) ↔ k = 0 ∧ 0 < b) ∧
    (¬ DebidaSuma (ayuda k b) (0, 0) ↔ k < b) := by
  have cero : (0, 0) ∈ ayuda k b := (mem_ayuda k b _).mpr (Or.inl rfl)
  have otra : (-k, b) ∈ ayuda k b := (mem_ayuda k b _).mpr (Or.inr rfl)
  constructor
  · constructor
    · intro no
      by_cases h : k = 0 ∧ 0 < b
      · exact h
      · refine absurd ⟨cero, fun y hy ⟨h1, h2, h3⟩ => ?_⟩ no
        rcases (mem_ayuda k b y).mp hy with rfl | rfl
        · rcases h3 with h3 | h3 <;> exact absurd h3 (Int.lt_irrefl 0)
        · have h1 : (0 : Int) ≤ -k := h1
          have h2 : (0 : Int) ≤ b := h2
          have h3 : (0 : Int) < -k ∨ (0 : Int) < b := h3
          exact h ⟨by omega, by rcases h3 with h3 | h3 <;> omega⟩
    · intro ⟨h0, hb⟩ ⟨_, todas⟩
      refine todas (-k, b) otra ⟨?_, ?_, Or.inr ?_⟩
      · show (0 : Int) ≤ -k
        omega
      · show (0 : Int) ≤ b
        omega
      · show (0 : Int) < b
        exact hb
  · constructor
    · intro no
      by_cases h : k < b
      · exact h
      · refine absurd ⟨cero, fun y hy => ?_⟩ no
        rcases (mem_ayuda k b y).mp hy with rfl | rfl
        · exact Int.le_refl _
        · show -k + b ≤ 0 + 0
          omega
    · intro lt ⟨_, todas⟩
      have : -k + b ≤ 0 + 0 := todas (-k, b) otra
      omega

-- La suma no deja nada por encima del deber: todo lo que permite vale lo mismo. Todo lo que pide
-- lo permite también la regla de no desperdiciar. Si ayudar cuesta algo y da más de lo que
-- cuesta, la regla permite ayudar y no ayudar, y ayudar suma más: es un mérito. La suma lo obliga.
theorem la_suma_no_deja_merito :
    (∀ ops x y, DebidaSuma ops x → DebidaSuma ops y → suma x = suma y) ∧
    (∀ ops x, DebidaSuma ops x → Permitida ops x) ∧
    (∀ k b, 0 < k → k < b →
      Permitida (ayuda k b) (0, 0) ∧ Permitida (ayuda k b) (-k, b) ∧
      suma (0, 0) < suma (-k, b) ∧ DebidaSuma (ayuda k b) (-k, b) ∧
      ¬ DebidaSuma (ayuda k b) (0, 0)) := by
  refine ⟨fun ops x y ⟨hx, mx⟩ ⟨hy, my⟩ => ?_, fun ops x ⟨hx, mx⟩ =>
    siempre_se_puede_no_desperdiciar.1 ops x hx mx, fun k b hk hb => ?_⟩
  · have := mx y hy
    have := my x hx
    omega
  · have cero : (0, 0) ∈ ayuda k b := (mem_ayuda k b _).mpr (Or.inl rfl)
    have otra : (-k, b) ∈ ayuda k b := (mem_ayuda k b _).mpr (Or.inr rfl)
    refine ⟨⟨cero, fun y hy ⟨h1, _, h3⟩ => ?_⟩, ⟨otra, fun y hy ⟨_, h2, h3⟩ => ?_⟩, ?_,
      ⟨otra, fun y hy => ?_⟩, (cuando_obliga_ayudar k b (Int.le_of_lt hk)).2.mpr hb⟩
    · rcases (mem_ayuda k b y).mp hy with rfl | rfl
      · rcases h3 with h3 | h3 <;> exact absurd h3 (Int.lt_irrefl 0)
      · have : (0 : Int) ≤ -k := h1
        omega
    · rcases (mem_ayuda k b y).mp hy with rfl | rfl
      · have : b ≤ (0 : Int) := h2
        omega
      · rcases h3 with h3 | h3 <;> exact absurd h3 (Int.lt_irrefl _)
    · show (0 : Int) + 0 < -k + b
      omega
    · rcases (mem_ayuda k b y).mp hy with rfl | rfl
      · show (0 : Int) + 0 ≤ -k + b
        omega
      · exact Int.le_refl _

end Estudio22
