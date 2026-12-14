/-!
# Study v0.58 · Judges without a State

Locke listed what is missing without a government: a common measure, an impartial judge,
and power to back the sentence. This module separates them.

**Revenge.** Someone does harm `h`. The victim returns what they felt. The author feels
that return through their own perception and accepts `h` as deserved. What is left over
(`exceso`) is answered with a new blow, and so on (`golpe`).

1. **A common measure ends it.** If both sides measure exactly, or accept a judge who
   does, the account is closed after the first return, without any force.
2. **Without it, it grows.** If everyone feels a blow as larger than it was, each blow is
   larger than the last, without limit.
3. **Forgiving works at once or never.** The exchange ends if and only if the first
   excess is let go.

**Networks of judges.** Several protection agencies settle their disputes by arbitration.
A member who ignores a ruling gains `ga` and loses `f`, the dealings with the network. One
who sells below the common price gains `gc`. A newcomer who enters against the network's
will gains `ge`. Cowen argues that a network able to keep the peace can also close the
market and become a State. Caplan and Stringham deny it.

4. **The dispute is about three numbers.** Every network that keeps the peace can also
   close the market if and only if neither `gc` nor `ge` exceeds `ga`. If one of them
   does, and it is not negative, some strength keeps the peace with an open market.
5. **If arbitration suits each member** (`ga < 0`), peace needs no common force.
-/

namespace Estudio58

/-- What the first author feels as too much: they did `h`, the victim returned what they
    felt, and the author feels that return in turn. -/
def exceso (percibe : Nat → Nat) (h : Nat) : Nat := percibe (percibe h) - h

/-- The blows that follow: each side returns what it felt. -/
def golpe (percibe : Nat → Nat) (h : Nat) : Nat → Nat
  | 0     => exceso percibe h
  | t + 1 => percibe (golpe percibe h t)

/-- Nobody in the network gains by ignoring a ruling. -/
def MantienePaz (ga f : Int) : Prop := ga < f

/-- Nobody gains by selling below the common price, nor by entering from outside. -/
def CierraMercado (gc ge f : Int) : Prop := gc < f ∧ ge < f

/-- (1) With an exact measure, nothing is left to answer.
    (2) If everyone feels a blow as larger than it was, the blows grow without limit.
    (3) Then the exchange ends, for a given tolerance, if and only if the first excess is
        let go.
    (4) Keeping the peace always allows closing the market if and only if `gc ≤ ga` and
        `ge ≤ ga`; some strength keeps the peace with an open market if and only if `ga`
        is smaller than one of the other two, and that one is not negative.
    (5) If `ga < 0`, the network keeps the peace without any common force, and it cannot
        close the market with it if undercutting or entering brings some gain. -/
theorem jueces_sin_estado :
    (∀ h t : Nat, golpe id h t = 0) ∧
    (∀ (percibe : Nat → Nat) (h : Nat), (∀ x, 0 < x → x < percibe x) → 0 < h →
      (∀ t, t + 2 ≤ golpe percibe h t ∧ golpe percibe h t < golpe percibe h (t + 1)) ∧
      ∀ tol, (∃ t, golpe percibe h t ≤ tol) ↔ exceso percibe h ≤ tol) ∧
    (∀ ga gc ge : Int,
      ((∀ f, MantienePaz ga f → CierraMercado gc ge f) ↔ gc ≤ ga ∧ ge ≤ ga) ∧
      ((∃ f, 0 ≤ f ∧ MantienePaz ga f ∧ ¬ CierraMercado gc ge f) ↔
        (ga < gc ∧ 0 ≤ gc) ∨ (ga < ge ∧ 0 ≤ ge))) ∧
    (∀ ga gc ge : Int, ga < 0 → MantienePaz ga 0 ∧
      (0 ≤ gc ∨ 0 ≤ ge → ¬ CierraMercado gc ge 0)) := by
  refine ⟨fun h t => ?_, fun percibe h hp hh => ?_, fun ga gc ge => ⟨⟨fun H => ?_, ?_⟩, ?_, ?_⟩,
    fun ga gc ge h => ⟨h, ?_⟩⟩
  · induction t with
    | zero => simp [golpe, exceso]
    | succ t ih => simpa [golpe] using ih
  · have base : h + 2 ≤ percibe (percibe h) := by
      have h1 := hp h hh
      have h2 := hp (percibe h) (by omega)
      omega
    have crece : ∀ t, t + 2 ≤ golpe percibe h t := by
      intro t
      induction t with
      | zero => simp only [golpe, exceso]; omega
      | succ t ih =>
        have := hp (golpe percibe h t) (by omega)
        simp only [golpe]; omega
    have sube : ∀ t, golpe percibe h t < golpe percibe h (t + 1) := fun t =>
      hp _ (by have := crece t; omega)
    refine ⟨fun t => ⟨crece t, sube t⟩, fun tol => ⟨?_, fun h0 => ⟨0, h0⟩⟩⟩
    rintro ⟨t, ht⟩
    have primero : ∀ t, exceso percibe h ≤ golpe percibe h t := by
      intro t
      induction t with
      | zero => exact Nat.le_refl _
      | succ t ih => exact Nat.le_trans ih (Nat.le_of_lt (sube t))
    exact Nat.le_trans (primero t) ht
  · have := H (ga + 1) (by unfold MantienePaz; omega)
    unfold CierraMercado at this; omega
  · unfold MantienePaz CierraMercado
    intro h f hf; omega
  · unfold MantienePaz CierraMercado
    rintro ⟨f, h⟩; omega
  · unfold MantienePaz CierraMercado
    rintro (h | h)
    · exact ⟨gc, by omega⟩
    · exact ⟨ge, by omega⟩
  · unfold CierraMercado; omega

end Estudio58
