import Estudio_v32.MenosMalo
import Estudio_v35.Choque

-- Estudio v0.37 · Decisiones colectivas: unanimidad (veto) y regla de mayoría (Condorcet).
-- Cuando un grupo debe elegir una única regla común sin unanimidad, exigir acuerdo de todos da un
-- privilegio oculto al punto de partida (statu quo), mientras que la regla de mayoría por pares
-- produce ciclos (Condorcet 1785), entrega el resultado a quien fija el orden de votación (poder
-- de agenda) y puede perjudicar a una minoría.

namespace Estudio37

/-- Tres votantes. -/
inductive Votante
  | v1 | v2 | v3

/-- Tres opciones comunes. -/
inductive Opcion
  | a | b | c

/-- Regla de unanimidad respecto a un punto de partida `s0`: sólo se cambia a `x` si todos los
votantes prefieren estrictamente `x` a `s0`. -/
def ganaPorUnanimidad {V O : Type} (pref : V → O → O → Prop) (s0 x : O) : Prop :=
  ∀ v, pref v x s0

/-- Mayoría simple entre tres votantes: al menos dos prefieren estrictamente `x` a `y`. -/
def mayoria (pref : Votante → Opcion → Opcion → Prop) (x y : Opcion) : Prop :=
  (pref .v1 x y ∧ pref .v2 x y) ∨
  (pref .v1 x y ∧ pref .v3 x y) ∨
  (pref .v2 x y ∧ pref .v3 x y)

/-- Perfil clásico de Condorcet:
v1: a > b > c; v2: b > c > a; v3: c > a > b. -/
def rangoCondorcet : Votante → Opcion → Nat
  | .v1, .a => 2 | .v1, .b => 1 | .v1, .c => 0
  | .v2, .b => 2 | .v2, .c => 1 | .v2, .a => 0
  | .v3, .c => 2 | .v3, .a => 1 | .v3, .b => 0

/-- Preferencias estrictas del perfil de Condorcet. -/
abbrev prefCondorcet (v : Votante) (x y : Opcion) : Prop :=
  rangoCondorcet v y < rangoCondorcet v x

/-- Ganador de un enfrentamiento binario por mayoría en el perfil de Condorcet. -/
def dueloCondorcet : Opcion → Opcion → Opcion
  | .a, .b => .a | .b, .a => .a
  | .b, .c => .b | .c, .b => .b
  | .c, .a => .c | .a, .c => .c
  | x,  _  => x

/-- Votación en dos rondas según agenda `(x, y)` y luego contra `z`: primero se enfrentan `x` e `y`,
y el ganador se enfrenta a `z`. -/
def agendaCondorcet (x y z : Opcion) : Opcion :=
  dueloCondorcet (dueloCondorcet x y) z

/-- Perfil con mayoría estable a favor de `a` (v1 y v2 prefieren `a > b`) y una minoría que pierde
(v3 prefiere `b > a`). -/
def rangoMayoria : Votante → Opcion → Nat
  | .v1, .a => 2 | .v1, .b => 1 | .v1, .c => 0
  | .v2, .a => 2 | .v2, .b => 1 | .v2, .c => 0
  | .v3, .b => 2 | .v3, .a => 1 | .v3, .c => 0

abbrev prefMayoria (v : Votante) (x y : Opcion) : Prop :=
  rangoMayoria v y < rangoMayoria v x

/-- (1) Veto y privilegio del punto de partida: si un solo votante no prefiere `x` al estado actual
`s0`, la unanimidad bloquea el cambio; y con las mismas preferencias, cambiar qué opción es el
punto de partida invierte qué cambios se bloquean. (2) Ciclo de Condorcet: en el perfil de
Condorcet los tres votantes tienen órdenes estrictos racionales, pero la mayoría cicla
(`a > b > c > a`) y no existe ningún ganador de Condorcet. (3) Poder oculto de la agenda: con los
mismos votos exactos, cambiar el orden de las dos votaciones hace ganar a `a`, a `b` o a `c`.
(4) Incluso sin ciclo, la regla de mayoría aprueba `a` sobre `b` aunque la minoría (`v3`) pierda
estrictamente. -/
theorem unanimidad_y_mayoria :
    (∀ {V O : Type} (pref : V → O → O → Prop) (s0 x : O),
      (∃ v, ¬ pref v x s0) → ¬ ganaPorUnanimidad pref s0 x) ∧
    (¬ ganaPorUnanimidad prefMayoria .b .a ∧ ¬ ganaPorUnanimidad prefMayoria .a .b) ∧
    ((∀ v, Estudio35.OrdenEstricto (prefCondorcet v)) ∧
      mayoria prefCondorcet .a .b ∧ mayoria prefCondorcet .b .c ∧ mayoria prefCondorcet .c .a ∧
      ¬ ∃ m, Estudio32.MejorConocido (fun _ => True) (mayoria prefCondorcet) m) ∧
    (agendaCondorcet .b .c .a = .a ∧ agendaCondorcet .c .a .b = .b ∧
      agendaCondorcet .a .b .c = .c) ∧
    (mayoria prefMayoria .a .b ∧ prefMayoria .v3 .b .a) := by
  have dA : mayoria prefCondorcet .a .b := .inr (.inl ⟨by decide, by decide⟩)
  have dB : mayoria prefCondorcet .b .c := .inl ⟨by decide, by decide⟩
  have dC : mayoria prefCondorcet .c .a := .inr (.inr ⟨by decide, by decide⟩)
  refine ⟨fun _ _ _ ⟨v, hv⟩ hu => hv (hu v),
    ⟨fun h => absurd (h .v3) (by decide), fun h => absurd (h .v1) (by decide)⟩,
    ⟨fun v => ⟨fun _ h => Nat.lt_irrefl _ h, fun _ _ _ h1 h2 => Nat.lt_trans h2 h1,
        fun x y hne => by
          cases v <;> cases x <;> cases y <;>
            first | exact absurd rfl hne | exact .inl (by decide) | exact .inr (by decide)⟩,
      dA, dB, dC, fun ⟨m, _, hns⟩ => ?_⟩,
    ⟨rfl, rfl, rfl⟩,
    ⟨.inl ⟨by decide, by decide⟩, by decide⟩⟩
  cases m
  · exact hns .c trivial dC
  · exact hns .a trivial dA
  · exact hns .b trivial dB

end Estudio37
