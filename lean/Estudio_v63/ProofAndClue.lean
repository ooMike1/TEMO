import Estudio_v18.Saber

/-!
# Study v0.63 · When passing the test is at least a clue

A proof settles the matter; a clue only raises the share of those who feel (v0.18). A group is
described by four numbers: `sp` beings who feel and pass, `sf` who feel and fail, `np` who do not
feel and pass, `nf` who do neither. As in v0.18, who feels is supposed to be known by other means.
-/

namespace Estudio63

/-- Among those who pass, the share of those who feel is higher than in the whole group. -/
def PasarSube (sp sf np nf : Nat) : Prop := (sp + sf) * (sp + np) < sp * (sp + sf + np + nf)
/-- Among those who pass, the share is lower. -/
def PasarBaja (sp sf np nf : Nat) : Prop := sp * (sp + sf + np + nf) < (sp + sf) * (sp + np)
/-- Among those who fail, the share is higher than in the whole group. -/
def FallarSube (sp sf np nf : Nat) : Prop := (sp + sf) * (sf + nf) < sf * (sp + sf + np + nf)
/-- Among those who fail, the share is lower. -/
def FallarBaja (sp sf np nf : Nat) : Prop := sf * (sp + sf + np + nf) < (sp + sf) * (sf + nf)

/-- The test says nothing in this group: neither result moves the share. -/
def NoDiceNada (sp sf np nf : Nat) : Prop :=
  ¬ PasarSube sp sf np nf ∧ ¬ PasarBaja sp sf np nf ∧
  ¬ FallarSube sp sf np nf ∧ ¬ FallarBaja sp sf np nf

private theorem cruces (sp sf np nf : Nat) :
    (PasarSube sp sf np nf ↔ sf * np < sp * nf) ∧ (PasarBaja sp sf np nf ↔ sp * nf < sf * np) ∧
    (FallarSube sp sf np nf ↔ sp * nf < sf * np) ∧ (FallarBaja sp sf np nf ↔ sf * np < sp * nf) := by
  simp only [PasarSube, PasarBaja, FallarSube, FallarBaja, Nat.mul_add, Nat.add_mul,
    Nat.mul_comm sf sp]
  omega

private theorem nada_si_y_solo_si (sp sf np nf : Nat) :
    NoDiceNada sp sf np nf ↔ sf * np = sp * nf := by
  obtain ⟨a, b, c, d⟩ := cruces sp sf np nf
  simp only [NoDiceNada, a, b, c, d]
  omega

/-- (1) In one group, passing counts in favour exactly when failing counts against, and the other
        way round.
    (2) Where nobody passes, or everybody does, the test says nothing.
    (3) Put together `a` people who pass and `b` who fail, all of whom feel, with machines whose
        passing has nothing to do with feeling (`y * u = x * v`). Apart, the test says nothing in
        either group. Together, passing counts in favour exactly when people pass more often than
        the machines that do not feel, and against exactly when they pass less often. -/
theorem cuando_es_indicio :
    (∀ sp sf np nf : Nat,
      (PasarSube sp sf np nf ↔ FallarBaja sp sf np nf) ∧
      (PasarBaja sp sf np nf ↔ FallarSube sp sf np nf)) ∧
    (∀ s n : Nat, NoDiceNada 0 s 0 n ∧ NoDiceNada s 0 n 0) ∧
    ∀ a b x y u v : Nat, y * u = x * v →
      NoDiceNada a b 0 0 ∧ NoDiceNada x y u v ∧
      (PasarSube (a + x) (b + y) u v ↔ b * u < a * v) ∧
      (PasarBaja (a + x) (b + y) u v ↔ a * v < b * u) := by
  refine ⟨fun sp sf np nf => ?_, fun s n => ?_, fun a b x y u v h => ?_⟩
  · obtain ⟨p, q, r, s⟩ := cruces sp sf np nf
    exact ⟨p.trans s.symm, q.trans r.symm⟩
  · simp [nada_si_y_solo_si]
  · obtain ⟨p, q, _, _⟩ := cruces (a + x) (b + y) u v
    refine ⟨by simp [nada_si_y_solo_si], (nada_si_y_solo_si x y u v).mpr h, p.trans ?_, q.trans ?_⟩ <;>
      rw [Nat.add_mul, Nat.add_mul, h] <;> omega

-- Ten people and ten machines that feel nothing. While people pass more often (9 against 2),
-- passing counts in favour; when the machines pass as often, it says nothing; when they pass more
-- often (8 against 6), it counts against.
example : PasarSube 9 1 2 8 ∧ NoDiceNada 8 2 8 2 ∧ PasarBaja 6 4 8 2 := by
  unfold PasarSube NoDiceNada PasarSube PasarBaja FallarSube FallarBaja; decide

end Estudio63
