/-!
# Study v0.58 · Reputation without courts: what fails is the news, not the size

Can strangers keep their deals when nobody can force them? Cheating once gains `g`.
After that, every later partner who has heard about it refuses to deal. There are `n`
later deals, each worth `b`, with partners drawn evenly from `N` people. News reaches at
most `r` of them, so `min r N` have heard. Honesty pays when the average loss
`b * n * min r N / N` exceeds `g`. Multiplying by `N` avoids fractions
(`BastaReputacion`).

1. **Word of mouth has a ceiling.** If the news reaches a fixed number of people, there
   is an exact size from which honesty stops paying.
2. **The obstacle is the news, not the size.** If the news reaches one person in `c`,
   however many there are, the same condition works for every size.
3. **No future, no reputation.** With nothing left to lose, no news is enough.
4. **Groups that answer for their members have no ceiling.** If at each level only a few
   names have to be known, because each group answers for those inside it, any population
   can be covered exactly when future deals are worth more than cheating once.
-/

namespace Estudio58

/-- Reputation is enough: what is lost with the partners who have heard exceeds the gain
    from cheating, after multiplying by the number of people. -/
def BastaReputacion (g b n r N : Nat) : Prop := g * N < b * n * min r N

/-- People covered by nested groups, given how many names must be known at each level. -/
def capacidad : List Nat → Nat
  | []      => 1
  | m :: ms => m * capacidad ms

private theorem algun_nivel : ∀ ms : List Nat, 2 ≤ capacidad ms → ∃ m ∈ ms, 2 ≤ m
  | [], h => absurd h (by decide)
  | m :: ms, h => by
    by_cases hm : 2 ≤ m
    · exact ⟨m, List.mem_cons_self .., hm⟩
    · have : m * capacidad ms ≤ 1 * capacidad ms := Nat.mul_le_mul_right _ (by omega)
      obtain ⟨k, hk, h2⟩ := algun_nivel ms (by simp only [capacidad] at h; omega)
      exact ⟨k, List.mem_cons_of_mem _ hk, h2⟩

private theorem todos_se_enteran (g b n r N : Nat) (hN : 0 < N) (h : N ≤ r) :
    BastaReputacion g b n r N ↔ g < b * n := by
  unfold BastaReputacion
  rw [Nat.min_eq_right h]
  exact Nat.mul_lt_mul_right hN

/-- (1) With a fixed reach `r`, reputation is enough exactly below some size `M`, and it
        always fails from `b * n * r` people on.
    (2) If the news reaches at least one person in `c`, `g * c < b * n` is enough for any
        size. If it reaches everyone, reputation is enough if and only if `g < b * n`.
    (3) Without later deals, reputation is never enough.
    (4) If news reaches at least two people, nested groups in which reputation is enough
        at every level can cover any population if and only if `g < b * n`. -/
theorem reputacion_y_tamano :
    (∀ g b n r : Nat, 0 < g →
      (∃ M, ∀ N, 0 < N → (BastaReputacion g b n r N ↔ N < M)) ∧
      ∀ N, b * n * r ≤ N → ¬ BastaReputacion g b n r N) ∧
    ((∀ g b n r c N : Nat, 0 < N → N ≤ c * min r N → g * c < b * n →
        BastaReputacion g b n r N) ∧
      (∀ g b n r N : Nat, 0 < N → N ≤ r → (BastaReputacion g b n r N ↔ g < b * n))) ∧
    (∀ g b r N : Nat, ¬ BastaReputacion g b 0 r N) ∧
    (∀ g b n r : Nat, 2 ≤ r →
      ((∀ N, ∃ niveles, N ≤ capacidad niveles ∧
        ∀ m ∈ niveles, BastaReputacion g b n r m) ↔ g < b * n)) := by
  refine ⟨fun g b n r hg => ⟨?_, fun N hN h => ?_⟩,
    ⟨fun g b n r c N hN hc h => ?_, todos_se_enteran⟩, fun g b r N h => ?_,
    fun g b n r hr => ⟨fun h => ?_, fun h N => ⟨List.replicate N 2, ?_, fun m hm => ?_⟩⟩⟩
  · by_cases hb : g < b * n
    · refine ⟨max (r + 1) ((b * n * r + g - 1) / g), fun N hN => ?_⟩
      by_cases hr : N ≤ r
      · rw [todos_se_enteran g b n r N hN hr]
        exact ⟨fun _ => by omega, fun _ => hb⟩
      · have e : (N + 1) * g = g * N + g := by rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm]
        have hd : N + 1 ≤ (b * n * r + g - 1) / g ↔ g * N < b * n * r := by
          rw [Nat.le_div_iff_mul_le hg, e]; omega
        unfold BastaReputacion
        rw [Nat.min_eq_left (by omega)]
        omega
    · refine ⟨0, fun N _ => ⟨fun h => absurd h ?_, fun h => absurd h (Nat.not_lt_zero N)⟩⟩
      exact Nat.not_lt.mpr (Nat.mul_le_mul (Nat.not_lt.mp hb) (Nat.min_le_right r N))
  · have h1 : N ≤ g * N := Nat.le_mul_of_pos_left N hg
    have h2 : b * n * min r N ≤ b * n * r := Nat.mul_le_mul_left _ (Nat.min_le_left r N)
    unfold BastaReputacion at h; omega
  · have hr : 0 < min r N := Nat.pos_of_ne_zero fun h0 => by rw [h0] at hc; omega
    calc g * N ≤ g * (c * min r N) := Nat.mul_le_mul_left g hc
      _ = g * c * min r N := (Nat.mul_assoc ..).symm
      _ < b * n * min r N := Nat.mul_lt_mul_of_pos_right h hr
  · simp [BastaReputacion] at h
  · obtain ⟨ms, h2, hms⟩ := h 2
    obtain ⟨m, hm, hm2⟩ := algun_nivel ms h2
    have h3 : b * n * min r m ≤ b * n * m := Nat.mul_le_mul_left _ (Nat.min_le_right r m)
    have h4 : g * m < b * n * m := Nat.lt_of_lt_of_le (hms m hm) h3
    exact Nat.lt_of_mul_lt_mul_right h4
  · have e : ∀ k, capacidad (List.replicate k 2) = 2 ^ k := by
      intro k
      induction k with
      | zero => rfl
      | succ k ih => rw [List.replicate_succ, capacidad, ih, Nat.pow_succ, Nat.mul_comm]
    rw [e]
    exact Nat.le_of_lt Nat.lt_two_pow_self
  · rw [List.eq_of_mem_replicate hm]
    exact (todos_se_enteran g b n r 2 (by decide) hr).mpr h

end Estudio58
