import Estudio_v53.TensionEntrePilaresYLimites
import Estudio_v59.ValuesAndFrontier

/-!
# Study v0.60 · Which limits on size do limit it

The same function can be carried out in several ways: with public money, by ordering others to do
it, with debt, or through a body outside the budget. Each way shows in a different measure of
size. A limit (`Topes`) caps some of the measures.

1. **A limit works only if it leaves no way out.** Limits put a ceiling on how many functions fit
   if and only if no measure is left without a cap. Otherwise, as many as one likes fit through
   the measure that was left open, with nothing in the others.
2. **Moving is not shrinking.** The same functions cost people least when each one is carried out
   in the cheapest way. If a State already does that, no limit that makes it change the way, and
   not the functions, lowers what they cost, and it raises it if the new way costs more. A single
   cap does limit them: one on what they cost people in all, whoever pays.
3. **There is no single size.** Any combination of amounts in the measures belongs to some State,
   so one may be the largest in one measure and the smallest in another.
4. **Money and laws.** With a cap on spending and the ceiling on laws of v0.53, the functions
   that fit are at most the sum of the two.
-/

namespace Estudio60

open Estudio59 (Perdidas suma)

/-- For each way of carrying out functions, the cap on its measure, or none. -/
abbrev Topes (w : Nat) := Fin w → Option Nat

/-- How much shows in the measure of the way `j`, if function `i` is carried out in the way `m i`
    and adds `c i j` to the measure of the way `j` when that is the one used. -/
def medida {n w : Nat} (c : Fin n → Fin w → Nat) (m : Fin n → Fin w) (j : Fin w) : Nat :=
  suma fun i => if m i = j then c i j else 0

/-- Every measure that has a cap respects it. -/
def Cabe {n w : Nat} (t : Topes w) (c : Fin n → Fin w → Nat) (m : Fin n → Fin w) : Prop :=
  ∀ j k, t j = some k → medida c m j ≤ k

/-- What the functions cost people in all, whoever pays, if each one is carried out in the way
    `m i`. -/
def costeReal {n w : Nat} (r : Fin n → Fin w → Nat) (m : Fin n → Fin w) : Nat :=
  suma fun i => r i (m i)

private theorem suma_le : ∀ {n : Nat} {x y : Perdidas n}, (∀ i, x i ≤ y i) → suma x ≤ suma y
  | 0,     _, _, _ => Nat.le_refl _
  | _ + 1, _, _, h => Nat.add_le_add (h 0) (suma_le fun i => h i.succ)

private theorem suma_igual : ∀ {n : Nat} {x y : Perdidas n}, (∀ i, x i ≤ y i) →
    suma y = suma x → ∀ i, y i = x i
  | 0,     _, _, _, _ => fun i => i.elim0
  | _ + 1, x, y, h, e => by
    have h0 := h 0
    have hs := suma_le fun i => h i.succ
    simp only [suma] at e
    exact Fin.cases (by omega) (suma_igual (fun i => h i.succ) (by omega))

private theorem suma_mas : ∀ {n : Nat} (x y : Perdidas n),
    suma (fun i => x i + y i) = suma x + suma y
  | 0,     _, _ => rfl
  | _ + 1, x, y => by
    simp only [suma, suma_mas (fun i => x i.succ) fun i => y i.succ]; omega

private theorem suma_cero : ∀ {n : Nat} {x : Perdidas n}, (∀ i, x i = 0) → suma x = 0
  | 0,     _, _ => rfl
  | _ + 1, _, h => by simp [suma, h 0, suma_cero fun i => h i.succ]

private theorem suma_uno : ∀ n : Nat, suma (fun _ : Fin n => 1) = n
  | 0     => rfl
  | n + 1 => by simp only [suma, suma_uno n]; omega

/-- A list with a single amount `a` in the place `k`. -/
private theorem suma_sola : ∀ {n : Nat} (k : Fin n) (a : Nat),
    suma (fun j => if k = j then a else 0) = a
  | 0,     k, _ => k.elim0
  | n + 1, k, a => by
    refine Fin.cases ?_ (fun k => ?_) k
    · simp only [suma, if_true]
      rw [suma_cero fun i => if_neg (Fin.succ_ne_zero i).symm, Nat.add_zero]
    · have := suma_sola k a
      simp only [suma, if_neg (Fin.succ_ne_zero k), Fin.succ_inj, this, Nat.zero_add]

/-- Counting by functions or by measures gives the same. -/
private theorem por_medidas : ∀ {n w : Nat} (c : Fin n → Fin w → Nat) (m : Fin n → Fin w),
    suma (medida c m) = suma fun i => c i (m i)
  | 0,     w, _, _ => suma_cero fun _ => rfl
  | n + 1, w, c, m => by
    have ih := por_medidas (fun i => c i.succ) fun i => m i.succ
    have e : medida c m = fun j => (if m 0 = j then c 0 (m 0) else 0) +
        medida (fun i => c i.succ) (fun i => m i.succ) j := funext fun j => by
      simp only [medida, suma]
      congr 1
      split
      · rename_i h; rw [h]
      · rfl
    rw [e, suma_mas, suma_sola, ih]
    rfl

private theorem caben {n w : Nat} {t : Topes w} {c : Fin n → Fin w → Nat} {m : Fin n → Fin w}
    (ht : ∀ j, t j ≠ none) (hc : ∀ i j, 1 ≤ c i j) (h : Cabe t c m) :
    n ≤ suma fun j => (t j).getD 0 := by
  have a : suma (fun _ : Fin n => 1) ≤ suma fun i => c i (m i) := suma_le fun i => hc i _
  rw [suma_uno, ← por_medidas] at a
  refine Nat.le_trans a (suma_le fun j => ?_)
  cases k : t j with
  | none => exact absurd k (ht j)
  | some k' => exact h j k' k

/-- (1) Some number bounds how many functions fit within the limits, whatever the functions, if
        and only if every measure has a cap. It is enough that each function shows at least one
        unit in the measure of its way. If some measure has no cap, any number of functions fits
        with nothing in the other measures.
    (2) If each function is carried out in a way than which no other is cheaper, any other way of
        carrying out the same functions costs people at least as much, and the same if and only
        if it is as cheap for each of them. If each function costs people at least one unit in
        any way, a cap on what they cost in all bounds how many there are.
    (3) For any amounts there is a State that shows exactly those amounts in the measures.
    (4) If each function that is paid for shows in spending, each one that is ordered shows in
        laws, spending is at most `g`, and the laws stay within the healthy band of v0.53 with
        ceiling `K`, then there are at most `g + K` functions. -/
theorem topes_y_salidas :
    ((∀ {w : Nat} (t : Topes w),
        (∃ N, ∀ {n : Nat} (c : Fin n → Fin w → Nat) (m : Fin n → Fin w),
          (∀ i j, 1 ≤ c i j) → Cabe t c m → n ≤ N) ↔ ∀ j, t j ≠ none) ∧
      (∀ {n w : Nat} (c : Fin n → Fin w → Nat) (j j' : Fin w), j' ≠ j →
        medida c (fun _ => j) j' = 0)) ∧
    ((∀ {n w : Nat} (r : Fin n → Fin w → Nat) (m m' : Fin n → Fin w),
        (∀ i j, r i (m i) ≤ r i j) →
          costeReal r m ≤ costeReal r m' ∧
          (costeReal r m' = costeReal r m ↔ ∀ i, r i (m' i) = r i (m i))) ∧
      (∀ {n w : Nat} (r : Fin n → Fin w → Nat) (m : Fin n → Fin w) (k : Nat),
        (∀ i j, 1 ≤ r i j) → costeReal r m ≤ k → n ≤ k)) ∧
    (∀ {w : Nat} (a : Fin w → Nat), ∃ (c : Fin w → Fin w → Nat) (m : Fin w → Fin w),
      ∀ j, medida c m j = a j) ∧
    (∀ {n : Nat} (c : Fin n → Fin 2 → Nat) (m : Fin n → Fin 2) (suelo g K : Nat),
      (∀ i j, 1 ≤ c i j) → medida c m 0 ≤ g → Estudio53.enCorredorSano suelo (medida c m 1) K →
      n ≤ g + K) := by
  have fuera : ∀ {n w : Nat} (c : Fin n → Fin w → Nat) (j j' : Fin w), j' ≠ j →
      medida c (fun _ => j) j' = 0 := fun c j j' h => suma_cero fun _ => if_neg h.symm
  refine ⟨⟨fun {w} t => ⟨fun ⟨N, hN⟩ j hj => ?_, fun ht => ⟨_, fun c m => caben ht⟩⟩, fuera⟩,
    ⟨fun r m m' hm => ?_, fun {n w} r m k hr hk => ?_⟩, fun a => ⟨fun i _ => a i, id, fun j => ?_⟩,
    fun {n} c m suelo g K hc hg hK => ?_⟩
  · have := hN (n := N + 1) (fun _ _ => 1) (fun _ => j) (fun _ _ => Nat.le_refl 1) fun j' k hk => by
      by_cases c : j' = j
      · rw [c, hj] at hk; cases hk
      · rw [fuera _ _ _ c]; exact Nat.zero_le _
    omega
  · have h : ∀ i, r i (m i) ≤ r i (m' i) := fun i => hm i _
    exact ⟨suma_le h, suma_igual h, fun e => congrArg suma (funext e)⟩
  · have : suma (fun _ : Fin n => 1) ≤ costeReal r m := suma_le fun i => hr i _
    rw [suma_uno] at this
    exact Nat.le_trans this hk
  · have : (fun i => if id i = j then a i else 0) = fun i => if j = i then a j else 0 :=
      funext fun i => by
        by_cases c : i = j
        · subst c; simp
        · simp [c, Ne.symm c]
    rw [medida, this, suma_sola]
  · have a : suma (fun _ : Fin n => 1) ≤ suma fun i => c i (m i) := suma_le fun i => hc i _
    rw [suma_uno, ← por_medidas] at a
    have b : suma (medida c m) = medida c m 0 + (medida c m 1 + 0) := rfl
    have k := hK.2
    simp only [Estudio46.transparenciaEfectiva, decide_eq_true_eq] at k
    omega

end Estudio60
