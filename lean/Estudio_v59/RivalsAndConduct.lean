import Estudio_v59.ValuesAndFrontier

/-!
# Study v0.59 · When may a protector ban its rivals

Several protectors may be active in the same place. Each one covers some cases, and its own
way of acting may harm innocent people. The victims (`victimas`) are the cases that nobody
covers plus those harmed by the protectors themselves.

1. **The exact condition.** Banning a protector lowers the number of victims if and only if
   it harms more people than it alone protects. Banning a harmless one never lowers it, and
   leaves it unchanged if and only if the others already cover all of its cases.
2. **Conduct, not competition.** Banning only those who harm never leaves more victims than
   banning every rival. If some rival is harmless, banning them all is ruled out for every
   value that looks at victims and at harmless people banned.
3. **What conduct does not settle.** Some protector may harm a few innocent people and save
   more whom nobody else covers. Whether it may go on depends on the value.
4. **No privileges by name (N2).** Allowing a single protector by name treats equal conduct
   equally if and only if nobody else acts as it does.
5. **A common judge.** If refusing it causes `x` more victims, accepting it is at least as
   good as refusing, and as being banned if the protector is harmless. This holds for any
   protector, the State included.
-/

namespace Estudio59

/-- Someone who offers protection: the cases they cover, and how many innocent people their
    own way of acting harms. -/
structure Protector (C : Type) where
  cubre : C → Bool
  dana  : Nat

/-- Cases covered by nobody on the list. -/
def sinProteccion {C : Type} (ps : List (Protector C)) (cs : List C) : Nat :=
  (cs.filter fun c => ps.all fun p => !p.cubre c).length

/-- Cases covered by `p` and by nobody on the list. -/
def soloSuyos {C : Type} (p : Protector C) (ps : List (Protector C)) (cs : List C) : Nat :=
  (cs.filter fun c => p.cubre c && ps.all fun q => !q.cubre c).length

/-- People harmed: the cases that nobody covers, and those harmed by the protectors. -/
def victimas {C : Type} (ps : List (Protector C)) (cs : List C) : Nat :=
  sinProteccion ps cs + (ps.map (·.dana)).sum

/-- Those who harm nobody. -/
def inofensivos {C : Type} (ps : List (Protector C)) : List (Protector C) :=
  ps.filter (·.dana == 0)

/-- With a protector `e`, banning all of its rivals: victims, and harmless rivals banned. -/
def prohibirTodos {C : Type} (e : Protector C) (ps : List (Protector C)) (cs : List C) :
    Perdidas 2 := par (victimas [e] cs) (inofensivos ps).length

/-- Banning only the rivals that harm. -/
def prohibirPorConducta {C : Type} (e : Protector C) (ps : List (Protector C)) (cs : List C) :
    Perdidas 2 := par (victimas (e :: inofensivos ps) cs) 0

/-- Banning nobody. -/
def noProhibir {C : Type} (e : Protector C) (ps : List (Protector C)) (cs : List C) :
    Perdidas 2 := par (victimas (e :: ps) cs) 0

/-- A permission is neutral if it treats equal conduct equally. -/
def Neutral {P K : Type} (conducta : P → K) (permite : P → Prop) : Prop :=
  ∀ p q, conducta p = conducta q → (permite p ↔ permite q)

/-- The same protector when it refuses the common judge, which causes `x` more victims. -/
def rehusa {C : Type} (x : Nat) (p : Protector C) : Protector C := { p with dana := p.dana + x }

private theorem sin_proteccion_cons {C : Type} (p : Protector C) (ps : List (Protector C))
    (cs : List C) :
    sinProteccion ps cs = sinProteccion (p :: ps) cs + soloSuyos p ps cs := by
  unfold sinProteccion soloSuyos
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [List.filter_cons, List.all_cons] at ih ⊢
    cases p.cubre c <;> cases ps.all fun q => !q.cubre c <;> simp <;> omega

private theorem cuenta_exacta {C : Type} (p : Protector C) (ps : List (Protector C))
    (cs : List C) : victimas ps cs + p.dana = victimas (p :: ps) cs + soloSuyos p ps cs := by
  have := sin_proteccion_cons p ps cs
  simp only [victimas, List.map_cons, List.sum_cons]
  omega

private theorem filtra_le {α : Type} {P Q R : α → Bool}
    (h : ∀ c, P c = true → Q c = true ∨ R c = true) (cs : List α) :
    (cs.filter P).length ≤ (cs.filter Q).length + (cs.filter R).length := by
  induction cs with
  | nil => exact Nat.le_refl _
  | cons c cs ih =>
    have := h c
    simp only [List.filter_cons]
    cases hp : P c <;> cases hq : Q c <;> cases hr : R c <;>
      simp only [hp, hq, hr, if_true, Bool.false_eq_true, if_false, List.length_cons] at this ⊢ <;>
      first | omega | simp at this

private theorem sin_danos {C : Type} (ps : List (Protector C)) :
    ((inofensivos ps).map (·.dana)).sum = 0 := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    unfold inofensivos at ih ⊢
    by_cases h : p.dana = 0 <;> simp [List.filter_cons, h, ih]

/-- Leaving out those who harm uncovers at most as many cases as they covered. -/
private theorem quita_daninos {C : Type} (cs : List C) : ∀ (ps es : List (Protector C)),
    (∀ p ∈ ps, 0 < p.dana → (cs.filter p.cubre).length ≤ p.dana) →
    sinProteccion (es ++ inofensivos ps) cs ≤
      sinProteccion (es ++ ps) cs + (ps.map (·.dana)).sum
  | [],      es, _ => Nat.le_refl _
  | p :: ps, es, h => by
    have hps := fun q hq => h q (List.mem_cons_of_mem _ hq)
    simp only [List.map_cons, List.sum_cons]
    by_cases hp : p.dana = 0
    · have := quita_daninos cs ps (es ++ [p]) hps
      simp only [inofensivos, List.filter_cons, hp, List.append_assoc, List.singleton_append,
        beq_self_eq_true, if_true] at this ⊢
      omega
    · have h1 := quita_daninos cs ps es hps
      have h2 := h p (List.mem_cons_self ..) (Nat.pos_of_ne_zero hp)
      have h3 : sinProteccion (es ++ ps) cs ≤
          sinProteccion (es ++ p :: ps) cs + (cs.filter p.cubre).length := by
        refine filtra_le (fun c hc => ?_) cs
        simp only [List.all_append, List.all_cons, Bool.and_eq_true] at hc ⊢
        cases hp : p.cubre c
        · exact .inl ⟨hc.1, by simp, hc.2⟩
        · exact .inr rfl
      have h4 : inofensivos (p :: ps) = inofensivos ps := by
        simp [inofensivos, List.filter_cons, hp]
      rw [h4]; omega

/-- (1) Banning a protector lowers the number of victims if and only if it harms more people
        than the cases that only it covers. If it harms nobody, banning it never lowers that
        number, and leaves it unchanged if and only if the others cover all of its cases.
    (2) Banning by conduct is at least as good as banning every rival, in victims and in
        harmless people banned. If some rival is harmless, banning every rival is ruled out.
    (3) If each rival that harms does so at least as much as it covers, banning by conduct is
        also at least as good as banning nobody. Otherwise banning nobody may leave fewer
        victims.
    (4) Allowing only one, by name, treats equal conduct equally if and only if nobody else
        has its conduct.
    (5) Accepting the common judge never causes more victims than refusing it. Banning whoever
        refuses lowers the number of victims if and only if its own harm plus that of the
        refusal exceeds the cases that only it covers. -/
theorem rivales_y_conducta :
    ((∀ {C : Type} (p : Protector C) (ps : List (Protector C)) (cs : List C),
        victimas ps cs < victimas (p :: ps) cs ↔ soloSuyos p ps cs < p.dana) ∧
      (∀ {C : Type} (p : Protector C) (ps : List (Protector C)) (cs : List C), p.dana = 0 →
        victimas (p :: ps) cs ≤ victimas ps cs ∧
        (victimas (p :: ps) cs = victimas ps cs ↔
          ∀ c ∈ cs, p.cubre c = true → ∃ q ∈ ps, q.cubre c = true))) ∧
    (∀ {C : Type} (e : Protector C) (ps : List (Protector C)) (cs : List C),
      NoPeor (prohibirPorConducta e ps cs) (prohibirTodos e ps cs) ∧
      (0 < (inofensivos ps).length → ∀ S : Perdidas 2 → Prop,
        S (prohibirPorConducta e ps cs) → Descartada S (prohibirTodos e ps cs))) ∧
    ((∀ {C : Type} (e : Protector C) (ps : List (Protector C)) (cs : List C),
        (∀ p ∈ ps, 0 < p.dana → (cs.filter p.cubre).length ≤ p.dana) →
        NoPeor (prohibirPorConducta e ps cs) (noProhibir e ps cs)) ∧
      (∃ (e : Protector Bool) (ps : List (Protector Bool)) (cs : List Bool),
        ¬ NoPeor (prohibirPorConducta e ps cs) (noProhibir e ps cs))) ∧
    (∀ {P K : Type} (conducta : P → K) (e : P),
      Neutral conducta (· = e) ↔ ∀ q, conducta q = conducta e → q = e) ∧
    (∀ {C : Type} (x : Nat) (p : Protector C) (ps : List (Protector C)) (cs : List C),
      victimas (p :: ps) cs ≤ victimas (rehusa x p :: ps) cs ∧
      (victimas ps cs < victimas (rehusa x p :: ps) cs ↔ soloSuyos p ps cs < p.dana + x)) := by
  have dos : ∀ {a b c d : Nat}, NoPeor (par a b) (par c d) ↔ a ≤ c ∧ b ≤ d := fun {a b c d} =>
    ⟨fun h => ⟨h 0, h 1⟩, fun ⟨h, k⟩ i => match i with | 0 => h | 1 => k⟩
  have mejor : ∀ {C : Type} (e : Protector C) (ps : List (Protector C)) (cs : List C),
      NoPeor (prohibirPorConducta e ps cs) (prohibirTodos e ps cs) := by
    intro C e ps cs
    refine dos.mpr ⟨?_, Nat.zero_le _⟩
    have h0 : cs.filter (fun _ => false) = [] := List.filter_eq_nil_iff.mpr (by simp)
    have h1 := filtra_le (P := fun c => (e :: inofensivos ps).all fun p => !p.cubre c)
      (Q := fun c => [e].all fun p => !p.cubre c) (R := fun _ => false)
      (fun c hc => .inl (by simp only [List.all_cons, Bool.and_eq_true] at hc ⊢; simp [hc.1])) cs
    rw [h0] at h1
    have h2 : sinProteccion (e :: inofensivos ps) cs ≤ sinProteccion [e] cs := h1
    simp only [victimas, List.map_cons, List.sum_cons, sin_danos, List.map_nil, List.sum_nil]
    omega
  refine ⟨⟨fun p ps cs => ?_, fun p ps cs h => ?_⟩, fun e ps cs => ⟨mejor e ps cs, ?_⟩,
    ⟨fun e ps cs h => ?_, ⟨⟨fun _ => false, 0⟩, [⟨fun _ => true, 1⟩], [true, false], ?_⟩⟩,
    fun conducta e => ⟨fun h q hq => ?_, fun h p q hpq => ?_⟩, fun x p ps cs => ?_⟩
  · have := cuenta_exacta p ps cs; omega
  · have e := cuenta_exacta p ps cs
    have k : soloSuyos p ps cs = 0 ↔
        ∀ c ∈ cs, p.cubre c = true → ∃ q ∈ ps, q.cubre c = true := by
      simp [soloSuyos, List.filter_eq_nil_iff]
    rw [← k]; omega
  · intro h S hS
    exact ⟨_, hS, mejor e ps cs, fun k => by have := (dos.mp k).2; omega⟩
  · refine dos.mpr ⟨?_, Nat.le_refl _⟩
    have := quita_daninos cs ps [e] h
    simp only [List.singleton_append] at this
    simp only [victimas, List.map_cons, List.sum_cons, sin_danos]
    omega
  · exact fun h => absurd (dos.mp h).1 (by decide)
  · exact (h e q hq.symm).mp rfl
  · constructor
    · rintro rfl; exact h q hpq.symm
    · rintro rfl; exact h p hpq
  · have h1 := cuenta_exacta p ps cs
    have h2 := cuenta_exacta (rehusa x p) ps cs
    have h3 : soloSuyos (rehusa x p) ps cs = soloSuyos p ps cs := rfl
    have h4 : (rehusa x p).dana = p.dana + x := rfl
    omega

end Estudio59
