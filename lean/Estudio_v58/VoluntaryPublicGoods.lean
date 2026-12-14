/-!
# Study v0.58 · Which public goods need compulsion

The classic argument says that people do not pay voluntarily for what benefits everyone,
so a power must make them pay. `n` people decide whether to contribute `c`. With `x`
contributions, the good is worth `V x` to each one. A state with `x` contributors is
stable (`Estable`) when nobody gains by changing alone.

1. **Proportional good, without an agreement.** Each contribution gives everyone a little
   (`m < c`). The only stable state is that nobody contributes, even when everyone would
   be better off if all did.
2. **Threshold good, without an agreement.** The good exists if at least `k` contribute,
   and it is worth more than it costs each one (`c < v`). Exactly `k` contributions is
   stable. If `k ≥ 2`, so is nobody contributing: what may be missing is coordination,
   not compulsion.
3. **Pledge with refund and bonus.** A promoter keeps the contributions only if at least
   `k` people pledge. Otherwise the money is returned with a bonus `p`. If `k`
   contributions are worth more to each one than they cost, and one more does not pay for
   itself, exactly `k` contributions is the only stable state, and the bonus is never
   paid. This covers both kinds of good: the pledge makes each signature decisive.
4. **What remains.** The pledge gathers its minimum and nothing more. If `k < n`, some
   benefit without paying. And if the minimum is worth less to each one than it costs,
   the good is not provided, and the promoter pays the bonuses.
-/

namespace Estudio58

/-- What a good is worth to each person if every contribution adds `m`. -/
def proporcional (m : Int) (x : Nat) : Int := m * x

/-- What a good is worth to each person if it exists from `k` contributions on. -/
def umbral (v : Int) (k x : Nat) : Int := if k ≤ x then v else 0

/-- Result for someone who contributes or not when `j` others contribute. -/
def pagoLibre (V : Nat → Int) (c : Int) (j : Nat) : Bool → Int
  | true  => V (j + 1) - c
  | false => V j

/-- The same when contributions are only kept if at least `k` people pledge, and are
    returned with a bonus `p` otherwise. -/
def pagoPromesa (V : Nat → Int) (c p : Int) (k j : Nat) : Bool → Int
  | true  => if k ≤ j + 1 then V (j + 1) - c else p
  | false => if k ≤ j then V j else 0

/-- With `x` of `n` people contributing, nobody gains by changing alone. -/
def Estable (pago : Nat → Bool → Int) (n x : Nat) : Prop :=
  x ≤ n ∧ (0 < x → pago (x - 1) false ≤ pago (x - 1) true) ∧
    (x < n → pago x true ≤ pago x false)

private theorem promesa_estable (V : Nat → Int) (c p : Int) (k n x : Nat) (hp : 0 < p)
    (hk : 1 ≤ k) (hn : k ≤ n) (hV : ∀ y, k ≤ y → V (y + 1) < V y + c) (hne : V k ≠ c) :
    Estable (pagoPromesa V c p k) n x ↔ x = if c < V k then k else k - 1 := by
  simp only [Estable, pagoPromesa]
  constructor
  · rintro ⟨hx, a, b⟩
    by_cases h1 : x + 1 < k
    · have hb := b (by omega)
      rw [if_neg (by omega), if_neg (by omega)] at hb
      omega
    · by_cases h2 : k < x
      · obtain ⟨y, rfl⟩ : ∃ y, x = y + 1 := ⟨x - 1, by omega⟩
        have ha := a (by omega)
        have := hV y (by omega)
        rw [Nat.add_sub_cancel, if_pos (by omega), if_pos (by omega)] at ha
        omega
      · by_cases h3 : x = k
        · subst h3
          have ha := a (by omega)
          rw [if_neg (by omega), if_pos (by omega), Nat.sub_add_cancel hk] at ha
          rw [if_pos (by omega)]
        · have hb := b (by omega)
          have e : x + 1 = k := by omega
          rw [if_pos (by omega), if_neg (by omega), e] at hb
          rw [if_neg (by omega)]; omega
  · intro hx
    by_cases h : c < V k
    · rw [if_pos h] at hx
      subst hx
      refine ⟨hn, fun _ => ?_, fun _ => ?_⟩
      · rw [if_neg (by omega), if_pos (by omega), Nat.sub_add_cancel hk]; omega
      · have := hV x (Nat.le_refl _)
        rw [if_pos (by omega), if_pos (Nat.le_refl _)]; omega
    · rw [if_neg h] at hx
      subst hx
      refine ⟨by omega, fun _ => ?_, fun _ => ?_⟩
      · rw [if_neg (by omega), if_neg (by omega)]; omega
      · rw [if_pos (by omega), if_neg (by omega), Nat.sub_add_cancel hk]; omega

/-- (1) With `m < c`, nobody contributing is the only stable state of a proportional good;
        if `c < m * n`, everyone contributing leaves each person better than that.
    (2) With `0 < c < v` and `1 ≤ k ≤ n`, the stable states of a threshold good are exactly
        `k` contributions and, if `2 ≤ k`, none. If `0 < v < c`, only none.
    (3) With refund and a bonus `0 < p`, for any good in which a contribution beyond `k`
        does not pay for itself, exactly `k` contributions is the only stable state if
        `c < V k`. In particular, for a proportional good if `m < c < m * k`, and for a
        threshold good if `0 < c < v`.
    (4) If `k < n`, whoever does not pay ends up better than whoever pays. If `V k < c`,
        the pledge fails: `k - 1` people collect the bonus in the only stable state. -/
theorem bienes_publicos_voluntarios :
    ((∀ (m c : Int) (n x : Nat), m < c →
        (Estable (pagoLibre (proporcional m) c) n x ↔ x = 0)) ∧
      (∀ (m c : Int) (n : Nat), 0 < n → c < m * n →
        pagoLibre (proporcional m) c 0 false < pagoLibre (proporcional m) c (n - 1) true)) ∧
    ((∀ (v c : Int) (k n x : Nat), 0 < c → c < v → 1 ≤ k → k ≤ n →
        (Estable (pagoLibre (umbral v k) c) n x ↔ x = k ∨ (x = 0 ∧ 2 ≤ k))) ∧
      (∀ (v c : Int) (k n x : Nat), 0 < v → v < c → 1 ≤ k → k ≤ n →
        (Estable (pagoLibre (umbral v k) c) n x ↔ x = 0))) ∧
    ((∀ (V : Nat → Int) (c p : Int) (k n x : Nat), 0 < p → 1 ≤ k → k ≤ n →
        (∀ y, k ≤ y → V (y + 1) < V y + c) → c < V k →
        (Estable (pagoPromesa V c p k) n x ↔ x = k)) ∧
      (∀ (m c p : Int) (k n x : Nat), 0 < p → 1 ≤ k → k ≤ n → m < c → c < m * k →
        (Estable (pagoPromesa (proporcional m) c p k) n x ↔ x = k)) ∧
      (∀ (v c p : Int) (k n x : Nat), 0 < p → 1 ≤ k → k ≤ n → 0 < c → c < v →
        (Estable (pagoPromesa (umbral v k) c p k) n x ↔ x = k))) ∧
    ((∀ (V : Nat → Int) (c p : Int) (k : Nat), 0 < c → 1 ≤ k →
        pagoPromesa V c p k (k - 1) true < pagoPromesa V c p k k false) ∧
      (∀ (V : Nat → Int) (c p : Int) (k n x : Nat), 0 < p → 1 ≤ k → k ≤ n →
        (∀ y, k ≤ y → V (y + 1) < V y + c) → V k < c →
        (Estable (pagoPromesa V c p k) n x ↔ x = k - 1))) := by
  have suma : ∀ (m : Int) (y : Nat), proporcional m (y + 1) = proporcional m y + m := by
    intro m y; simp [proporcional, Int.mul_add]
  have cumple : ∀ (V : Nat → Int) (c p : Int) (k n x : Nat), 0 < p → 1 ≤ k → k ≤ n →
      (∀ y, k ≤ y → V (y + 1) < V y + c) → c < V k →
      (Estable (pagoPromesa V c p k) n x ↔ x = k) := by
    intro V c p k n x hp hk hn hV h
    rw [promesa_estable V c p k n x hp hk hn hV (by omega), if_pos h]
  refine ⟨⟨fun m c n x h => ?_, fun m c n hn h => ?_⟩,
    ⟨fun v c k n x h0 h1 h2 h3 => ?_, fun v c k n x h0 h1 h2 h3 => ?_⟩,
    ⟨cumple, fun m c p k n x hp hk hn h1 h2 => ?_, fun v c p k n x hp hk hn h0 h1 => ?_⟩,
    fun V c p k h0 h1 => ?_, fun V c p k n x hp hk hn hV h => ?_⟩
  · simp only [Estable, pagoLibre, suma]
    constructor
    · rintro ⟨-, h1, -⟩
      exact Nat.eq_zero_of_not_pos fun hx => by have := h1 hx; omega
    · rintro rfl
      exact ⟨Nat.zero_le n, fun h => absurd h (Nat.lt_irrefl 0), fun _ => by omega⟩
  · simp only [pagoLibre, Nat.sub_add_cancel hn, proporcional]
    simp; omega
  · simp only [Estable, pagoLibre, umbral]
    constructor
    · rintro ⟨_, a, b⟩
      by_cases hx : 0 < x
      · have := a hx
        split at this <;> split at this <;> omega
      · have hb := b (by omega)
        split at hb <;> split at hb <;> omega
    · rintro (rfl | ⟨rfl, h⟩)
      · refine ⟨h3, fun _ => ?_, fun _ => ?_⟩ <;> split <;> split <;> omega
      · refine ⟨Nat.zero_le n, fun h => absurd h (Nat.lt_irrefl 0), fun _ => ?_⟩
        split <;> split <;> omega
  · simp only [Estable, pagoLibre, umbral]
    constructor
    · rintro ⟨_, a, b⟩
      refine Nat.eq_zero_of_not_pos fun hx => ?_
      have := a hx
      split at this <;> split at this <;> omega
    · rintro rfl
      refine ⟨Nat.zero_le n, fun h => absurd h (Nat.lt_irrefl 0), fun _ => ?_⟩
      split <;> split <;> omega
  · exact cumple _ c p k n x hp hk hn (fun y _ => by rw [suma]; omega) h2
  · refine cumple _ c p k n x hp hk hn (fun y hy => ?_) (by simpa [umbral] using h1)
    simp only [umbral, if_pos hy, if_pos (Nat.le_succ_of_le hy)]; omega
  · simp only [pagoPromesa, Nat.sub_add_cancel h1, Nat.le_refl, if_true]; omega
  · rw [promesa_estable V c p k n x hp hk hn hV (by omega), if_neg (by omega)]

end Estudio58
