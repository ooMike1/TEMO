import Estudio_v39.QuienResponde
import Estudio_v58.GapAndNeededPower
import Estudio_v59.PayingWithoutKnowing

/-!
# Study v0.59 · How much protection can be paid for without forcing anyone who harms nobody

Two things can be charged without asking anyone what the protection is worth to them: what
they owe for the harm they did (`debe`, v0.38), and the value of the natural scarcity that
they keep for themselves (`escaso`, v0.56). The rest has to be asked for, with the limits of
the previous module.

1. **The ceiling.** A cost can be covered without forcing anyone if and only if it does not
   exceed four sources together: debts for harm, natural scarcity, the lowest value for each
   person, and what conscience adds. Whatever exceeds that is taken from somebody who
   neither owes it nor gets it back, by their own measure.
2. **How many are forced.** With an equal fee, nobody is if and only if the fee does not
   exceed what each one owes plus what it is worth to them. Raising the fee never lowers
   that number, and adding sources never raises it.
3. **Fines dry up.** The sanction that covers every case collects nothing. Whoever lives on
   fines needs victims, and the sanction that collects the most always leaves some.
4. **Two readings of "do not subjugate" (N3).** Being charged without having accepted may
   count as being forced always, or only when the fee exceeds the advantage. Both spare the
   outsiders of v0.39, and they differ exactly on who gains by it and has not accepted.
-/

namespace Estudio59

/-- A rule under which nobody pays more than they owe plus what the protection is worth to
    them. -/
def NadieForzado {n : Nat} (R : Regla n) (L H : Int) (debido : Fin n → Int) : Prop :=
  ∀ r i, R.paga r i ≤ debido i + (if R.disfruta r i then valora L H (r i) else 0)

/-- With an equal fee `c`, how many pay more than `tope`: what they owe plus what the
    protection is worth to them. -/
def forzados {n : Nat} (c : Nat) (tope : Perdidas n) : Nat :=
  suma fun i => if tope i < c then 1 else 0

/-- What a sanction `s` collects if whoever is not deterred by it always pays it. -/
def multas (s : Nat) (cs : List Estudio58.Caso) : Nat := s * Estudio58.descubiertos s cs

/-- Reading by acceptance: a fee may be charged only to those who accepted it. -/
def porAcuerdo (_ : Nat) (m : Estudio39.Miembro) : Prop := m.acuerdo = true

/-- Reading by advantage: also to those who take part and gain at least what they pay. -/
def porVentaja (c : Nat) (m : Estudio39.Miembro) : Prop :=
  m.acuerdo = true ∨ (m.participa = true ∧ c ≤ m.beneficio)

private theorem sumaZ_mas : ∀ {n : Nat} (x y : Fin n → Int),
    sumaZ (fun i => x i + y i) = sumaZ x + sumaZ y
  | 0,     _, _ => rfl
  | _ + 1, x, y => by
    simp only [sumaZ, sumaZ_mas (fun i => x i.succ) fun i => y i.succ]; omega

private theorem suma_cero : ∀ {n : Nat} (x : Perdidas n), suma x = 0 ↔ ∀ i, x i = 0
  | 0,     _ => ⟨fun _ i => i.elim0, fun _ => rfl⟩
  | _ + 1, x => by
    have ih := suma_cero fun i => x i.succ
    simp only [suma]
    constructor
    · intro h i
      exact Fin.cases (by omega) (fun j => ih.mp (by omega) j) i
    · intro h
      rw [h 0, ih.mpr fun i => h i.succ]

private theorem suma_crece {n : Nat} {x y : Perdidas n} (h : NoPeor x y) : suma x ≤ suma y := by
  simpa [ponderado] using (ponderado fun _ => 1).respeta x y h

private theorem multas_cero {s : Nat} {cs : List Estudio58.Caso}
    (h : Estudio58.poderNecesario cs ≤ s) : multas s cs = 0 := by
  have k := (Estudio58.hueco_y_poder_necesario.1.1 s cs).mpr h
  have : cs.filter (fun c => !decide (Estudio58.Cubierto s c)) = [] :=
    List.filter_eq_nil_iff.mpr fun c hc => by simp [k c hc]
  simp [multas, Estudio58.descubiertos, this]

/-- (1) Let `debe` be what each one owes for harm and `escaso` the natural scarcity each one
        keeps. Some rule covers the cost `C` while everyone keeps enjoying the protection,
        lying pays to nobody without `conciencia`, and nobody is forced, if and only if `C`
        does not exceed the debts, the scarcity, and the ceiling of the previous module.
    (2) With an equal fee `c`, nobody is forced if and only if no one's `tope` is below `c`.
        The number of people forced never falls when the fee rises, and never rises when
        what people owe, keep, or value rises.
    (3) The sanction that covers every case collects nothing. Some sanction collects
        something if and only if some gap exceeds one unit, and then the sanction that
        collects the most leaves some case uncovered.
    (4) Neither reading of N3 charges an outsider. Whoever may be charged by acceptance may
        also be charged by advantage, and the difference is exactly whoever takes part,
        gains at least what they pay, and has not accepted. -/
theorem fuentes_sin_forzar :
    (∀ {n : Nat} (L H C : Int) (debe escaso : Fin n → Int) (conciencia : Fin n → Bool), L ≤ H →
      ((∃ R : Regla n, (∀ r, SigueDisfrutando R r) ∧
          (∀ i, conciencia i = false → MentirNoConviene R L H i) ∧
          NadieForzado R L H (fun i => debe i + escaso i) ∧ Cubre R C) ↔
        C ≤ sumaZ debe + sumaZ escaso + topeConciencia L H conciencia)) ∧
    ((∀ {n : Nat} (c : Nat) (tope : Perdidas n), forzados c tope = 0 ↔ ∀ i, c ≤ tope i) ∧
      (∀ {n : Nat} (c c' : Nat) (tope : Perdidas n), c ≤ c' →
        forzados c tope ≤ forzados c' tope) ∧
      (∀ {n : Nat} (c : Nat) (tope tope' : Perdidas n), NoPeor tope tope' →
        forzados c tope' ≤ forzados c tope)) ∧
    ((∀ (s : Nat) (cs : List Estudio58.Caso), Estudio58.poderNecesario cs ≤ s →
        multas s cs = 0) ∧
      (∀ cs : List Estudio58.Caso,
        (∃ s, 0 < multas s cs) ↔ 1 < Estudio58.poderNecesario cs) ∧
      (∀ (s : Nat) (cs : List Estudio58.Caso), 1 < Estudio58.poderNecesario cs →
        (∀ t, multas t cs ≤ multas s cs) → ∃ c ∈ cs, ¬ Estudio58.Cubierto s c)) ∧
    (∀ (c : Nat) (m : Estudio39.Miembro),
      (0 < c → Estudio39.esAjeno m → ¬ porAcuerdo c m ∧ ¬ porVentaja c m) ∧
      (porAcuerdo c m → porVentaja c m) ∧
      (porVentaja c m ∧ ¬ porAcuerdo c m ↔
        m.participa = true ∧ c ≤ m.beneficio ∧ m.acuerdo = false)) := by
  have hay : ∀ cs : List Estudio58.Caso,
      (∃ s, 0 < multas s cs) ↔ 1 < Estudio58.poderNecesario cs := by
    intro cs
    constructor
    · rintro ⟨s, hs⟩
      refine Classical.byContradiction fun h => ?_
      by_cases h1 : 1 ≤ s
      · rw [multas_cero (by omega)] at hs; exact Nat.lt_irrefl 0 hs
      · have : s = 0 := by omega
        simp [multas, this] at hs
    · intro h
      refine ⟨1, Nat.pos_of_ne_zero fun h0 => ?_⟩
      have : ∀ c ∈ cs, Estudio58.Cubierto 1 c := by
        simpa [multas, Estudio58.descubiertos] using h0
      have := (Estudio58.hueco_y_poder_necesario.1.1 1 cs).mp this
      omega
  refine ⟨fun {n} L H C debe escaso conciencia hLH => ⟨?_, fun hC => ?_⟩,
    ⟨fun c tope => ?_, fun c c' tope h => ?_, fun c tope tope' h => ?_⟩,
    ⟨fun _ _ => multas_cero, hay, fun s cs h hmax => ?_⟩, fun c m => ⟨?_, .inl, ?_⟩⟩
  · rintro ⟨R, hs, hm, hf, hC⟩
    let R' : Regla n := ⟨R.disfruta, fun r i => R.paga r i - (debe i + escaso i)⟩
    have h := (pagar_sin_saber.2.2.1 L H conciencia hLH).1 R' (todosMucho n) (hs _)
      (fun r i => by
        have : R.paga r i ≤ debe i + escaso i +
          (if R.disfruta r i then valora L H (r i) else 0) := hf r i
        simp only [queda, R']; omega)
      fun i hi r b => by
        have := hm i hi r b
        simp only [queda, R'] at this ⊢; omega
    have e : sumaZ (R.paga (todosMucho n)) =
        sumaZ (R'.paga (todosMucho n)) + (sumaZ debe + sumaZ escaso) := by
      rw [← sumaZ_mas debe, ← sumaZ_mas]
      exact congrArg sumaZ (funext fun i => by simp only [R']; omega)
    unfold Cubre at hC; omega
  · obtain ⟨R, hs, hp, hm, e⟩ := (pagar_sin_saber.2.2.1 L H conciencia hLH).2
    refine ⟨⟨R.disfruta, fun r i => R.paga r i + (debe i + escaso i)⟩, hs, fun i hi r b => ?_,
      fun r i => ?_, ?_⟩
    · have := hm i hi r b
      simp only [queda] at this ⊢; omega
    · have := hp r i
      simp only [queda] at this ⊢; omega
    · show C ≤ sumaZ fun i => R.paga (todosMucho n) i + (debe i + escaso i)
      rw [sumaZ_mas, sumaZ_mas, e]; omega
  · rw [forzados, suma_cero]
    exact forall_congr' fun i => by split <;> omega
  · exact suma_crece fun i => by show ite _ _ _ ≤ ite _ _ _; split <;> split <;> omega
  · exact suma_crece fun i => by
      have := h i
      show ite _ _ _ ≤ ite _ _ _
      split <;> split <;> omega
  · obtain ⟨t, ht⟩ := (hay cs).mpr h
    refine Classical.byContradiction fun k => ?_
    have : ∀ c ∈ cs, Estudio58.Cubierto s c := fun c hc =>
      Classical.byContradiction fun k' => k ⟨c, hc, k'⟩
    have h0 := multas_cero ((Estudio58.hueco_y_poder_necesario.1.1 s cs).mp this)
    have := hmax t
    omega
  · rintro hc ⟨h1, h2, h3⟩
    simp [porAcuerdo, porVentaja, h1, h2]
  · simp only [porAcuerdo, porVentaja]
    cases m.acuerdo <;> simp

end Estudio59
