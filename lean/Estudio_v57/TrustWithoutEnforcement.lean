import Estudio_v24.Dependencia

/-!
# Study v0.57 · Trusting when some people reciprocate without being bound to

`Estudio_v24` assumes that whoever is trusted gives back only what can be
demanded. Then, without a prior promise, whoever trusts always loses. Lost
wallets and trust games contradict that assumption as a general rule: many people
give something back although nobody can demand it. This module drops the
assumption and lets each person give back their own amount `r`.

1. **The case of v0.24.** If nobody gives anything back, every act of trust loses
   what was advanced, and so does the whole.
2. **Trust can pay without a promise.** Over a group, trusting pays if and only if
   what comes back exceeds what was advanced, even if some give nothing back. A
   prior promise is therefore not necessary for trust to pay overall.
3. **What the promise still adds.** Overall gain does not protect each case: it is
   compatible with losing against some people. With the accepted promise of v0.24,
   which exists if and only if `x + 1 < v`, every single act of trust pays and the
   recipient gains too. The promise turns an average into a guarantee.
-/

namespace Estudio57

/-- Net result of advancing `x` to each person of a group in which each gives back
    their own amount. -/
def saldo (x : Int) (devuelto : List Int) : Int :=
  (devuelto.map fun r => r - x).sum

private theorem saldo_eq (x : Int) (rs : List Int) :
    saldo x rs = rs.sum - rs.length * x := by
  induction rs with
  | nil => simp [saldo]
  | cons r rs ih =>
    have e : saldo x (r :: rs) = (r - x) + saldo x rs := by simp [saldo]
    rw [e, ih, List.sum_cons, List.length_cons, Int.natCast_add, Int.add_mul]
    omega

/-- (1) If nobody gives anything back, each act of trust loses and so does any
        nonempty group (the case assumed in v0.24).
    (2) Trusting a group pays if and only if what comes back exceeds what was
        advanced; whenever it pays, someone gives back more than they received in
        advance, and it can pay although someone gives nothing back.
    (3) No act of trust loses if and only if everyone gives back at least `x`. If
        `x + 1 < v`, the accepted promise of v0.24 achieves more: some amount makes
        every act of trust pay, whatever the size of the group, and leaves a gain to
        each recipient. -/
theorem confiar_sin_promesa :
    (∀ (x : Int) (rs : List Int), 0 < x → (∀ r ∈ rs, r = 0) →
      (∀ r ∈ rs, r - x < 0) ∧ (rs ≠ [] → saldo x rs < 0)) ∧
    ((∀ (x : Int) (rs : List Int), 0 < saldo x rs ↔ rs.length * x < rs.sum) ∧
      (∀ (x : Int) (rs : List Int), 0 < saldo x rs → ∃ r ∈ rs, x < r) ∧
      (∃ (x : Int) (rs : List Int), 0 < x ∧ (0 : Int) ∈ rs ∧ 0 < saldo x rs)) ∧
    ((∀ (x : Int) (rs : List Int), (∀ r ∈ rs, 0 ≤ r - x) ↔ ∀ r ∈ rs, x ≤ r) ∧
      (∀ x v : Int, 0 < x → 0 < v → x + 1 < v →
        ∃ p, 0 < v - p ∧ Estudio24.pactado p (Estudio24.acepta p v) = p ∧
          ∀ n : Nat, n ≠ 0 →
            (∀ r ∈ List.replicate n p, 0 < r - x) ∧ 0 < saldo x (List.replicate n p))) := by
  have suma_cero : ∀ rs : List Int, (∀ r ∈ rs, r = 0) → rs.sum = 0 := by
    intro rs h
    induction rs with
    | nil => rfl
    | cons r rs ih =>
      rw [List.sum_cons, h r (List.mem_cons_self ..),
        ih fun s hs => h s (List.mem_cons_of_mem _ hs)]
      rfl
  have alguien : ∀ (x : Int) (rs : List Int), 0 < saldo x rs → ∃ r ∈ rs, x < r := by
    intro x rs
    induction rs with
    | nil => intro h; simp [saldo] at h
    | cons r rs ih =>
      intro h
      have e : saldo x (r :: rs) = (r - x) + saldo x rs := by simp [saldo]
      rw [e] at h
      by_cases hr : x < r
      · exact ⟨r, List.mem_cons_self .., hr⟩
      · obtain ⟨s, hs, hx⟩ := ih (by omega)
        exact ⟨s, List.mem_cons_of_mem _ hs, hx⟩
  refine ⟨fun x rs hx h => ⟨fun r hr => by rw [h r hr]; omega, fun hne => ?_⟩,
    ⟨fun x rs => by rw [saldo_eq]; omega, alguien, ⟨2, [6, 6, 0, 0, 0], by decide⟩⟩,
    ⟨fun x rs => ⟨fun h r hr => by have := h r hr; omega, fun h r hr => by have := h r hr; omega⟩,
      fun x v hx hv hxv => ?_⟩⟩
  · rw [saldo_eq, suma_cero rs h]
    have hl : (0 : Int) < rs.length := by
      have := List.length_pos_iff.mpr hne
      omega
    have := Int.mul_pos hl hx
    omega
  · obtain ⟨p, hxp, hpv, hp⟩ := (Estudio24.el_deber_va_antes x v hx hv).2.2.1.mpr hxv
    refine ⟨p, by omega, hp, fun n hn => ⟨fun r hr => ?_, ?_⟩⟩
    · rw [List.eq_of_mem_replicate hr]
      omega
    · have hs : ∀ m : Nat, saldo x (List.replicate m p) = m * (p - x) := by
        intro m
        induction m with
        | zero => simp [saldo]
        | succ m ih =>
          have e : saldo x (List.replicate (m + 1) p) =
            (p - x) + saldo x (List.replicate m p) := by simp [saldo, List.replicate_succ]
          rw [e, ih, Int.natCast_add, Int.add_mul]
          omega
      rw [hs]
      exact Int.mul_pos (by omega) (by omega)

end Estudio57
