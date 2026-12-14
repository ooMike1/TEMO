import Estudio_v59.ValuesAndFrontier

/-!
# Study v0.59 · Paying for what everyone enjoys when nobody knows what it is worth to each

Common protection is worth much to some (`H`) and little to others (`L`), and only each one
knows which. A rule (`Regla`) asks everyone and decides who enjoys it and what each one
pays. It may be as clever as one likes, and may even pay some people. Four things are
wanted from it:

- whoever says that it is worth little to them still enjoys it (`SigueDisfrutando`),
  because nobody can be left out and no single answer decides whether it exists;
- nobody gains by lying (`MentirNoConviene`);
- nobody pays more than it is worth to them (`NadiePierde`);
- the cost is covered.

1. **The four do not fit together** if the cost exceeds what everyone would pay at the
   lowest value. With the first two, each person pays the same whatever they say.
2. **Each of them is a way out.** Giving up any one leaves room for a rule with the other
   three: leaving out whoever does not pay, or letting it depend on each one; trusting what
   each one says; making some pay more than it is worth to them; or spending less.
3. **Conscience is a source.** Each person who tells the truth even when lying pays raises
   what can be collected from `L` to at most `H`.
4. **Exemptions.** If whoever objects pays a substitute instead of the fee, nobody gains by
   lying if and only if the substitute costs the same as the fee.
5. **If the values were known**, the cost could be shared without anyone paying more than it
   is worth to them, whenever it is worth its cost to all of them together.
-/

namespace Estudio59

/-- What the protection is worth to someone for whom it is worth much (`true`) or little. -/
def valora (L H : Int) (b : Bool) : Int := if b then H else L

/-- A rule that decides, from what everyone says, who enjoys the protection and what each
    one pays. -/
structure Regla (n : Nat) where
  disfruta : (Fin n → Bool) → Fin n → Bool
  paga     : (Fin n → Bool) → Fin n → Int

/-- The same answers, except that person `i` says `b`. -/
def cambia {n : Nat} (r : Fin n → Bool) (i : Fin n) (b : Bool) : Fin n → Bool :=
  fun j => if j = i then b else r j

/-- What is left to person `i`, for whom it is worth `b`, when the answers are `r`. -/
def queda {n : Nat} (R : Regla n) (L H : Int) (b : Bool) (r : Fin n → Bool) (i : Fin n) : Int :=
  (if R.disfruta r i then valora L H b else 0) - R.paga r i

/-- Each person enjoys it, and would still enjoy it after saying that it is worth little. -/
def SigueDisfrutando {n : Nat} (R : Regla n) (r : Fin n → Bool) : Prop :=
  ∀ i, R.disfruta r i = true ∧ R.disfruta (cambia r i false) i = true

/-- Person `i` never gains by lying, whatever the others say. -/
def MentirNoConviene {n : Nat} (R : Regla n) (L H : Int) (i : Fin n) : Prop :=
  ∀ r b, queda R L H (r i) (cambia r i b) i ≤ queda R L H (r i) r i

/-- Nobody who tells the truth ends up worse than without the protection. -/
def NadiePierde {n : Nat} (R : Regla n) (L H : Int) : Prop :=
  ∀ r i, 0 ≤ queda R L H (r i) r i

/-- Sum of a finite list of amounts, which may be negative. -/
def sumaZ : {n : Nat} → (Fin n → Int) → Int
  | 0,     _ => 0
  | _ + 1, x => x 0 + sumaZ fun i => x i.succ

/-- Everyone says that it is worth much to them. -/
def todosMucho (n : Nat) : Fin n → Bool := fun _ => true

/-- If everyone says that it is worth much to them, the cost `C` is covered. -/
def Cubre {n : Nat} (R : Regla n) (C : Int) : Prop := C ≤ sumaZ (R.paga (todosMucho n))

/-- The most that can be collected when only some people, the ones with `conciencia`, tell the
    truth even if lying pays. -/
def topeConciencia {n : Nat} (L H : Int) (conciencia : Fin n → Bool) : Int :=
  sumaZ fun i => if conciencia i then H else L

/-- Everyone enjoys the protection. Whoever does not object pays the fee `c`, and whoever does
    gives a substitute that costs them `s`. -/
def conExencion (n : Nat) (c s : Int) : Regla n where
  disfruta _ _ := true
  paga r i := if r i then c else s

private theorem sumaZ_le : ∀ {n : Nat} {x y : Fin n → Int}, (∀ i, x i ≤ y i) → sumaZ x ≤ sumaZ y
  | 0,     _, _, _ => Int.le_refl _
  | _ + 1, _, _, h => Int.add_le_add (h 0) (sumaZ_le fun i => h i.succ)

private theorem sumaZ_const : ∀ (n : Nat) (c : Int), sumaZ (fun _ : Fin n => c) = n * c
  | 0,     c => by simp [sumaZ]
  | n + 1, c => by simp only [sumaZ, sumaZ_const n c]; rw [Int.natCast_succ, Int.add_mul]; omega

private theorem cambia_propio {n : Nat} (r : Fin n → Bool) (i : Fin n) (b : Bool) :
    cambia r i b i = b := by simp [cambia]

private theorem cambia_igual {n : Nat} (r : Fin n → Bool) (i : Fin n) (b : Bool) (h : r i = b) :
    cambia r i b = r := by
  funext j; by_cases hj : j = i
  · subst hj; simp [cambia, h]
  · simp [cambia, hj]

private theorem cambia_vuelve {n : Nat} (r : Fin n → Bool) (i : Fin n) (b : Bool) :
    cambia (cambia r i b) i (r i) = r := by
  funext j; by_cases hj : j = i
  · subst hj; simp [cambia]
  · simp [cambia, hj]

/-- With the first two conditions, saying that it is worth little saves nothing. -/
private theorem paga_lo_mismo {n : Nat} {R : Regla n} {L H : Int} {r : Fin n → Bool} {i : Fin n}
    (hs : SigueDisfrutando R r) (hm : MentirNoConviene R L H i) :
    R.paga r i = R.paga (cambia r i false) i := by
  have a := hm r false
  have b := hm (cambia r i false) (r i)
  rw [cambia_vuelve, cambia_propio] at b
  simp only [queda, (hs i).1, (hs i).2, if_true] at a b
  omega

private theorem reparto : ∀ {n : Nat} (v : Perdidas n) (C : Nat), C ≤ suma v →
    ∃ p : Perdidas n, NoPeor p v ∧ suma p = C
  | 0,     v, C, h => ⟨v, fun _ => Nat.le_refl _, by simp only [suma] at h ⊢; omega⟩
  | n + 1, v, C, h => by
    simp only [suma] at h
    obtain ⟨p, hp, e⟩ := reparto (fun i => v i.succ) (C - min C (v 0)) (by omega)
    refine ⟨Fin.cases (min C (v 0)) p, fun i => ?_, ?_⟩
    · exact Fin.cases (by simp only [Fin.cases_zero]; omega) (fun j => by simpa using hp j) i
    · simp only [suma, Fin.cases_zero, Fin.cases_succ, e]; omega

/-- (1) With any rule and any answers: if whoever says that it is worth little to them still
        enjoys it and lying never pays, each person pays the same whatever they say. If
        moreover nobody loses, at most the lowest value is collected from each person.
    (2) Each of the four conditions is needed. If the cost `n * c` exceeds `n * L` and
        `c ≤ H`, there are rules with the other three when each one is given up: two for the
        first (it depends on everyone, or whoever does not pay is left out) and one for each
        of the rest.
    (3) If only some people tell the truth when lying pays, at most `H` is collected from
        each of them and `L` from each of the others, and some rule reaches it.
    (4) An exemption never makes lying pay if and only if it costs the same as the fee.
    (5) If the values are known, a cost can be shared without anyone paying more than it is
        worth to them if and only if it does not exceed what it is worth to all together. -/
theorem pagar_sin_saber :
    (∀ {n : Nat} (R : Regla n) (L H : Int) (r : Fin n → Bool), SigueDisfrutando R r →
      (∀ i, MentirNoConviene R L H i → R.paga r i = R.paga (cambia r i false) i) ∧
      ((∀ i, MentirNoConviene R L H i) → NadiePierde R L H → sumaZ (R.paga r) ≤ n * L)) ∧
    (∀ (n : Nat) (L H c : Int), 0 < n → L < c → c ≤ H →
      n * L < n * c ∧
      (∃ R : Regla n, (∀ r i j, R.disfruta r i = R.disfruta r j) ∧
        (∀ i, MentirNoConviene R L H i) ∧ NadiePierde R L H ∧
        Cubre R (n * c)) ∧
      (∃ R : Regla n, (∀ r i j b, j ≠ i → R.disfruta (cambia r i b) j = R.disfruta r j) ∧
        (∀ i, MentirNoConviene R L H i) ∧ NadiePierde R L H ∧
        Cubre R (n * c)) ∧
      (∃ R : Regla n, (∀ r, SigueDisfrutando R r) ∧ NadiePierde R L H ∧
        Cubre R (n * c)) ∧
      (∃ R : Regla n, (∀ r, SigueDisfrutando R r) ∧ (∀ i, MentirNoConviene R L H i) ∧
        Cubre R (n * c)) ∧
      (∃ R : Regla n, (∀ r, SigueDisfrutando R r) ∧ (∀ i, MentirNoConviene R L H i) ∧
        NadiePierde R L H)) ∧
    (∀ {n : Nat} (L H : Int) (conciencia : Fin n → Bool), L ≤ H →
      (∀ (R : Regla n) (r : Fin n → Bool), SigueDisfrutando R r → NadiePierde R L H →
        (∀ i, conciencia i = false → MentirNoConviene R L H i) →
        sumaZ (R.paga r) ≤ topeConciencia L H conciencia) ∧
      ∃ R : Regla n, (∀ r, SigueDisfrutando R r) ∧ NadiePierde R L H ∧
        (∀ i, conciencia i = false → MentirNoConviene R L H i) ∧
        sumaZ (R.paga (todosMucho n)) = topeConciencia L H conciencia) ∧
    (∀ (n : Nat) (L H c s : Int), 0 < n →
      ((∀ i, MentirNoConviene (conExencion n c s) L H i) ↔ s = c)) ∧
    (∀ {n : Nat} (v : Perdidas n) (C : Nat),
      (∃ p : Perdidas n, NoPeor p v ∧ suma p = C) ↔ C ≤ suma v) := by
  have poco : ∀ {n : Nat} {R : Regla n} {L H : Int} {r : Fin n → Bool} {i : Fin n},
      SigueDisfrutando R r → MentirNoConviene R L H i → NadiePierde R L H → R.paga r i ≤ L := by
    intro n R L H r i hs hm hp
    have h := hp (cambia r i false) i
    rw [cambia_propio] at h
    simp only [queda, (hs i).2, if_true, valora] at h
    rw [paga_lo_mismo hs hm]
    simp at h; omega
  refine ⟨fun {n} R L H r hs => ⟨fun i => paga_lo_mismo hs, fun hm hp => ?_⟩,
    fun n L H c hn hL hH => ⟨?_, ⟨⟨fun r _ => decide (∀ j, r j = true),
        fun r _ => if (∀ j, r j = true) then c else 0⟩, fun _ _ _ => rfl, ?_, ?_, ?_⟩,
      ⟨⟨fun r i => r i, fun r i => if r i then c else 0⟩, ?_, ?_, ?_, ?_⟩,
      ⟨conExencion n c L, fun _ _ => ⟨rfl, rfl⟩, ?_, ?_⟩,
      ⟨conExencion n c c, fun _ _ => ⟨rfl, rfl⟩, ?_, ?_⟩,
      ⟨conExencion n L L, fun _ _ => ⟨rfl, rfl⟩, ?_, ?_⟩⟩,
    fun {n} L H conciencia hLH => ⟨fun R r hs hp hm => ?_,
      ⟨⟨fun _ _ => true, fun r i => if conciencia i && r i then H else L⟩,
        fun _ _ => ⟨rfl, rfl⟩, ?_, ?_, ?_⟩⟩,
    fun n L H c s hn => ?_, fun v C => ⟨?_, reparto v C⟩⟩
  · rw [← sumaZ_const]
    exact sumaZ_le fun i => poco hs (hm i) hp
  · exact Int.mul_lt_mul_of_pos_left hL (by omega)
  · intro i r b
    by_cases hb : r i = b
    · rw [cambia_igual r i b hb]; exact Int.le_refl _
    · have no : ¬ ((∀ j, r j = true) ∧ ∀ j, cambia r i b j = true) := fun ⟨h, k⟩ =>
        hb ((h i).trans ((cambia_propio r i b) ▸ k i).symm)
      simp only [queda, valora, decide_eq_true_eq]
      by_cases h : ∀ j, r j = true
      · have k : ¬ ∀ j, cambia r i b j = true := fun k => no ⟨h, k⟩
        rw [if_neg k, if_neg k, if_pos h, if_pos h, if_pos (h i)]; omega
      · rw [if_neg h, if_neg h]
        by_cases k : ∀ j, cambia r i b j = true
        · have : r i = false := by
            have := k i
            rw [cambia_propio] at this
            cases hr : r i
            · rfl
            · exact absurd (hr.trans this.symm) hb
          rw [if_pos k, if_pos k, this]; simp; omega
        · rw [if_neg k, if_neg k]; omega
  · intro r i
    simp only [queda, valora, decide_eq_true_eq]
    by_cases h : ∀ j, r j = true
    · rw [if_pos h, if_pos h, if_pos (h i)]; omega
    · rw [if_neg h, if_neg h]; omega
  · simp [Cubre, todosMucho, sumaZ_const]
  · intro r i j b h
    simp [cambia, h]
  · intro i r b
    simp only [queda, valora, cambia_propio]
    cases r i <;> cases b <;> simp <;> omega
  · intro r i
    simp only [queda, valora]
    cases r i <;> simp; omega
  · simp [Cubre, todosMucho, sumaZ_const]
  · intro r i
    simp only [queda, valora, conExencion]
    cases r i <;> simp; omega
  · simp [Cubre, conExencion, todosMucho, sumaZ_const]
  · intro i r b
    simp [queda, conExencion]
  · simp [Cubre, conExencion, sumaZ_const]
  · intro i r b
    simp [queda, conExencion]
  · intro r i
    simp only [queda, valora, conExencion]
    cases r i <;> simp; omega
  · refine sumaZ_le fun i => ?_
    cases hc : conciencia i
    · simpa using poco hs (hm i hc) hp
    · have := hp r i
      simp only [queda, (hs i).1, valora, if_true] at this
      simp only [if_true]
      split at this <;> omega
  · intro r i
    simp only [queda, valora]
    cases r i <;> cases conciencia i <;> simp; omega
  · intro i hc r b
    simp [queda, hc]
  · simp [todosMucho, topeConciencia]
  · constructor
    · intro h
      have a := h ⟨0, hn⟩ (fun _ => true) false
      have b := h ⟨0, hn⟩ (fun _ => false) true
      simp only [queda, conExencion, cambia_propio, valora] at a b
      simp at a b; omega
    · rintro rfl i r b
      simp [queda, conExencion]
  · rintro ⟨p, hp, rfl⟩
    simpa [ponderado] using (ponderado fun _ => 1).respeta p v hp

end Estudio59
