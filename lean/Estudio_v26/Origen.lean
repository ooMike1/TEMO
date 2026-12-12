/- Estudio v0.26 · ¿Es la intuición indicio de algo más grande? Se consideran varios casos posibles
   sin saber cuál es el real. En cada caso, una afirmación H es verdadera o falsa: por ejemplo, que
   un acto es malo con independencia de toda aprobación. Cada caso tiene un origen, la historia
   evolutiva y cultural que formó a quien juzga. `n h o` cuenta los casos con H = h y origen o, y
   `g h o` dice si en ellos se tiene la intuición. -/
namespace Estudio26

def suma {O : Type} : List O → (O → Nat) → Nat
  | [], _ => 0
  | o :: os, g => g o + suma os g

variable {O : Type}

abbrev total (os : List O) (n : Bool → O → Nat) (h : Bool) : Nat := suma os (n h)

abbrev con (os : List O) (n : Bool → O → Nat) (g : Bool → O → Bool) (h : Bool) : Nat :=
  suma os fun o => if g h o then n h o else 0

-- La intuición es indicio de H si es más frecuente donde H es verdadera, como en la v0.18.
abbrev Indicio (os : List O) (n : Bool → O → Nat) (g : Bool → O → Bool) : Prop :=
  con os n g false * total os n true < con os n g true * total os n false

-- El origen no sigue a la verdad: cada origen es igual de frecuente donde H es verdadera y donde no.
abbrev Independiente (os : List O) (n : Bool → O → Nat) : Prop :=
  ∀ o ∈ os, n true o * total os n false = n false o * total os n true

-- La intuición sale sólo del origen: con el mismo origen, no cambia con H.
abbrev SoloDelOrigen (g : Bool → O → Bool) : Prop := g true = g false

theorem suma_igual (L : List O) (a b : O → Nat) (A B : Nat) (h : ∀ o ∈ L, a o * B = b o * A) :
    suma L a * B = suma L b * A := by
  induction L with
  | nil => show 0 * B = 0 * A; rw [Nat.zero_mul, Nat.zero_mul]
  | cons o t ih =>
    show (a o + suma t a) * B = (b o + suma t b) * A
    rw [Nat.add_mul, Nat.add_mul, h o (List.mem_cons_self ..),
      ih fun x hx => h x (List.mem_cons_of_mem _ hx)]

theorem suma_mayor (L : List O) (a b : O → Nat) (A B : Nat) (h : suma L b * A < suma L a * B) :
    ∃ o ∈ L, b o * A < a o * B := by
  induction L with
  | nil =>
    have : 0 * A < 0 * B := h
    rw [Nat.zero_mul, Nat.zero_mul] at this
    exact absurd this (Nat.lt_irrefl 0)
  | cons o t ih =>
    rcases Nat.lt_or_ge (b o * A) (a o * B) with lt | ge
    · exact ⟨o, List.mem_cons_self .., lt⟩
    · have h' : (b o + suma t b) * A < (a o + suma t a) * B := h
      rw [Nat.add_mul, Nat.add_mul] at h'
      have ⟨x, hx, lx⟩ := ih (by omega)
      exact ⟨x, List.mem_cons_of_mem _ hx, lx⟩

-- El dilema de Street en frecuencias. (1) Si la intuición sale sólo del origen y el origen no sigue
-- a la verdad, la intuición es igual de frecuente donde H es verdadera y donde no: no es indicio a
-- favor ni en contra. (2) Si sale sólo del origen y es indicio, algún origen que la produce es más
-- frecuente donde H es verdadera: el origen sigue a la verdad.
theorem el_dilema_del_origen (os : List O) (n : Bool → O → Nat) (g : Bool → O → Bool) :
    (SoloDelOrigen g → Independiente os n →
      con os n g false * total os n true = con os n g true * total os n false) ∧
    (SoloDelOrigen g → Indicio os n g →
      ∃ o ∈ os, g true o = true ∧ n false o * total os n true < n true o * total os n false) := by
  refine ⟨fun s ind => ?_, fun s ind => ?_⟩
  · refine (suma_igual os _ _ (total os n true) (total os n false) fun o ho => ?_).symm
    show (if g true o then n true o else 0) * _ = (if g false o then n false o else 0) * _
    rw [← s]
    by_cases e : g true o = true
    · rw [if_pos e, if_pos e]; exact ind o ho
    · rw [if_neg e, if_neg e, Nat.zero_mul, Nat.zero_mul]
  · have ⟨o, ho, lt⟩ := suma_mayor os _ _ (total os n true) (total os n false) ind
    rw [← s] at lt
    by_cases e : g true o = true
    · rw [if_pos e, if_pos e] at lt; exact ⟨o, ho, e, lt⟩
    · rw [if_neg e, if_neg e, Nat.zero_mul, Nat.zero_mul] at lt; exact absurd lt (Nat.lt_irrefl 0)

-- La tercera salida: si la intuición responde a la verdad y no sólo al origen, puede ser indicio
-- aunque el origen no siga a la verdad.
theorem si_la_intuicion_responde_a_la_verdad :
    Independiente [()] (fun _ _ => 1) ∧ Indicio [()] (fun _ _ => 1) (fun h _ => h) ∧
    ¬ SoloDelOrigen (fun (h : Bool) (_ : Unit) => h) :=
  ⟨fun _ _ => rfl, by decide, fun e => Bool.noConfusion (show true = false from congrFun e ())⟩

end Estudio26
