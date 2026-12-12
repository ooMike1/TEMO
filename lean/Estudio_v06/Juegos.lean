import Std

namespace Estudio06

-- Dos jugadores, una decisión binaria por escala. false identifica al primero.
abbrev Perfil := Bool × Bool
abbrev Pago := Perfil → Bool → Nat
def desviar (p : Perfil) (jugador accion : Bool) : Perfil :=
  if jugador then (p.1, accion) else (accion, p.2)
abbrev Nash (u : Pago) (p : Perfil) :=
  ∀ i a, u (desviar p i a) i ≤ u p i
abbrev Local (u : Pago) (p : Perfil) (i : Bool) :=
  ∀ a, u (desviar p i a) i ≤ u p i

theorem consistencia (u : Pago) (p : Perfil) :
    Nash u p ↔ Local u p false ∧ Local u p true := by
  constructor
  · intro h
    exact ⟨h false, h true⟩
  · intro h i
    cases i with
    | false => exact h.1
    | true => exact h.2

-- Un sistema prefiere coincidir; el otro, diferenciarse.
def acoplado (p : Perfil) (i : Bool) : Nat :=
  if i then (if p.1 = p.2 then 0 else 1) else (if p.1 = p.2 then 1 else 0)

def paso (p : Perfil) : Perfil := (p.2, !p.1)

theorem locales_incompatibles :
    (∀ x y : Bool, Local acoplado (x, y) false ↔ x = y) ∧
    (∀ x y : Bool, Local acoplado (x, y) true ↔ y = !x) ∧
    (∀ x y : Bool, ¬ Nash acoplado (x, y)) := by decide

theorem periodo_cuatro (p : Perfil) :
    paso (paso (paso (paso p))) = p ∧ paso p ≠ p ∧ paso (paso p) ≠ p := by
  obtain ⟨x, y⟩ := p
  cases x <;> cases y <;> decide

theorem sin_estabilizacion (p : Nat → Perfil) (dinamica : ∀ t, p (t+1) = paso (p t)) :
    ¬ ∃ t, ∀ n, t ≤ n → p n = p t := by
  rintro ⟨t, h⟩
  apply (periodo_cuatro (p t)).2.1
  exact (dinamica t).symm.trans (h (t+1) (Nat.le_succ t))

-- En el juego de coordinación cada jugador recibe 1 si las acciones coinciden.
def coordinar (p : Perfil) (_i : Bool) : Nat := if p.1 = p.2 then 1 else 0
abbrev Legitimo (p : Perfil) := p ≠ (true, true) -- veto de un tercero en este caso
theorem equilibrio_con_veto :
    Nash coordinar (false, false) ∧ Nash coordinar (true, true) ∧
    ¬ Legitimo (true, true) ∧
    (∀ i : Bool, coordinar (desviar (true, true) i false) i < coordinar (true, true) i) := by
  decide

-- Registro de tres personas distintas, cada una contada una vez por periodo.
-- La primera recibe el ahorro del nivel superior; las otras dos soportan la carga.
inductive Persona where | gestora | primera | segunda

def dano (p : Perfil) (tarde : Bool) : Persona → Nat
  | .gestora => if p.2 then 0 else 3
  | .primera | .segunda => if p.1 && tarde then 5 else 1

def totalPeriodo (p : Perfil) (t : Bool) :=
  dano p t .gestora + dano p t .primera + dano p t .segunda
def horizonte (p : Perfil) := totalPeriodo p false + totalPeriodo p true

theorem inversion_temporal :
    dano (true, true) true .gestora < dano (false, false) true .gestora ∧
    dano (false, false) true .primera < dano (true, true) true .primera ∧
    dano (false, false) true .segunda < dano (true, true) true .segunda ∧
    totalPeriodo (true, true) false < totalPeriodo (false, false) false ∧
    horizonte (false, false) < horizonte (true, true) := by decide

-- Ante la decisión superior true, la primera jugadora gana al adaptarse.
-- Dado el nuevo perfil, tampoco la segunda querría desviarse.
theorem mejora_local_empeora_horizonte :
    desviar (false, true) false true = (true, true) ∧
    coordinar (false, true) false < coordinar (true, true) false ∧
    Nash coordinar (true, true) ∧ horizonte (false, true) < horizonte (true, true) := by
  decide

end Estudio06
