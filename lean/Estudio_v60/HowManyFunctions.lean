import Estudio_v59.ValuesAndFrontier

/-!
# Study v0.60 · How many functions a State may have

A State is described by which of `n` possible functions it carries out. Each function relieves
some people who would otherwise be left uncovered (`alivia`), and forces some people who harm
nobody to pay for it (`carga`). Fewer uncovered and fewer forced is better. A number of functions
is ruled out when every State with that number of functions is: there is another one at least as
good in both things and better in one.

1. **Only the two ends.** If the functions do not depend on one another, a number is ruled out
   if and only if it leaves out some function that relieves somebody and forces nobody, or makes
   room for one that forces somebody and relieves nobody. No number in between is.
2. **Which ones, not how many.** A State that carries out one function and leaves out a better
   one is ruled out by another with the same number of functions.
3. **The burden is different.** A middle burden, measured by how many are forced to pay, can be
   ruled out while a smaller and a larger one are not: it goes to the wrong function.
4. **If functions depend on one another, anything is possible.** If two functions only relieve
   people when both are carried out, having one is ruled out, and having none or both is not. And
   for any set of numbers there is a society in which exactly those are not ruled out. There only
   the facts can decide.
-/

namespace Estudio60

open Estudio59 (Perdidas NoPeor Descartada suma par)

/-- A function of the State: how many people it relieves, and how many it forces to pay. -/
structure Funcion where
  alivia : Nat
  carga  : Nat
  deriving DecidableEq, Repr

/-- Which of the `n` functions a State carries out. -/
abbrev Eleccion (n : Nat) := Fin n → Bool

/-- How many functions it carries out. -/
def cuantas {n : Nat} (e : Eleccion n) : Nat := suma fun i => if e i then 1 else 0

/-- What a State loses if its functions do not depend on one another: people left without the
    functions it does not carry out, and people forced by those it does. -/
def porSeparado {n : Nat} (f : Fin n → Funcion) (e : Eleccion n) : Perdidas 2 :=
  par (suma fun i => if e i then 0 else (f i).alivia) (suma fun i => if e i then (f i).carga else 0)

/-- Every State with `k` functions is ruled out by some other. -/
def NumeroDescartado {n m : Nat} (P : Eleccion n → Perdidas m) (k : Nat) : Prop :=
  ∀ e, cuantas e = k → Descartada (fun x => ∃ e', x = P e') (P e)

/-- Two functions that only relieve people if both are carried out, and force one person each. -/
def soloJuntas (e : Eleccion 2) : Perdidas 2 := par (if e 0 && e 1 then 0 else 5) (cuantas e)

/-- Functions that relieve somebody and force nobody. -/
def gratuitas {n : Nat} (f : Fin n → Funcion) : Nat :=
  suma fun i => if 0 < (f i).alivia ∧ (f i).carga = 0 then 1 else 0

/-- Functions that force somebody and relieve nobody. -/
def inutiles {n : Nat} (f : Fin n → Funcion) : Nat :=
  suma fun i => if (f i).alivia = 0 ∧ 0 < (f i).carga then 1 else 0

private theorem noPeor_dos {x y : Perdidas 2} : NoPeor x y ↔ x 0 ≤ y 0 ∧ x 1 ≤ y 1 :=
  ⟨fun h => ⟨h 0, h 1⟩, fun ⟨a, b⟩ i => match i with | 0 => a | 1 => b⟩

private theorem par_dos (a b : Nat) : par a b 0 = a ∧ par a b 1 = b := ⟨rfl, rfl⟩

private theorem suma_le : ∀ {n : Nat} {x y : Perdidas n}, (∀ i, x i ≤ y i) → suma x ≤ suma y
  | 0,     _, _, _ => Nat.le_refl _
  | _ + 1, _, _, h => Nat.add_le_add (h 0) (suma_le fun i => h i.succ)

private theorem suma_mas : ∀ {n : Nat} (u v : Nat) (x y : Perdidas n),
    suma (fun i => u * x i + v * y i) = u * suma x + v * suma y
  | 0,     _, _, _, _ => rfl
  | _ + 1, u, v, x, y => by
    simp only [suma, suma_mas u v (fun i => x i.succ) fun i => y i.succ, Nat.mul_add]; omega

private theorem suma_uno : ∀ n : Nat, suma (fun _ : Fin n => 1) = n
  | 0     => rfl
  | n + 1 => by simp only [suma, suma_uno n]; omega

/-- Two lists that only differ in one place. -/
private theorem suma_cambia : ∀ {n : Nat} {x y : Perdidas n} (i : Fin n),
    (∀ j, j ≠ i → y j = x j) → suma y + x i = suma x + y i
  | 0,     _, _, i, _ => i.elim0
  | n + 1, x, y, i, h => by
    rcases i with ⟨_ | i, hi⟩
    · have : (fun j : Fin n => y j.succ) = fun j => x j.succ :=
        funext fun j => h j.succ (Fin.succ_ne_zero j)
      simp only [suma, this]
      show y 0 + _ + x 0 = x 0 + _ + y 0
      omega
    · have ih := suma_cambia (x := fun j => x j.succ) (y := fun j => y j.succ)
        ⟨i, Nat.lt_of_succ_lt_succ hi⟩ fun j hj => h j.succ fun c => hj (by
          apply Fin.ext; have := congrArg Fin.val c; simpa using this)
      have h0 := h 0 (by intro c; have := congrArg Fin.val c; simp at this)
      simp only [suma, h0]
      simp only [Fin.succ_mk] at ih
      omega

private theorem termino_le {n : Nat} (x : Perdidas n) (i : Fin n) : x i ≤ suma x := by
  have := suma_cambia (x := x) (y := fun j => if j = i then 0 else x j) i fun j hj => by simp [hj]
  simp at this; omega

/-- The same State, with function `i` done or not as `b` says. -/
private def con {n : Nat} (e : Eleccion n) (i : Fin n) (b : Bool) : Eleccion n :=
  fun j => if j = i then b else e j

private theorem cambia {n : Nat} (f : Fin n → Funcion) (e : Eleccion n) (i : Fin n) :
    (e i = false → cuantas (con e i true) = cuantas e + 1 ∧
      porSeparado f (con e i true) 0 + (f i).alivia = porSeparado f e 0 ∧
      porSeparado f (con e i true) 1 = porSeparado f e 1 + (f i).carga) ∧
    (e i = true → cuantas (con e i false) + 1 = cuantas e ∧
      porSeparado f (con e i false) 0 = porSeparado f e 0 + (f i).alivia ∧
      porSeparado f (con e i false) 1 + (f i).carga = porSeparado f e 1) := by
  have h : ∀ (b : Bool) (g : Fin n → Bool → Nat),
      suma (fun j => g j (con e i b j)) + g i (e i) = suma (fun j => g j (e j)) + g i b := by
    intro b g
    have := suma_cambia (x := fun j => g j (e j)) (y := fun j => g j (con e i b j)) i
      fun j hj => by simp [con, hj]
    simpa [con] using this
  constructor <;> intro hi
  all_goals
    have h1 := h (!e i) fun _ b => if b then 1 else 0
    have h2 := h (!e i) fun j b => if b then 0 else (f j).alivia
    have h3 := h (!e i) fun j b => if b then (f j).carga else 0
    simp [hi] at h1 h2 h3
    refine ⟨?_, ?_, ?_⟩ <;> simp only [cuantas, porSeparado, par] <;> omega

/-- Whoever gives each person relieved the weight `u`, and each person forced the weight `v`,
    finds nothing to change function by function. -/
private def Umbral {n : Nat} (f : Fin n → Funcion) (u v : Nat) (e : Eleccion n) : Prop :=
  0 < u ∧ 0 < v ∧ ∀ i, (e i = true → v * (f i).carga ≤ u * (f i).alivia) ∧
    (e i = false → u * (f i).alivia ≤ v * (f i).carga)

private theorem umbral_defendible {n : Nat} {f : Fin n → Funcion} {u v : Nat} {e : Eleccion n}
    (h : Umbral f u v e) :
    ¬ Descartada (fun x => ∃ e', x = porSeparado f e') (porSeparado f e) := by
  rintro ⟨_, ⟨e', rfl⟩, h1, h2⟩
  rw [noPeor_dos] at h1 h2
  obtain ⟨hu, hv, h⟩ := h
  have k : u * porSeparado f e 0 + v * porSeparado f e 1 ≤
      u * porSeparado f e' 0 + v * porSeparado f e' 1 := by
    simp only [porSeparado, par, ← suma_mas]
    refine suma_le fun i => ?_
    have := h i
    cases hi : e i <;> cases hi' : e' i <;> simp [hi] at this ⊢ <;> exact this
  have a := Nat.mul_le_mul_left u h1.1
  have b := Nat.mul_le_mul_left v h1.2
  by_cases c : porSeparado f e 0 ≤ porSeparado f e' 0
  · have := Nat.mul_lt_mul_of_pos_left (Nat.lt_of_not_le fun d => h2 ⟨c, d⟩) hv
    omega
  · have := Nat.mul_lt_mul_of_pos_left (Nat.lt_of_not_le c) hu
    omega

private theorem la_mejor : ∀ {n : Nat} (f : Fin n → Funcion) (Q : Fin n → Prop),
    (∀ i, Q i → 0 < (f i).carga) → (∃ i, Q i) →
    ∃ i, Q i ∧ ∀ j, Q j → (f i).carga * (f j).alivia ≤ (f i).alivia * (f j).carga
  | 0,     _, _, _, ⟨i, _⟩ => i.elim0
  | n + 1, f, Q, hQ, ⟨i0, hi0⟩ => by
    by_cases k : ∃ j : Fin n, Q j.succ
    · obtain ⟨i, hi, hm⟩ := la_mejor (fun j => f j.succ) (fun j => Q j.succ) (fun j => hQ j.succ) k
      by_cases h0 : Q 0 ∧ (f i.succ).alivia * (f 0).carga ≤ (f i.succ).carga * (f 0).alivia
      · refine ⟨0, h0.1, fun j => Fin.cases (fun _ => by rw [Nat.mul_comm]; exact Nat.le_refl _)
          (fun j hj => ?_) j⟩
        have h1 := hm j hj
        refine Nat.le_of_mul_le_mul_left (c := (f i.succ).carga) ?_ (hQ _ hi)
        calc (f i.succ).carga * ((f 0).carga * (f j.succ).alivia)
            = (f 0).carga * ((f i.succ).carga * (f j.succ).alivia) := Nat.mul_left_comm ..
          _ ≤ (f 0).carga * ((f i.succ).alivia * (f j.succ).carga) := Nat.mul_le_mul_left _ h1
          _ = (f i.succ).alivia * (f 0).carga * (f j.succ).carga := by
              rw [← Nat.mul_assoc, Nat.mul_comm (f 0).carga]
          _ ≤ (f i.succ).carga * (f 0).alivia * (f j.succ).carga := Nat.mul_le_mul_right _ h0.2
          _ = (f i.succ).carga * ((f 0).alivia * (f j.succ).carga) := Nat.mul_assoc ..
      · refine ⟨i.succ, hi, fun j => Fin.cases (fun hj => ?_) (fun j hj => hm j hj) j⟩
        exact Nat.le_of_lt (Nat.lt_of_not_le fun c => h0 ⟨hj, c⟩)
    · refine ⟨0, ?_, fun j => Fin.cases (fun _ => by rw [Nat.mul_comm]; exact Nat.le_refl _)
        (fun j hj => absurd ⟨j, hj⟩ k) j⟩
      revert hi0
      exact Fin.cases id (fun j hj => absurd ⟨j, hj⟩ k) i0

private theorem hay_umbral {n : Nat} (f : Fin n → Funcion) : ∀ d : Nat,
    gratuitas f + d + inutiles f ≤ n →
    ∃ e u v, cuantas e = gratuitas f + d ∧ Umbral f u v e
  | 0, _ => by
    refine ⟨fun i => decide (0 < (f i).alivia ∧ (f i).carga = 0), 1,
      1 + suma fun i => (f i).alivia, by simp [cuantas, gratuitas], Nat.one_pos, by omega,
      fun i => ⟨fun hi => ?_, fun hi => ?_⟩⟩
    · have := (of_decide_eq_true hi).2
      rw [this]; exact Nat.zero_le _
    · have h1 := of_decide_eq_false hi
      have h2 := termino_le (fun i => (f i).alivia) i
      rcases Nat.eq_zero_or_pos (f i).carga with c | c
      · have : (f i).alivia = 0 := Nat.eq_zero_of_not_pos fun a => h1 ⟨a, c⟩
        rw [this]; exact Nat.zero_le _
      · have := Nat.le_mul_of_pos_right (1 + suma fun i => (f i).alivia) c
        simp only at h2; omega
  | d + 1, hd => by
    obtain ⟨e, u, v, he, hu, hv, h⟩ := hay_umbral f d (by omega)
    let Q : Fin n → Prop := fun i => e i = false ∧ ¬ ((f i).alivia = 0 ∧ 0 < (f i).carga)
    have hay : ∃ i, Q i := Classical.byContradiction fun k => by
      have : suma (fun _ : Fin n => 1) ≤ suma fun i => 1 * (if e i then 1 else 0) +
          1 * (if (f i).alivia = 0 ∧ 0 < (f i).carga then 1 else 0) := suma_le fun i => by
        cases hi : e i
        · have : (f i).alivia = 0 ∧ 0 < (f i).carga :=
            Classical.byContradiction fun c => k ⟨i, hi, c⟩
          simp [this]
        · simp
      rw [suma_uno, suma_mas] at this
      simp only [cuantas, inutiles] at he hd this
      omega
    have sumar : ∀ i, e i = false → cuantas (con e i true) = gratuitas f + (d + 1) := fun i hi => by
      rw [((cambia f e i).1 hi).1, he]; omega
    by_cases hn : ∃ i, e i = false ∧ (f i).alivia = 0 ∧ (f i).carga = 0
    · obtain ⟨i, hi, h1, h2⟩ := hn
      refine ⟨con e i true, u, v, sumar i hi, hu, hv, fun j => ?_⟩
      by_cases c : j = i
      · subst c; simp [con, h1, h2]
      · simpa [con, c] using h j
    · have pos : ∀ i, Q i → 0 < (f i).alivia ∧ 0 < (f i).carga := fun i ⟨h1, h2⟩ => by
        have h3 := (h i).2 h1
        have ha : 0 < (f i).alivia := Nat.pos_of_ne_zero fun c =>
          hn ⟨i, h1, c, Nat.eq_zero_of_not_pos fun c' => h2 ⟨c, c'⟩⟩
        refine ⟨ha, Nat.pos_of_ne_zero fun c => ?_⟩
        rw [c, Nat.mul_zero] at h3
        exact Nat.lt_irrefl 0 (Nat.lt_of_lt_of_le (Nat.mul_pos hu ha) h3)
      obtain ⟨i, hi, hm⟩ := la_mejor f Q (fun i hi => (pos i hi).2) hay
      refine ⟨con e i true, (f i).carga, (f i).alivia, sumar i hi.1, (pos i hi).2, (pos i hi).1,
        fun j => ?_⟩
      by_cases c : j = i
      · subst c; simp [con, Nat.mul_comm]
      · simp only [con, c, if_false]
        refine ⟨fun hj => ?_, fun hj => ?_⟩
        · have h1 := (h j).1 hj
          have h2 := (h i).2 hi.1
          refine Nat.le_of_mul_le_mul_left (c := u) ?_ hu
          calc u * ((f i).alivia * (f j).carga)
              = u * (f i).alivia * (f j).carga := (Nat.mul_assoc ..).symm
            _ ≤ v * (f i).carga * (f j).carga := Nat.mul_le_mul_right _ h2
            _ = (f i).carga * (v * (f j).carga) := by rw [Nat.mul_comm v, Nat.mul_assoc]
            _ ≤ (f i).carga * (u * (f j).alivia) := Nat.mul_le_mul_left _ h1
            _ = u * ((f i).carga * (f j).alivia) := Nat.mul_left_comm ..
        · by_cases c' : (f j).alivia = 0 ∧ 0 < (f j).carga
          · rw [c'.1]; exact Nat.zero_le _
          · exact hm j ⟨hj, c'⟩

private theorem solo_los_extremos {n : Nat} (f : Fin n → Funcion) (k : Nat) :
    ¬ NumeroDescartado (porSeparado f) k ↔ gratuitas f ≤ k ∧ k + inutiles f ≤ n := by
  constructor
  · intro h
    obtain ⟨e, he, hd⟩ : ∃ e, cuantas e = k ∧
        ¬ Descartada (fun x => ∃ e', x = porSeparado f e') (porSeparado f e) :=
      Classical.byContradiction fun c => h fun e he => Classical.byContradiction fun c' =>
        c ⟨e, he, c'⟩
    have h1 : ∀ i, 0 < (f i).alivia ∧ (f i).carga = 0 → e i = true := fun i ⟨a, b⟩ =>
      Classical.byContradiction fun c => hd ⟨_, ⟨con e i true, rfl⟩, by
        have := (cambia f e i).1 (by simpa using c)
        rw [noPeor_dos, noPeor_dos]; omega⟩
    have h2 : ∀ i, (f i).alivia = 0 ∧ 0 < (f i).carga → e i = false := fun i ⟨a, b⟩ =>
      Classical.byContradiction fun c => hd ⟨_, ⟨con e i false, rfl⟩, by
        have := (cambia f e i).2 (by simpa using c)
        rw [noPeor_dos, noPeor_dos]; omega⟩
    constructor
    · rw [← he]
      refine suma_le fun i => ?_
      split
      · simp [h1 i ‹_›]
      · exact Nat.zero_le _
    · have : suma (fun i => 1 * (if e i then 1 else 0) +
          1 * (if (f i).alivia = 0 ∧ 0 < (f i).carga then 1 else 0)) ≤ suma fun _ : Fin n => 1 :=
        suma_le fun i => by
          by_cases c : (f i).alivia = 0 ∧ 0 < (f i).carga
          · simp [h2 i c, c]
          · simp only [c, if_false]; split <;> omega
      rw [suma_uno, suma_mas] at this
      simp only [cuantas] at he
      simp only [inutiles]; omega
  · rintro ⟨h1, h2⟩ h
    obtain ⟨e, u, v, he, hU⟩ := hay_umbral f (k - gratuitas f) (by omega)
    exact umbral_defendible hU (h e (by omega))

private theorem cuantas_le {n : Nat} (e : Eleccion n) : cuantas e ≤ n := by
  have : cuantas e ≤ suma fun _ : Fin n => 1 := suma_le fun i => by split <;> omega
  rwa [suma_uno] at this

private theorem hay_cuantas : ∀ {n k : Nat}, k ≤ n → ∃ e : Eleccion n, cuantas e = k
  | n, 0, _ => ⟨fun _ => false, by
      have := suma_mas 0 0 (fun _ : Fin n => 0) fun _ => 0
      simpa [cuantas] using this⟩
  | n + 1, k + 1, h => by
    obtain ⟨e, he⟩ := hay_cuantas (Nat.le_of_succ_le_succ h)
    exact ⟨fun i => Fin.cases true e i, by
      show 1 + cuantas e = k + 1
      omega⟩

private theorem juntas (e : Eleccion 2) : soloJuntas e 0 = (if e 0 && e 1 then 0 else 5) ∧
    soloJuntas e 1 = (if e 0 then 1 else 0) + (if e 1 then 1 else 0) := ⟨rfl, rfl⟩

/-- (1) If the functions do not depend on one another, a number `k` of functions is not ruled
        out if and only if it reaches those that relieve somebody and force nobody, and leaves
        out at least as many as force somebody and relieve nobody.
    (2) If a State carries out one function and not another that relieves at least as many and
        forces no more, with some advantage, a State with the same number of functions rules it
        out.
    (3) There are two functions for which forcing 3 people is ruled out, and forcing 1 or 4 is
        not.
    (4) With two functions that only relieve people together, the number 1 is ruled out, and 0 and
        2 are not. If functions may depend on one another in any way, then for any set of numbers
        with some `k ≤ n` in it there is a society in which the ones not ruled out are exactly
        those. -/
theorem cuantas_funciones :
    (∀ {n : Nat} (f : Fin n → Funcion) (k : Nat),
      ¬ NumeroDescartado (porSeparado f) k ↔ gratuitas f ≤ k ∧ k + inutiles f ≤ n) ∧
    (∀ {n : Nat} (f : Fin n → Funcion) (e : Eleccion n) (i j : Fin n),
      e i = true → e j = false → (f i).alivia ≤ (f j).alivia → (f j).carga ≤ (f i).carga →
      ((f i).alivia < (f j).alivia ∨ (f j).carga < (f i).carga) →
      ∃ e', cuantas e' = cuantas e ∧ NoPeor (porSeparado f e') (porSeparado f e) ∧
        ¬ NoPeor (porSeparado f e) (porSeparado f e')) ∧
    (∃ f : Fin 2 → Funcion,
      (∀ e, porSeparado f e 1 = 3 →
        Descartada (fun x => ∃ e', x = porSeparado f e') (porSeparado f e)) ∧
      ∀ g ∈ [1, 4], ∃ e, porSeparado f e 1 = g ∧
        ¬ Descartada (fun x => ∃ e', x = porSeparado f e') (porSeparado f e)) ∧
    ((¬ NumeroDescartado soloJuntas 0 ∧ NumeroDescartado soloJuntas 1 ∧
        ¬ NumeroDescartado soloJuntas 2) ∧
      (∀ (n : Nat) (A : Nat → Bool), (∃ k, k ≤ n ∧ A k = true) →
        ∃ P : Eleccion n → Perdidas 2, ∀ k, k ≤ n → (¬ NumeroDescartado P k ↔ A k = true))) := by
  refine ⟨solo_los_extremos, fun f e i j hi hj h1 h2 h3 => ?_, ?_, ⟨?_, ?_, ?_⟩,
    fun n A ⟨k0, hk0, hA⟩ => ?_⟩
  · have a := (cambia f e i).2 hi
    have hj' : con e i false j = false := by
      by_cases c : j = i <;> simp [con, c, hj]
    have b := (cambia f (con e i false) j).1 hj'
    exact ⟨con (con e i false) j true, by omega, by rw [noPeor_dos]; omega,
      by rw [noPeor_dos]; omega⟩
  · let f : Fin 2 → Funcion := fun i => if i = 0 then ⟨1, 3⟩ else ⟨2, 1⟩
    have dos : ∀ e : Eleccion 2,
        porSeparado f e 0 = (if e 0 then 0 else 1) + (if e 1 then 0 else 2) ∧
        porSeparado f e 1 = (if e 0 then 3 else 0) + (if e 1 then 1 else 0) := fun _ => ⟨rfl, rfl⟩
    refine ⟨f, fun e he => ⟨_, ⟨fun i => i = 1, rfl⟩, ?_⟩, fun g hg => ?_⟩
    · have a := dos e
      have b := dos fun i => i = 1
      simp at b
      rw [noPeor_dos, noPeor_dos]
      cases h0 : e 0 <;> cases h1 : e 1 <;> simp [h0, h1] at a <;> omega
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hg
      rcases hg with rfl | rfl
      · refine ⟨fun i => i = 1, by simp [dos], ?_⟩
        rintro ⟨_, ⟨e', rfl⟩, h1, h2⟩
        have a := dos e'
        have b := dos fun i => i = 1
        simp at b
        rw [noPeor_dos] at h1 h2
        cases h0 : e' 0 <;> cases h1' : e' 1 <;> simp [h0, h1'] at a <;> omega
      · refine ⟨fun _ => true, by simp [dos], ?_⟩
        rintro ⟨_, ⟨e', rfl⟩, h1, h2⟩
        have a := dos e'
        have b := dos fun _ => true
        simp at b
        rw [noPeor_dos] at h1 h2
        cases h0 : e' 0 <;> cases h1' : e' 1 <;> simp [h0, h1'] at a <;> omega
  · intro h
    obtain ⟨_, ⟨e', rfl⟩, h1, h2⟩ := h (fun _ => false) rfl
    have a := juntas e'
    have b := juntas fun _ => false
    simp at b
    rw [noPeor_dos] at h1 h2
    cases h0 : e' 0 <;> cases h1' : e' 1 <;> simp [h0, h1'] at a <;> omega
  · intro e he
    refine ⟨_, ⟨fun _ => false, rfl⟩, ?_⟩
    have a := juntas e
    have b := juntas fun _ => false
    have c : cuantas e = (if e 0 then 1 else 0) + (if e 1 then 1 else 0) := rfl
    simp at b
    rw [noPeor_dos, noPeor_dos]
    cases h0 : e 0 <;> cases h1 : e 1 <;> simp [h0, h1] at a c <;> omega
  · intro h
    obtain ⟨_, ⟨e', rfl⟩, h1, h2⟩ := h (fun _ => true) rfl
    have a := juntas e'
    have b := juntas fun _ => true
    simp at b
    rw [noPeor_dos] at h1 h2
    cases h0 : e' 0 <;> cases h1' : e' 1 <;> simp [h0, h1'] at a <;> omega
  · refine ⟨fun e => if A (cuantas e) then par (n - cuantas e) (cuantas e)
      else par (n + 1) (n + 1), fun k hk => ⟨fun h => ?_, fun h c => ?_⟩⟩
    · refine Classical.byContradiction fun c => h fun e he => ?_
      obtain ⟨e0, he0⟩ := hay_cuantas hk0
      refine ⟨_, ⟨e0, rfl⟩, ?_⟩
      rw [noPeor_dos, noPeor_dos]
      simp only [he0, hA, he, c, if_true, par_dos]
      simp only [Bool.false_eq_true, if_false, par_dos]; omega
    · obtain ⟨e, he⟩ := hay_cuantas hk
      obtain ⟨_, ⟨e', rfl⟩, h1, h2⟩ := c e he
      rw [noPeor_dos] at h1 h2
      have := cuantas_le e'
      simp only [he, h, if_true, par_dos] at h1 h2
      split at h1 <;> simp only [*, if_true, if_false, par_dos] at h1 h2 <;> omega

end Estudio60
