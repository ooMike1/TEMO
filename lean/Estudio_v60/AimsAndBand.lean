import Estudio_v59.ValuesAndFrontier

/-!
# Study v0.60 · Why there is a band of sizes, and when it shrinks to a point

"The best size of the State" says nothing until somebody says for what. Here each aim has its
own best size: it loses less as the size approaches it, and more as the size goes past it. The
aims may be safety, freedom, equality, or growth, or the wishes of each person.

1. **The band.** A size is the only best one for some value that counts every aim if and only
   if some aim wants that size or less, and some aim wants that size or more. Everything
   outside is ruled out for everyone, and nothing inside is.
2. **One point.** There is a single size that is not ruled out if and only if all the aims have
   the same best size.
3. **Which aims count comes first.** One more aim never rules out more sizes, and for any size
   there is an aim that brings it back.
4. **Who decides.** No majority would change a size if and only if no more than half want a
   larger one and no more than half want a smaller one. Some size always meets this, and
   finding it only takes asking each person "more or less?".
5. **Two measures at once.** With two measures of size, such as laws and spending, both things
   fail. A package may be inside the band of each measure and be ruled out for everyone. And
   there may be no package that withstands a majority, not even the one that wins each vote.
-/

namespace Estudio60

open Estudio59 (Perdidas NoPeor Valor CuentaTodo UnicoMejor Descartada suma)

/-- What each of the `n` aims loses at each size. -/
abbrev Fines (n : Nat) := Nat → Perdidas n

/-- Each aim `i` has one best size `p i`: it loses less on the way to it, and more beyond. -/
def UnMejor {n : Nat} (f : Fines n) (p : Fin n → Nat) : Prop :=
  ∀ i, (∀ a b, a < b → b ≤ p i → f b i < f a i) ∧ (∀ a b, p i ≤ a → a < b → f a i < f b i)

/-- All the sizes, as options. -/
def tamanos {n : Nat} (f : Fines n) (x : Perdidas n) : Prop := ∃ s, x = f s

/-- How many of those concerned would rather have the size `t` than the size `s`. -/
def cambiarian {n : Nat} (f : Fines n) (s t : Nat) : Nat :=
  suma fun i => if f t i < f s i then 1 else 0

/-- How many want more than `s`. -/
def quierenMas {n : Nat} (p : Fin n → Nat) (s : Nat) : Nat :=
  suma fun i => if s < p i then 1 else 0

/-- How many want less than `s`. -/
def quierenMenos {n : Nat} (p : Fin n → Nat) (s : Nat) : Nat :=
  suma fun i => if p i < s then 1 else 0

/-- A package with two measures of size, such as laws and spending. -/
abbrev Paquete := Nat × Nat

/-- How far a package is from the one somebody wants. -/
def lejos (p x : Paquete) : Nat :=
  (x.1 - p.1 + (p.1 - x.1)) ^ 2 + (x.2 - p.2 + (p.2 - x.2)) ^ 2

/-- Three people: few laws and little spending, more laws, or more spending. -/
def tres : List Paquete := [(0, 0), (2, 0), (0, 2)]

/-- At least two of the three would rather have `y` than `x`. -/
def dosPrefieren (x y : Paquete) : Prop :=
  2 ≤ (tres.filter fun p => decide (lejos p y < lejos p x)).length

instance (x y : Paquete) : Decidable (dosPrefieren x y) :=
  inferInstanceAs (Decidable (_ ≤ _))

private theorem suma_le : ∀ {n : Nat} {x y : Perdidas n}, (∀ i, x i ≤ y i) → suma x ≤ suma y
  | 0,     _, _, _ => Nat.le_refl _
  | _ + 1, _, _, h => Nat.add_le_add (h 0) (suma_le fun i => h i.succ)

private theorem suma_cero : ∀ {n : Nat} {x : Perdidas n}, (∀ i, x i = 0) → suma x = 0
  | 0,     _, _ => rfl
  | _ + 1, _, h => by simp [suma, h 0, suma_cero fun i => h i.succ]

private theorem suma_dos : ∀ {n : Nat} {x y : Perdidas n}, (∀ i, x i + y i ≤ 1) →
    suma x + suma y ≤ n
  | 0,     _, _, _ => Nat.le_refl _
  | _ + 1, _, _, h => by
    have := h 0
    have := suma_dos fun i => h i.succ
    simp only [suma]; omega

private theorem franja {n : Nat} {f : Fines (n + 1)} {p : Fin (n + 1) → Nat} (h : UnMejor f p)
    (s : Nat) : ¬ Descartada (tamanos f) (f s) ↔ (∃ i, p i ≤ s) ∧ ∃ j, s ≤ p j := by
  constructor
  · intro hs
    constructor
    · refine Classical.byContradiction fun k => hs ⟨_, ⟨s + 1, rfl⟩, ?_⟩
      have k' : ∀ i, f (s + 1) i < f s i := fun i =>
        (h i).1 _ _ (Nat.lt_succ_self s) (Nat.gt_of_not_le fun c => k ⟨i, c⟩)
      exact ⟨fun i => Nat.le_of_lt (k' i), fun c => Nat.not_le_of_lt (k' 0) (c 0)⟩
    · refine Classical.byContradiction fun k => hs ⟨_, ⟨s - 1, rfl⟩, ?_⟩
      have k' : ∀ i, f (s - 1) i < f s i := fun i => by
        have : p i < s := Nat.lt_of_not_le fun c => k ⟨i, c⟩
        exact (h i).2 _ _ (by omega) (by omega)
      exact ⟨fun i => Nat.le_of_lt (k' i), fun c => Nat.not_le_of_lt (k' 0) (c 0)⟩
  · rintro ⟨⟨i, hi⟩, j, hj⟩ ⟨_, ⟨t, rfl⟩, h1, h2⟩
    rcases Nat.lt_trichotomy t s with k | rfl | k
    · exact Nat.not_le_of_lt ((h j).1 _ _ k hj) (h1 j)
    · exact h2 h1
    · exact Nat.not_le_of_lt ((h i).2 _ _ hi k) (h1 i)

private theorem mayoria {n : Nat} {f : Fines n} {p : Fin n → Nat} (h : UnMejor f p) (s : Nat) :
    (∀ t, 2 * cambiarian f s t ≤ n) ↔ 2 * quierenMas p s ≤ n ∧ 2 * quierenMenos p s ≤ n := by
  constructor
  · intro k
    constructor
    · refine Nat.le_trans (Nat.mul_le_mul_left 2 (suma_le fun i => ?_)) (k (s + 1))
      by_cases c : s < p i
      · simp [c, (h i).1 _ _ (Nat.lt_succ_self s) c]
      · simp [c]
    · refine Nat.le_trans (Nat.mul_le_mul_left 2 (suma_le fun i => ?_)) (k (s - 1))
      by_cases c : p i < s
      · simp [c, (h i).2 (s - 1) s (by omega) (by omega)]
      · simp [c]
  · rintro ⟨k1, k2⟩ t
    rcases Nat.lt_trichotomy t s with c | rfl | c
    · refine Nat.le_trans (Nat.mul_le_mul_left 2 (suma_le fun i => ?_)) k2
      by_cases d : p i < s
      · simp only [d, if_true]; split <;> omega
      · have := (h i).1 _ _ c (by omega)
        simp [d, Nat.not_lt_of_lt this]
    · rw [cambiarian, suma_cero fun i => by simp]; exact Nat.zero_le _
    · refine Nat.le_trans (Nat.mul_le_mul_left 2 (suma_le fun i => ?_)) k1
      by_cases d : s < p i
      · simp only [d, if_true]; split <;> omega
      · have := (h i).2 _ _ (by omega) c
        simp [d, Nat.not_lt_of_lt this]

private theorem techo : ∀ {n : Nat} (p : Fin n → Nat), ∃ m, ∀ i, p i ≤ m
  | 0,     _ => ⟨0, fun i => i.elim0⟩
  | _ + 1, p => by
    obtain ⟨m, hm⟩ := techo fun i => p i.succ
    exact ⟨max (p 0) m, fun i => Fin.cases (Nat.le_max_left _ _)
      (fun j => Nat.le_trans (hm j) (Nat.le_max_right _ _)) i⟩

private theorem hay_mediana {n : Nat} (p : Fin n → Nat) :
    ∃ s, 2 * quierenMas p s ≤ n ∧ 2 * quierenMenos p s ≤ n := by
  obtain ⟨m, hm⟩ := techo p
  have h : ∀ m, 2 * quierenMas p m ≤ n →
      ∃ s, 2 * quierenMas p s ≤ n ∧ 2 * quierenMenos p s ≤ n := by
    intro m
    induction m with
    | zero => exact fun h => ⟨0, h, by rw [quierenMenos, suma_cero fun i => by simp]; omega⟩
    | succ m ih =>
      intro h
      by_cases k : 2 * quierenMas p m ≤ n
      · exact ih k
      · refine ⟨m + 1, h, ?_⟩
        have : quierenMas p m + quierenMenos p (m + 1) ≤ n := suma_dos fun i => by
          by_cases c : m < p i
          · simp [c, show ¬ p i < m + 1 by omega]
          · simp [c]; split <;> omega
        omega
  refine h m ?_
  rw [quierenMas, suma_cero fun i => by simp [Nat.not_lt_of_le (hm i)]]
  exact Nat.zero_le _

private theorem tres_prefieren {x y : Paquete} (h : ∀ p ∈ tres, lejos p y < lejos p x) :
    dosPrefieren x y := by
  have : (tres.filter fun p => decide (lejos p y < lejos p x)) = tres :=
    List.filter_eq_self.mpr fun p hp => decide_eq_true (h p hp)
  unfold dosPrefieren; rw [this]; decide

private theorem cerca {a b : Nat} (h : b < a) :
    (a - 1 - b + (b - (a - 1))) ^ 2 < (a - b + (b - a)) ^ 2 :=
  Nat.pow_lt_pow_left (by omega) (by decide)

/-- (1) A size is the only best one for some value that counts every aim if and only if some
        aim wants that size or less and some aim wants that size or more.
    (2) Only one size is not ruled out if and only if all the aims have the same best size.
    (3) With one more aim, whatever was not ruled out stays, and for each size there is an aim
        with which it is not ruled out.
    (4) No majority would change a size if and only if no more than half want more and no more
        than half want less, and some size meets this.
    (5) With two measures there are two aims and a package inside the band of each measure
        that both would change for another. And there are three people for whom every package
        loses against another by at least two votes to one. That includes `(0, 0)`, which takes
        in each measure what two of the three want. -/
theorem fines_y_franja :
    (∀ {n : Nat} (f : Fines (n + 1)) (p : Fin (n + 1) → Nat), UnMejor f p → ∀ s,
      ((∃ v, CuentaTodo v ∧ UnicoMejor v (tamanos f) (f s)) ↔
        (∃ i, p i ≤ s) ∧ ∃ j, s ≤ p j)) ∧
    (∀ {n : Nat} (f : Fines (n + 1)) (p : Fin (n + 1) → Nat), UnMejor f p →
      ((∃ s, ∀ t, ¬ Descartada (tamanos f) (f t) ↔ t = s) ↔ ∀ i j, p i = p j)) ∧
    ((∀ {n : Nat} (f : Fines (n + 1)) (p : Fin (n + 1) → Nat) (f' : Fines (n + 2))
        (p' : Fin (n + 2) → Nat), UnMejor f p → UnMejor f' p' → (∀ i, p' i.succ = p i) →
        ∀ s, ¬ Descartada (tamanos f) (f s) → ¬ Descartada (tamanos f') (f' s)) ∧
      (∀ {n : Nat} (f : Fines (n + 1)) (p : Fin (n + 1) → Nat) (s : Nat), UnMejor f p →
        ∃ (f' : Fines (n + 2)) (p' : Fin (n + 2) → Nat), UnMejor f' p' ∧
          (∀ t i, f' t i.succ = f t i) ∧ ¬ Descartada (tamanos f') (f' s))) ∧
    (∀ {n : Nat} (f : Fines n) (p : Fin n → Nat), UnMejor f p →
      (∀ s, (∀ t, 2 * cambiarian f s t ≤ n) ↔
        2 * quierenMas p s ≤ n ∧ 2 * quierenMenos p s ≤ n) ∧
      ∃ s, ∀ t, 2 * cambiarian f s t ≤ n) ∧
    ((∃ p q x y : Paquete, (p.1 ≤ x.1 ∧ x.1 ≤ q.1) ∧ (p.2 ≤ x.2 ∧ x.2 ≤ q.2) ∧
        lejos p y < lejos p x ∧ lejos q y < lejos q x) ∧
      (∀ x : Paquete, ∃ y, dosPrefieren x y) ∧ dosPrefieren (0, 0) (1, 1)) := by
  refine ⟨fun f p h s => ?_, fun f p h => ?_,
    ⟨fun f p f' p' h h' e s k => ?_, fun f p s h => ?_⟩, fun f p h => ⟨mayoria h, ?_⟩,
    ⟨(0, 0), (2, 2), (0, 2), (1, 1), by decide⟩, fun x => ?_, by decide⟩
  · exact (Estudio59.valores_y_frontera.1.1 _ _ ⟨s, rfl⟩).trans (franja h s)
  · simp only [franja h]
    constructor
    · rintro ⟨s, hs⟩ i j
      rw [(hs (p i)).mp ⟨⟨i, Nat.le_refl _⟩, i, Nat.le_refl _⟩,
        (hs (p j)).mp ⟨⟨j, Nat.le_refl _⟩, j, Nat.le_refl _⟩]
    · intro e
      refine ⟨p 0, fun t => ⟨?_, fun ht => ⟨⟨0, by omega⟩, 0, by omega⟩⟩⟩
      rintro ⟨⟨i, hi⟩, j, hj⟩
      have := e i 0; have := e j 0; omega
  · obtain ⟨⟨i, hi⟩, j, hj⟩ := (franja h s).mp k
    exact (franja h' s).mpr ⟨⟨i.succ, e i ▸ hi⟩, j.succ, e j ▸ hj⟩
  · let f' : Fines _ := fun t i => Fin.cases (t - s + (s - t)) (fun j => f t j) i
    let p' : Fin _ → Nat := fun i => Fin.cases s p i
    have h' : UnMejor f' p' := fun i => by
      refine Fin.cases ⟨fun a b hab hb => ?_, fun a b ha hab => ?_⟩ (fun j => h j) i
      · show b - s + (s - b) < a - s + (s - a)
        have : b ≤ s := hb
        omega
      · show a - s + (s - a) < b - s + (s - b)
        have : s ≤ a := ha
        omega
    exact ⟨f', p', h', fun _ _ => rfl, (franja h' s).mpr ⟨⟨0, Nat.le_refl _⟩, 0, Nat.le_refl _⟩⟩
  · obtain ⟨s, hs⟩ := hay_mediana p
    exact ⟨s, (mayoria h s).mpr hs⟩
  · have dentro : ∀ a ∈ List.range 3, ∀ b ∈ List.range 3, ∃ y ∈ [(0, 0), (0, 1), (1, 0), (1, 1)],
        dosPrefieren (a, b) y := by decide
    by_cases h1 : x.1 < 3
    · by_cases h2 : x.2 < 3
      · obtain ⟨y, -, h⟩ := dentro x.1 (List.mem_range.mpr h1) x.2 (List.mem_range.mpr h2)
        exact ⟨y, h⟩
      · refine ⟨(x.1, x.2 - 1), tres_prefieren fun p hp => Nat.add_lt_add_left (cerca ?_) _⟩
        simp only [tres, List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl <;> simp only <;> omega
    · refine ⟨(x.1 - 1, x.2), tres_prefieren fun p hp => Nat.add_lt_add_right (cerca ?_) _⟩
      simp only [tres, List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl | rfl <;> simp only <;> omega

end Estudio60
