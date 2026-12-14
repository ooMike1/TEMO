/-!
# Study v0.59 · What values can settle, and what facts can

Several ways of organizing protection are possible, and each one loses something. An option
is described by what it loses in each of the `n` things that matter (`Perdidas`), and fewer
is better. A value (`Valor`) ranks the options. It may add things up, or put one of them
before all the others, or ignore some. Only one thing is asked of it: never to count it
against an option that it is at least as good in everything.

1. **What can be ruled out for everyone.** An option is the single best one for some value
   that counts everything if and only if no other is at least as good in everything and
   better in something. And nobody needs the ruled-out ones: there is always another that
   every value, even one that ignores some of the things, finds at least as good.
2. **What can be chosen for everyone.** An option is the best for every value if and only if
   it is at least as good as each of the others in everything.
3. **Adding up is one value among others.** A compromise can be the best for whoever looks
   at the greatest loss, and for no weighted sum.
4. **If something was forgotten.** Counting one more thing never rules out an option that
   was not ruled out, except to break a tie. It may bring back one that was.
5. **Three States.** Protection paid for only by those who want to; protection for everyone,
   which makes some people pay; and protection with a guaranteed minimum, which makes more
   people pay. Some State is the best for every value exactly when force against people who
   harm nobody is useless or unnecessary. Each step is accepted by every value exactly when
   nobody has to be forced to take it.
6. **Putting first or adding up.** Otherwise the answer depends on what comes first. Whoever
   puts some things before others only looks at which numbers are zero, and not at how large
   the others are. Whoever adds up looks at the numbers.
-/

namespace Estudio59

/-- What an option loses in each of the `n` things that matter. -/
abbrev Perdidas (n : Nat) := Fin n → Nat

/-- At least as good in everything. -/
def NoPeor {n : Nat} (x y : Perdidas n) : Prop := ∀ i, x i ≤ y i

/-- Sum of a finite list of amounts. -/
def suma : {n : Nat} → Perdidas n → Nat
  | 0,     _ => 0
  | _ + 1, x => x 0 + suma fun i => x i.succ

/-- A way of ranking options. Any two can be compared, the ranking does not go round in
    circles, and what is at least as good in everything is at least as good. -/
structure Valor (n : Nat) where
  prefiere : Perdidas n → Perdidas n → Prop
  total    : ∀ x y, prefiere x y ∨ prefiere y x
  trans    : ∀ x y z, prefiere x y → prefiere y z → prefiere x z
  respeta  : ∀ x y, NoPeor x y → prefiere x y

/-- Each of the `n` things counts: what is no worse in anything and better in something is
    strictly better. -/
def CuentaTodo {n : Nat} (v : Valor n) : Prop :=
  ∀ x y, NoPeor x y → ¬ NoPeor y x → ¬ v.prefiere y x

/-- `x` is one of the best options of `S` for the value `v`. -/
def Mejor {n : Nat} (v : Valor n) (S : Perdidas n → Prop) (x : Perdidas n) : Prop :=
  S x ∧ ∀ y, S y → v.prefiere x y

/-- `x` is the best option of `S` for the value `v`, and the only one. -/
def UnicoMejor {n : Nat} (v : Valor n) (S : Perdidas n → Prop) (x : Perdidas n) : Prop :=
  S x ∧ ∀ y, S y → v.prefiere y x → y = x

/-- Another option of `S` is at least as good in everything, and better in something. -/
def Descartada {n : Nat} (S : Perdidas n → Prop) (x : Perdidas n) : Prop :=
  ∃ y, S y ∧ NoPeor y x ∧ ¬ NoPeor x y

/-- The same option without looking at the first thing. -/
def resto {n : Nat} (x : Perdidas (n + 1)) : Perdidas n := fun i => x i.succ

/-- The same options without looking at the first thing. -/
def sinMirar {n : Nat} (S : Perdidas (n + 1) → Prop) (z : Perdidas n) : Prop :=
  ∃ y, S y ∧ z = resto y

private theorem noPeor_antisimetrica {n : Nat} {x y : Perdidas n}
    (h : NoPeor x y) (k : NoPeor y x) : x = y :=
  funext fun i => Nat.le_antisymm (h i) (k i)

private theorem suma_le : ∀ {n : Nat} {x y : Perdidas n}, NoPeor x y → suma x ≤ suma y
  | 0,     _, _, _ => Nat.le_refl _
  | _ + 1, _, _, h => Nat.add_le_add (h 0) (suma_le fun i => h i.succ)

private theorem suma_lt : ∀ {n : Nat} {x y : Perdidas n},
    NoPeor x y → ¬ NoPeor y x → suma x < suma y
  | 0,     _, _, _, k => absurd (fun i => i.elim0) k
  | n + 1, x, y, h, k => by
    by_cases h0 : x 0 < y 0
    · exact Nat.add_lt_add_of_lt_of_le h0 (suma_le fun i => h i.succ)
    · refine Nat.add_lt_add_of_le_of_lt (h 0) (suma_lt (fun i => h i.succ) fun k' => k ?_)
      intro i
      exact Fin.cases (Nat.le_of_not_lt h0) k' i

open Classical in
/-- Distance from a target `x`: what is at least as good in everything comes first. -/
private noncomputable def hacia {n : Nat} (x y : Perdidas n) : Nat :=
  if NoPeor y x then suma y else suma x + 1 + suma y

private theorem hacia_le {n : Nat} (x : Perdidas n) {y z : Perdidas n} (h : NoPeor y z) :
    hacia x y ≤ hacia x z := by
  have := suma_le h
  have k : NoPeor z x → NoPeor y x := fun hz i => Nat.le_trans (h i) (hz i)
  unfold hacia
  split <;> split <;> first | omega | exact absurd (k ‹_›) ‹_›

private theorem hacia_lt {n : Nat} (x : Perdidas n) {y z : Perdidas n} (h : NoPeor y z)
    (h' : ¬ NoPeor z y) : hacia x y < hacia x z := by
  have := suma_lt h h'
  have k : NoPeor z x → NoPeor y x := fun hz i => Nat.le_trans (h i) (hz i)
  unfold hacia
  split <;> split <;> first | omega | exact absurd (k ‹_›) ‹_›

/-- The value that aims at `x`. -/
private noncomputable def apunta {n : Nat} (x : Perdidas n) : Valor n where
  prefiere y z := hacia x y ≤ hacia x z
  total _ _ := Nat.le_total _ _
  trans _ _ _ := Nat.le_trans
  respeta _ _ := hacia_le x

private theorem apunta_cuenta {n : Nat} (x : Perdidas n) : CuentaTodo (apunta x) :=
  fun _ _ h k => Nat.not_le_of_lt (hacia_lt x h k)

private theorem apunta_rechaza {n : Nat} {x y : Perdidas n} (h : ¬ NoPeor y x) :
    ¬ (apunta x).prefiere y x := by
  have hx : NoPeor x x := fun _ => Nat.le_refl _
  show ¬ hacia x y ≤ hacia x x
  simp only [hacia, if_neg h, if_pos hx]
  omega

private theorem hay_defendible {n : Nat} (S : Perdidas n → Prop) :
    ∀ (m : Nat) (x : Perdidas n), suma x = m → S x →
      ∃ y, S y ∧ ¬ Descartada S y ∧ NoPeor y x := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro x hm hx
    by_cases h : Descartada S x
    · obtain ⟨y, hy, hyx, hxy⟩ := h
      obtain ⟨z, hz, hd, hzy⟩ := ih (suma y) (hm ▸ suma_lt hyx hxy) y rfl hy
      exact ⟨z, hz, hd, fun i => Nat.le_trans (hzy i) (hyx i)⟩
    · exact ⟨x, hx, h, fun _ => Nat.le_refl _⟩

/-- The value that puts some things before others: the first on the list decides, the next
    one breaks ties, and so on. -/
def antes {n : Nat} : List (Fin n) → Perdidas n → Perdidas n → Prop
  | [],      _, _ => True
  | i :: is, x, y => x i < y i ∨ (x i = y i ∧ antes is x y)

/-- The order of priorities, as a value. -/
def prioridad {n : Nat} (orden : List (Fin n)) : Valor n where
  prefiere := antes orden
  total x y := by
    induction orden with
    | nil => exact .inl trivial
    | cons i is ih =>
      simp only [antes]
      rcases Nat.lt_trichotomy (x i) (y i) with h | h | h
      · exact .inl (.inl h)
      · exact ih.imp (fun k => .inr ⟨h, k⟩) (fun k => .inr ⟨h.symm, k⟩)
      · exact .inr (.inl h)
  trans x y z := by
    induction orden with
    | nil => exact fun _ _ => trivial
    | cons i is ih =>
      simp only [antes]
      rintro (h | ⟨h, h'⟩) (k | ⟨k, k'⟩)
      · exact .inl (Nat.lt_trans h k)
      · exact .inl (k ▸ h)
      · exact .inl (h ▸ k)
      · exact .inr ⟨h.trans k, ih h' k'⟩
  respeta x y h := by
    induction orden with
    | nil => trivial
    | cons i is ih => exact (Nat.lt_or_eq_of_le (h i)).imp id fun k => ⟨k, ih⟩

/-- Adding up the losses, each with its own weight. -/
def ponderado {n : Nat} (w : Perdidas n) : Valor n where
  prefiere x y := suma (fun i => w i * x i) ≤ suma fun i => w i * y i
  total _ _ := Nat.le_total _ _
  trans _ _ _ := Nat.le_trans
  respeta _ _ h := suma_le fun i => Nat.mul_le_mul_left _ (h i)

/-- The greatest loss of an option. -/
def mayor : {n : Nat} → Perdidas n → Nat
  | 0,     _ => 0
  | _ + 1, x => max (x 0) (mayor fun i => x i.succ)

private theorem mayor_le : ∀ {n : Nat} {x y : Perdidas n}, NoPeor x y → mayor x ≤ mayor y
  | 0,     _, _, _ => Nat.le_refl _
  | _ + 1, _, _, h => by
    have := h 0
    have := mayor_le fun i => h i.succ
    simp only [mayor]; omega

/-- Looking only at the greatest loss. -/
def menorMaximo (n : Nat) : Valor n where
  prefiere x y := mayor x ≤ mayor y
  total _ _ := Nat.le_total _ _
  trans _ _ _ := Nat.le_trans
  respeta _ _ := mayor_le

/-- Two things that matter. -/
def par (a b : Nat) : Perdidas 2 := fun i => match i with | 0 => a | 1 => b

/-- Facts of a society, each of them a number of people: who is left without protection when
    it is paid for only by those who want to; who, harming nobody, would be made to pay so
    that nobody is; who lives below a minimum; and how many more would be made to pay so that
    nobody does. -/
structure Hechos where
  sinCubrir    : Nat
  obligados    : Nat
  bajoMinimo   : Nat
  obligadosMas : Nat

/-- Protection only with the money of those who want to pay, protection for everyone, and
    protection with a guaranteed minimum. -/
inductive Estado where
  | voluntario
  | protector
  | garante
  deriving DecidableEq, Repr

/-- What each State loses: people without protection, people made to pay though they harm
    nobody, and people below the minimum. -/
def pierde (h : Hechos) : Estado → Perdidas 3
  | .voluntario => fun i => match i with
    | 0 => h.sinCubrir | 1 => 0 | 2 => h.bajoMinimo
  | .protector  => fun i => match i with
    | 0 => 0 | 1 => h.obligados | 2 => h.bajoMinimo
  | .garante    => fun i => match i with
    | 0 => 0 | 1 => h.obligados + h.obligadosMas | 2 => 0

/-- The three States as options. -/
def losTres (h : Hechos) (x : Perdidas 3) : Prop := ∃ e, x = pierde h e

private theorem noPeor_tres {x y : Perdidas 3} :
    NoPeor x y ↔ x 0 ≤ y 0 ∧ x 1 ≤ y 1 ∧ x 2 ≤ y 2 :=
  ⟨fun h => ⟨h 0, h 1, h 2⟩, fun ⟨a, b, c⟩ i => match i with | 0 => a | 1 => b | 2 => c⟩

private theorem para_todos {n : Nat} {x y : Perdidas n} :
    (∀ v, CuentaTodo v → v.prefiere x y) ↔ NoPeor x y :=
  ⟨fun h => Classical.byContradiction fun k => apunta_rechaza k (h _ (apunta_cuenta y)),
    fun h v _ => v.respeta _ _ h⟩

private theorem mejor_para_todos {n : Nat} (S : Perdidas n → Prop) (x : Perdidas n)
    (hx : S x) : (∀ v, CuentaTodo v → Mejor v S x) ↔ ∀ y, S y → NoPeor x y :=
  ⟨fun h y hy => para_todos.mp fun v hv => (h v hv).2 y hy,
    fun h v _ => ⟨hx, fun y hy => v.respeta _ _ (h y hy)⟩⟩

/-- (1) In any set of options, one of them is the only best one for some value that counts
        everything if and only if no other is at least as good in everything and better in
        something. And for each option there is one of those that every value, even if it
        ignores some of the things, finds at least as good.
    (2) An option is among the best for every value that counts everything if and only if it
        is at least as good as each of the others in everything.
    (3) There are options of which the one with the smallest greatest loss is not ruled out,
        and yet no weighted sum, whatever its weights, finds it among the best.
    (4) If an option is not ruled out and no other loses the same, counting one more thing
        does not rule it out. Counting it may bring back an option that was ruled out.
    (5) One of the three States is among the best for every value if and only if nobody is
        left without protection or below the minimum when nobody is forced, or nobody has to
        be forced to avoid it. Every value finds the protector at least as good as the
        voluntary State if and only if nobody has to be forced to pay for it, and the State
        that guarantees a minimum at least as good as the protector if and only if nobody else
        has to be forced.
    (6) If the four numbers are positive, whatever they are, whoever puts not forcing first
        chooses the voluntary State; whoever puts protection first and not forcing second, the
        protector; and whoever puts the minimum first, or second after protection, the one
        that guarantees it. How two States compare in any order of priorities depends only on
        which of the numbers are zero. Whoever adds up has to look at the numbers. -/
theorem valores_y_frontera :
    ((∀ {n : Nat} (S : Perdidas n → Prop) (x : Perdidas n), S x →
        ((∃ v, CuentaTodo v ∧ UnicoMejor v S x) ↔ ¬ Descartada S x)) ∧
      (∀ {n : Nat} (S : Perdidas n → Prop) (x : Perdidas n), S x →
        ∃ y, S y ∧ ¬ Descartada S y ∧ ∀ v : Valor n, v.prefiere y x)) ∧
    (∀ {n : Nat} (S : Perdidas n → Prop) (x : Perdidas n), S x →
      ((∀ v, CuentaTodo v → Mejor v S x) ↔ ∀ y, S y → NoPeor x y)) ∧
    (∃ (S : Perdidas 2 → Prop) (x : Perdidas 2), UnicoMejor (menorMaximo 2) S x ∧
      ¬ Descartada S x ∧ ∀ w : Perdidas 2, (∃ i, 0 < w i) → ¬ Mejor (ponderado w) S x) ∧
    ((∀ {n : Nat} (S : Perdidas (n + 1) → Prop) (x : Perdidas (n + 1)), S x →
        (∀ y, S y → resto y = resto x → y = x) →
        ¬ Descartada (sinMirar S) (resto x) → ¬ Descartada S x) ∧
      (∃ (S : Perdidas 2 → Prop) (x : Perdidas 2), S x ∧
        Descartada (sinMirar S) (resto x) ∧ ¬ Descartada S x)) ∧
    (∀ h : Hechos,
      ((∃ e, ∀ v, CuentaTodo v → Mejor v (losTres h) (pierde h e)) ↔
        (h.sinCubrir = 0 ∧ h.bajoMinimo = 0) ∨
          (h.obligados = 0 ∧ (h.bajoMinimo = 0 ∨ h.obligadosMas = 0))) ∧
      ((∀ v, CuentaTodo v → v.prefiere (pierde h .protector) (pierde h .voluntario)) ↔
        h.obligados = 0) ∧
      ((∀ v, CuentaTodo v → v.prefiere (pierde h .garante) (pierde h .protector)) ↔
        h.obligadosMas = 0)) ∧
    ((∀ h : Hechos,
        0 < h.sinCubrir → 0 < h.obligados → 0 < h.bajoMinimo → 0 < h.obligadosMas →
        (∀ o ∈ [[1, 0, 2], [1, 2, 0]],
          UnicoMejor (prioridad o) (losTres h) (pierde h .voluntario)) ∧
        UnicoMejor (prioridad [0, 1, 2]) (losTres h) (pierde h .protector) ∧
        (∀ o ∈ [[0, 2, 1], [2, 0, 1], [2, 1, 0]],
          UnicoMejor (prioridad o) (losTres h) (pierde h .garante))) ∧
      (∀ (h h' : Hechos) (o : List (Fin 3)) (e e' : Estado),
        (h.sinCubrir = 0 ↔ h'.sinCubrir = 0) → (h.obligados = 0 ↔ h'.obligados = 0) →
        (h.bajoMinimo = 0 ↔ h'.bajoMinimo = 0) → (h.obligadosMas = 0 ↔ h'.obligadosMas = 0) →
        ((prioridad o).prefiere (pierde h e) (pierde h e') ↔
          (prioridad o).prefiere (pierde h' e) (pierde h' e'))) ∧
      (∀ h : Hechos,
        ((ponderado fun _ => 1).prefiere (pierde h .protector) (pierde h .voluntario) ↔
          h.obligados ≤ h.sinCubrir) ∧
        ((ponderado fun _ => 1).prefiere (pierde h .garante) (pierde h .protector) ↔
          h.obligadosMas ≤ h.bajoMinimo))) := by
  refine ⟨⟨fun S x hx => ⟨?_, fun h => ?_⟩, fun S x hx => ?_⟩, mejor_para_todos,
    ⟨fun y => y = par 0 4 ∨ y = par 3 3 ∨ y = par 4 0, par 3 3, ⟨.inr (.inl rfl), ?_⟩, ?_, ?_⟩,
    ⟨fun S x _ hu hd => ?_, ⟨fun y => y = par 0 1 ∨ y = par 1 0, par 0 1, .inl rfl, ?_, ?_⟩⟩,
    fun h => ⟨?_, ?_, ?_⟩, fun h h0 h1 h2 h3 => ⟨?_, ?_, ?_⟩, fun h h' o e e' a b c d => ?_,
    fun h => ⟨?_, ?_⟩⟩
  · rintro ⟨v, hv, -, h⟩ ⟨y, hy, hyx, hxy⟩
    exact hxy (h y hy (v.respeta _ _ hyx) ▸ fun _ => Nat.le_refl _)
  · refine ⟨apunta x, apunta_cuenta x, hx, fun y hy hyx => ?_⟩
    have k : NoPeor y x := Classical.byContradiction fun k => apunta_rechaza k hyx
    exact noPeor_antisimetrica k (Classical.byContradiction fun k' => h ⟨y, hy, k, k'⟩)
  · obtain ⟨y, hy, hd, h⟩ := hay_defendible S _ x rfl hx
    exact ⟨y, hy, hd, fun v => v.respeta _ _ h⟩
  · rintro y (rfl | rfl | rfl) h
    · exact absurd h (by simp [menorMaximo, mayor, par])
    · rfl
    · exact absurd h (by simp [menorMaximo, mayor, par])
  · rintro ⟨y, (rfl | rfl | rfl), h, k⟩
    · exact absurd (h 1) (by simp [par])
    · exact k h
    · exact absurd (h 0) (by simp [par])
  · rintro w ⟨i, hi⟩ ⟨-, h⟩
    have a := h _ (.inl rfl)
    have b := h _ (.inr (.inr rfl))
    have e : suma (fun i => w i * par 3 3 i) = w 0 * 3 + w 1 * 3 := rfl
    have e1 : suma (fun i => w i * par 0 4 i) = w 0 * 0 + w 1 * 4 := rfl
    have e2 : suma (fun i => w i * par 4 0 i) = w 0 * 4 + w 1 * 0 := rfl
    simp only [ponderado, e, e1, e2] at a b
    match i with
    | 0 => omega
    | 1 => omega
  · rintro ⟨y, hy, hyx, hxy⟩
    refine hxy (hu y hy (noPeor_antisimetrica (fun i => hyx i.succ) ?_) ▸ fun _ => Nat.le_refl _)
    exact Classical.byContradiction fun k => hd ⟨_, ⟨y, hy, rfl⟩, fun i => hyx i.succ, k⟩
  · exact ⟨_, ⟨par 1 0, .inr rfl, rfl⟩, fun i => match i with | 0 => Nat.zero_le _,
      fun k => absurd (k 0) (by simp [resto, par])⟩
  · rintro ⟨y, (rfl | rfl), h, k⟩
    · exact k h
    · exact absurd (h 0) (by simp [par])
  · have unica : ∀ e, (∀ v, CuentaTodo v → Mejor v (losTres h) (pierde h e)) ↔
        ∀ e', NoPeor (pierde h e) (pierde h e') := fun e =>
      (mejor_para_todos _ _ ⟨e, rfl⟩).trans
        ⟨fun k e' => k _ ⟨e', rfl⟩, fun k y ⟨e', he'⟩ => he' ▸ k e'⟩
    simp only [unica, noPeor_tres]
    constructor
    · rintro ⟨e, k⟩
      have k1 := k .voluntario
      have k2 := k .protector
      have k3 := k .garante
      cases e <;> simp only [pierde] at k1 k2 k3 <;> omega
    · rintro (⟨h1, h2⟩ | ⟨h1, h2 | h2⟩)
      · exact ⟨.voluntario, fun e => by cases e <;> simp only [pierde] <;> omega⟩
      · exact ⟨.protector, fun e => by cases e <;> simp only [pierde] <;> omega⟩
      · exact ⟨.garante, fun e => by cases e <;> simp only [pierde] <;> omega⟩
  · rw [para_todos, noPeor_tres]; simp only [pierde]; omega
  · rw [para_todos, noPeor_tres]; simp only [pierde]; omega
  · intro o ho
    refine ⟨⟨_, rfl⟩, ?_⟩
    rintro y ⟨e, rfl⟩ k
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ho
    rcases ho with rfl | rfl <;> cases e <;>
      first | rfl | (simp only [prioridad, antes, pierde] at k; omega)
  · refine ⟨⟨_, rfl⟩, ?_⟩
    rintro y ⟨e, rfl⟩ k
    cases e <;> first | rfl | (simp only [prioridad, antes, pierde] at k; omega)
  · intro o ho
    refine ⟨⟨_, rfl⟩, ?_⟩
    rintro y ⟨e, rfl⟩ k
    simp only [List.mem_cons, List.not_mem_nil, or_false] at ho
    rcases ho with rfl | rfl | rfl <;> cases e <;>
      first | rfl | (simp only [prioridad, antes, pierde] at k; omega)
  · have k : ∀ i, (pierde h e i < pierde h e' i ↔ pierde h' e i < pierde h' e' i) ∧
        (pierde h e i = pierde h e' i ↔ pierde h' e i = pierde h' e' i) := fun i => by
      match i with
      | 0 | 1 | 2 => cases e <;> cases e' <;> constructor <;> simp only [pierde] <;> omega
    show antes o _ _ ↔ antes o _ _
    induction o with
    | nil => exact Iff.rfl
    | cons i is ih => simp only [antes, (k i).1, (k i).2, ih]
  · show 1 * 0 + (1 * h.obligados + (1 * h.bajoMinimo + 0)) ≤
      1 * h.sinCubrir + (1 * 0 + (1 * h.bajoMinimo + 0)) ↔ _
    omega
  · show 1 * 0 + (1 * (h.obligados + h.obligadosMas) + (1 * 0 + 0)) ≤
      1 * 0 + (1 * h.obligados + (1 * h.bajoMinimo + 0)) ↔ _
    omega

end Estudio59
