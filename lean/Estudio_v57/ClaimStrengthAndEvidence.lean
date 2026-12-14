import Estudio_v37.Mayoria

/-!
# Study v0.57 · What a datum can do to a premise

The study proves conditional statements: *if* the premises hold, *then* the
conclusion follows. This module fixes how real-world evidence bears on them.

1. **Three strengths of claim.** Over a list of cases, a pattern may hold
   *sometimes* (`puede`), *more often than not* (`suele`), or *always*
   (`siempre`). One failure refutes `siempre` whatever is still unseen, one
   success settles `puede`, and no run of successes ever settles `siempre`.
2. **When a sample settles a tendency.** With `a` cases in favor, `b` against,
   and `r` still unseen, `suele` is settled in favor if and only if `b + r < a`,
   and settled against if and only if `a + r ≤ b`. Otherwise it stays open.
3. **Refuting a premise refutes neither the theorem nor its conclusion.** If `P`
   is false, `P → C` still holds, while `C` may be true or false.
4. **An example: majority cycles (v0.37).** Of the `216` profiles of three
   voters with strict rankings of three options, exactly `12` cycle and the other
   `204` have a winner. The cycle proved in v0.37 is possible, yet it is not what
   usually happens even when every profile counts the same.
-/

namespace Estudio57

open Estudio37 (Opcion Votante)

/-- The pattern holds in every case. -/
abbrev siempre (casos : List Bool) : Prop := ∀ c ∈ casos, c = true

/-- The pattern holds in at least one case. -/
abbrev puede (casos : List Bool) : Prop := ∃ c ∈ casos, c = true

/-- The pattern holds in more cases than it fails. -/
abbrev suele (casos : List Bool) : Prop := casos.count false < casos.count true

/-- A strict ranking of the three options of v0.37, given by the position of
    `a`, `b`, and `c`. A lower position is preferred. -/
abbrev Orden := Nat × Nat × Nat

def posicion : Orden → Opcion → Nat
  | (a, _, _), .a => a
  | (_, b, _), .b => b
  | (_, _, c), .c => c

/-- The six strict rankings of three options. -/
def ordenes : List Orden :=
  [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]

/-- One ranking per voter. -/
abbrev Perfil := Orden × Orden × Orden

def ordenDe (p : Perfil) : Votante → Orden
  | .v1 => p.1
  | .v2 => p.2.1
  | .v3 => p.2.2

/-- Voter `v` prefers `x` to `y`. -/
def gana (p : Perfil) (v : Votante) (x y : Opcion) : Bool :=
  decide (posicion (ordenDe p v) x < posicion (ordenDe p v) y)

/-- `x` beats `y` by simple majority. -/
def vence (p : Perfil) (x y : Opcion) : Bool :=
  (gana p .v1 x y && gana p .v2 x y) ||
  (gana p .v1 x y && gana p .v3 x y) ||
  (gana p .v2 x y && gana p .v3 x y)

/-- The majority cycles in one direction or the other. -/
def cicla (p : Perfil) : Bool :=
  (vence p .a .b && vence p .b .c && vence p .c .a) ||
  (vence p .b .a && vence p .a .c && vence p .c .b)

/-- Some option beats the other two. -/
def hayGanador (p : Perfil) : Bool :=
  (vence p .a .b && vence p .a .c) || (vence p .b .a && vence p .b .c) ||
  (vence p .c .a && vence p .c .b)

/-- Every profile of three voters with strict rankings. -/
def perfiles : List Perfil :=
  ordenes.flatMap fun x => ordenes.flatMap fun y => ordenes.map fun z => (x, y, z)

/-- The profile of v0.37. -/
def perfilCondorcet : Perfil := ((0, 1, 2), (2, 0, 1), (1, 2, 0))

set_option maxRecDepth 8000 in
/-- (1) One failure refutes `siempre`, one success settles `puede`, and no sample
        settles `siempre`, whatever is still unseen.
    (2) A sample settles `suele` for every way of completing it with `r` unseen
        cases exactly when its margin exceeds them.
    (3) With a false premise the conditional theorem still holds, and its
        conclusion may be true or false.
    (4) `vence` is the majority rule of v0.37, the profile of v0.37 is among the
        `216`, exactly `12` cycle, and a profile cycles if and only if it has no
        winner: majority cycles can happen, but they are not the usual case. -/
theorem fuerza_de_la_afirmacion_y_datos :
    ((∀ obs resto : List Bool, false ∈ obs → ¬ siempre (obs ++ resto)) ∧
      (∀ obs resto : List Bool, true ∈ obs → puede (obs ++ resto)) ∧
      (∀ obs : List Bool, ∃ resto, ¬ siempre (obs ++ resto))) ∧
    (∀ (obs : List Bool) (r : Nat),
      ((∀ resto : List Bool, resto.length = r → suele (obs ++ resto)) ↔
        obs.count false + r < obs.count true) ∧
      ((∀ resto : List Bool, resto.length = r → ¬ suele (obs ++ resto)) ↔
        obs.count true + r ≤ obs.count false)) ∧
    ((∀ P C : Prop, ¬ P → P → C) ∧
      (∃ P C : Prop, ¬ P ∧ (P → C) ∧ C) ∧
      (∃ P C : Prop, ¬ P ∧ (P → C) ∧ ¬ C)) ∧
    ((∀ p x y, vence p x y = true ↔
        Estudio37.mayoria (fun v x y => posicion (ordenDe p v) x < posicion (ordenDe p v) y) x y) ∧
      (∀ v x y, Estudio37.prefCondorcet v x y ↔
        posicion (ordenDe perfilCondorcet v) x < posicion (ordenDe perfilCondorcet v) y) ∧
      perfilCondorcet ∈ perfiles ∧ cicla perfilCondorcet = true ∧
      perfiles.length = 216 ∧ (perfiles.map cicla).count true = 12 ∧
      (∀ p ∈ perfiles, cicla p = !hayGanador p) ∧
      puede (perfiles.map cicla) ∧ ¬ suele (perfiles.map cicla)) := by
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ⟨fun _ _ h p => absurd p h, ⟨False, True, id, fun _ => trivial, trivial⟩,
    ⟨False, False, id, id, id⟩⟩, ?_⟩
  · intro obs resto hf h
    exact absurd (h false (List.mem_append_left _ hf)) (by decide)
  · intro obs resto ht
    exact ⟨true, List.mem_append_left _ ht, rfl⟩
  · intro obs
    exact ⟨[false], fun h => absurd (h false (List.mem_append_right _ (by simp))) (by decide)⟩
  · intro obs r
    refine ⟨⟨fun h => ?_, fun h resto hr => ?_⟩, ⟨fun h => ?_, fun h resto hr => ?_⟩⟩
    · have := h (List.replicate r false) List.length_replicate
      simp only [suele, List.count_append, List.count_replicate] at this
      simpa using this
    · have := List.count_le_length (a := false) (l := resto)
      simp only [suele, List.count_append]
      omega
    · have := h (List.replicate r true) List.length_replicate
      simp only [suele, List.count_append, List.count_replicate] at this
      simpa using this
    · have := List.count_le_length (a := true) (l := resto)
      simp only [suele, List.count_append]
      omega
  · refine ⟨fun p x y => ?_, fun v x y => ?_, by decide, by decide, by decide, by decide, by decide,
      by decide, by decide⟩
    · simp [vence, gana, Estudio37.mayoria, or_assoc]
    · cases v <;> cases x <;> cases y <;> decide

end Estudio57
