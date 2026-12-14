/-!
# Study v0.60 · Which sizes the data can rule out as the best

Suppose that only one aim counts, such as growth. Can the data prove which size is the best for
it? Each observation is a size that was tried and the result it gave, measured with an error of
at most `e`. The only condition is that the curve does not fall before its best size nor rise
after it.

1. **The exact condition.** The data rule out a size as the best one if and only if they show,
   beyond what the error can explain, a fall on the way to it or a rise after it.
2. **A band again.** What the data leave standing has no holes. A single size is left only if the
   sizes right next to it were tried too. And it is enough to try three in a row if the one in the
   middle does better than the other two, beyond what the error can explain.
3. **Without the condition, nothing.** If the curve may have any shape, the data rule out no
   size that has not been tried: for each one there is a curve that fits and has its only best
   value there.
4. **Comparing countries.** Two countries may have exactly the same best size, and the
   comparison between them may rule it out. It is enough that one of them does better for
   another reason.
-/

namespace Estudio60

/-- The curve does not fall before `p` nor rise after it. -/
def MejorEn (g : Nat → Int) (p : Nat) : Prop :=
  (∀ a b, a ≤ b → b ≤ p → g a ≤ g b) ∧ (∀ a b, p ≤ a → a ≤ b → g b ≤ g a)

/-- Sizes that were tried, each with its result. -/
abbrev Datos := List (Nat × Int)

/-- No observation is further than `e` from the curve. -/
def Encaja (e : Nat) (g : Nat → Int) (d : Datos) : Prop :=
  ∀ o ∈ d, o.2 - e ≤ g o.1 ∧ g o.1 ≤ o.2 + e

/-- The data show a fall on the way to `p`, or a rise after it, larger than two errors. -/
def Desmentido (e : Nat) (d : Datos) (p : Nat) : Prop :=
  (∃ a ∈ d, ∃ b ∈ d, a.1 ≤ b.1 ∧ b.1 ≤ p ∧ b.2 + 2 * e < a.2) ∨
  (∃ a ∈ d, ∃ b ∈ d, p ≤ a.1 ∧ a.1 ≤ b.1 ∧ a.2 + 2 * e < b.2)

/-- The largest result among the observations that meet `q`, and at least `m`. -/
private def tope (m : Int) (q : Nat → Bool) : Datos → Int
  | []     => m
  | o :: d => if q o.1 then max o.2 (tope m q d) else tope m q d

private theorem tope_base (m : Int) (q : Nat → Bool) : ∀ d : Datos, m ≤ tope m q d
  | []     => Int.le_refl _
  | o :: d => by
    have := tope_base m q d
    simp only [tope]; split <;> omega

private theorem tope_ge {m : Int} {q : Nat → Bool} : ∀ {d : Datos} {o : Nat × Int},
    o ∈ d → q o.1 = true → o.2 ≤ tope m q d
  | o' :: d, o, h, hq => by
    rcases List.mem_cons.mp h with rfl | h
    · simp only [tope, hq, if_true]; omega
    · have := tope_ge (m := m) h hq
      simp only [tope]; split <;> omega

private theorem tope_le {m c : Int} {q : Nat → Bool} : ∀ {d : Datos}, m ≤ c →
    (∀ o ∈ d, q o.1 = true → o.2 ≤ c) → tope m q d ≤ c
  | [],     hm, _ => hm
  | o :: d, hm, h => by
    have ih := tope_le hm fun o' ho' => h o' (List.mem_cons_of_mem _ ho')
    simp only [tope]; split
    · have := h o (List.mem_cons_self ..) ‹_›
      omega
    · exact ih

private theorem tope_mono {m : Int} {q q' : Nat → Bool} {d : Datos}
    (h : ∀ a, q a = true → q' a = true) : tope m q d ≤ tope m q' d :=
  tope_le (tope_base _ _ _) fun _ ho hq => tope_ge ho (h _ hq)

private theorem suelo : ∀ d : Datos, ∃ m : Int, ∀ o ∈ d, m ≤ o.2
  | []     => ⟨0, fun _ h => absurd h (List.not_mem_nil)⟩
  | o :: d => by
    obtain ⟨m, hm⟩ := suelo d
    exact ⟨min o.2 m, fun o' h => by
      rcases List.mem_cons.mp h with rfl | h
      · omega
      · have := hm o' h; omega⟩

private theorem compatible {e : Nat} {d : Datos} {p : Nat} :
    (∃ g, MejorEn g p ∧ Encaja e g d) ↔ ¬ Desmentido e d p := by
  constructor
  · rintro ⟨g, ⟨h1, h2⟩, hg⟩ (⟨a, ha, b, hb, hab, hbp, k⟩ | ⟨a, ha, b, hb, hpa, hab, k⟩)
    · have := h1 _ _ hab hbp
      have := hg a ha; have := hg b hb; omega
    · have := h2 _ _ hpa hab
      have := hg a ha; have := hg b hb; omega
  · intro h
    obtain ⟨m, hm⟩ := suelo d
    let q : Nat → Nat → Bool := fun x a =>
      (decide (x ≤ p) && decide (a ≤ x)) || (decide (p ≤ x) && decide (x ≤ a))
    refine ⟨fun x => tope m (q x) d - e, ⟨fun a b hab hb => ?_, fun a b ha hab => ?_⟩,
      fun o ho => ?_⟩
    · have : tope m (q a) d ≤ tope m (q b) d ∨ a = b := by
        refine (Nat.lt_or_ge a b).imp (fun k => tope_mono fun c hc => ?_) fun k => by omega
        simp [q] at hc ⊢; omega
      rcases this with k | rfl
      · simp only; omega
      · exact Int.le_refl _
    · have : tope m (q b) d ≤ tope m (q a) d ∨ a = b := by
        refine (Nat.lt_or_ge a b).imp (fun k => tope_mono fun c hc => ?_) fun k => by omega
        simp [q] at hc ⊢; omega
      rcases this with k | rfl
      · simp only; omega
      · exact Int.le_refl _
    · have h1 : o.2 ≤ tope m (q o.1) d := tope_ge ho (by simp [q]; omega)
      have h2 : tope m (q o.1) d ≤ o.2 + 2 * e := by
        refine tope_le (by have := hm o ho; omega) fun o' ho' k => Int.not_lt.mp fun c => h ?_
        simp [q] at k
        rcases k with ⟨k1, k2⟩ | ⟨k1, k2⟩
        · exact .inl ⟨o', ho', o, ho, k2, k1, c⟩
        · exact .inr ⟨o, ho, o', ho', k1, k2, c⟩
      simp only; omega

/-- (1) Some curve with its best size at `p` fits the data, with an error of at most `e`, if
        and only if they show no fall on the way to `p` and no rise after it larger than two
        errors.
    (2) Between two sizes that are left standing, every size is. If only one is left, the next
        size was tried, and so was the previous one unless it is zero. If three sizes in a row
        were tried and the middle one did better by more than two errors, no other is left.
    (3) If the curve may have any shape, then for data that fit some curve and any size that
        has not been tried, some curve fits and has its only best value there.
    (4) Whatever the size `p` and the error, there are two countries, both with their only best
        size at `p`, such that one exact observation in each of them rules out `p`. -/
theorem lo_que_descartan_los_datos :
    (∀ (e : Nat) (d : Datos) (p : Nat),
      (∃ g, MejorEn g p ∧ Encaja e g d) ↔ ¬ Desmentido e d p) ∧
    ((∀ (e : Nat) (d : Datos) (p q r : Nat), p ≤ q → q ≤ r →
        ¬ Desmentido e d p → ¬ Desmentido e d r → ¬ Desmentido e d q) ∧
      (∀ (e : Nat) (d : Datos) (p : Nat), (∀ q, ¬ Desmentido e d q ↔ q = p) →
        (∃ o ∈ d, o.1 = p + 1) ∧ (p = 0 ∨ ∃ o ∈ d, o.1 + 1 = p)) ∧
      (∀ (e : Nat) (d : Datos) (p : Nat) (x y z : Int), (p, x) ∈ d → (p + 1, y) ∈ d →
        (p + 2, z) ∈ d → x + 2 * e < y → z + 2 * e < y →
        ∀ q, ¬ Desmentido e d q → q = p + 1)) ∧
    (∀ (e : Nat) (g : Nat → Int) (d : Datos) (p : Nat), Encaja e g d → (∀ o ∈ d, o.1 ≠ p) →
      ∃ g', Encaja e g' d ∧ ∀ x, x ≠ p → g' x < g' p) ∧
    (∀ p e : Nat, ∃ (g g' : Nat → Int) (a b : Nat),
      (MejorEn g p ∧ ∀ x, x ≠ p → g x < g p) ∧ (MejorEn g' p ∧ ∀ x, x ≠ p → g' x < g' p) ∧
      Desmentido e [(a, g a), (b, g' b)] p) := by
  refine ⟨fun _ _ _ => compatible, ⟨fun e d p q r hpq hqr hp hr hq => ?_, fun e d p h => ?_,
      fun e d p x y z hx hy hz h1 h2 q hq => Classical.byContradiction fun c => hq ?_⟩,
    fun e g d p hg hd => ?_, fun p e => ?_⟩
  · rcases hq with ⟨a, ha, b, hb, h1, h2, h3⟩ | ⟨a, ha, b, hb, h1, h2, h3⟩
    · exact hr (.inl ⟨a, ha, b, hb, h1, by omega, h3⟩)
    · exact hp (.inr ⟨a, ha, b, hb, by omega, h2, h3⟩)
  · have hp := (h p).mpr rfl
    constructor
    · have k : Desmentido e d (p + 1) := Classical.byContradiction fun k => by
        have := (h (p + 1)).mp k; omega
      rcases k with ⟨a, ha, b, hb, h1, h2, h3⟩ | ⟨a, ha, b, hb, h1, h2, h3⟩
      · refine ⟨b, hb, Classical.byContradiction fun c => hp (.inl ⟨a, ha, b, hb, h1, ?_, h3⟩)⟩
        omega
      · exact absurd (.inr ⟨a, ha, b, hb, by omega, h2, h3⟩) hp
    · refine (Nat.eq_zero_or_pos p).imp id fun h0 => ?_
      have k : Desmentido e d (p - 1) := Classical.byContradiction fun k => by
        have := (h (p - 1)).mp k; omega
      rcases k with ⟨a, ha, b, hb, h1, h2, h3⟩ | ⟨a, ha, b, hb, h1, h2, h3⟩
      · exact absurd (.inl ⟨a, ha, b, hb, h1, by omega, h3⟩) hp
      · refine ⟨a, ha, Classical.byContradiction fun c => hp (.inr ⟨a, ha, b, hb, ?_, h2, h3⟩)⟩
        omega
  · rcases Nat.lt_or_ge p q with k | k
    · exact .inl ⟨_, hy, _, hz, by simp, by simp only; omega, h2⟩
    · exact .inr ⟨_, hx, _, hy, k, by simp, h1⟩
  · obtain ⟨m, hm⟩ : ∃ m : Int, ∀ o ∈ d, g o.1 ≤ m :=
      ⟨tope 0 (fun _ => true) d + e, fun o ho => by
        have := hg o ho
        have := tope_ge (m := 0) (q := fun _ => true) ho rfl
        omega⟩
    refine ⟨fun x => if x = p then m + 1 else if d.any (fun o => o.1 == x) then g x else m,
      fun o ho => ?_, fun x hx => ?_⟩
    · have : d.any (fun o' => o'.1 == o.1) = true := List.any_eq_true.mpr ⟨o, ho, by simp⟩
      simp only [hd o ho, if_false, this, if_true]
      exact hg o ho
    · simp only [hx, if_false, if_true]
      split
      · obtain ⟨o, ho, k⟩ := List.any_eq_true.mp ‹_›
        have c : o.1 = x := by simpa using k
        have := hm o ho
        rw [c] at this; omega
      · omega
  · refine ⟨fun x => -((x : Int) - p + (p - x : Nat) + (p - x : Nat)),
      fun x => 5 + 2 * e - ((x : Int) - p + (p - x : Nat) + (p - x : Nat)), p + 1, p + 2,
      ⟨⟨fun a b _ _ => ?_, fun a b _ _ => ?_⟩, fun x _ => ?_⟩,
      ⟨⟨fun a b _ _ => ?_, fun a b _ _ => ?_⟩, fun x _ => ?_⟩, .inr ?_⟩
    all_goals first
      | (simp only; omega)
      | exact ⟨_, List.mem_cons_self .., _, List.mem_cons_of_mem _ (List.mem_cons_self ..),
          by simp, by simp, by simp only; omega⟩

end Estudio60
