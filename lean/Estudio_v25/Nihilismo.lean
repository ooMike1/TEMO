/- Aceptar sin saber. Quien duda entre varias éticas da a cada una un peso entero. Con la vara de
   no obrar mal, una conducta suma los pesos de las éticas que cumple. El nihilismo leído como
   «nada está prohibido» lo cumple todo: es una ética uniforme, en el sentido de Ross (2006). Con
   la vara del valor, cada ética da a cada conducta un valor o ninguno. El nihilismo leído como
   «nada vale nada» no da ninguno, que es como lo define Ross. -/
namespace Estudio25

def puntos {C : Type} : List (Nat × (C → Bool)) → C → Nat
  | [], _ => 0
  | (p, cumple) :: resto, c => (if cumple c then p else 0) + puntos resto c

-- Valor esperado: si una ética no da valor, la suma queda sin valor.
def valor {C : Type} : List (Nat × (C → Option Nat)) → C → Option Nat
  | [], _ => some 0
  | (p, v) :: resto, c =>
    match v c, valor resto c with
    | some x, some y => some (p * x + y)
    | _, _ => none

-- Razones: una ética que no da valor no da razón a favor ni en contra, y no se suma.
def razones {C : Type} : List (Nat × (C → Option Nat)) → C → Nat
  | [], _ => 0
  | (p, v) :: resto, c => (v c).elim 0 (p * ·) + razones resto c

-- (1) La ética uniforme, con cualquier peso, no cambia qué conducta es mejor: puede dejarse
-- fuera al deliberar (Ross). (2) En un valor esperado, la ética sin valores deja sin valor toda
-- conducta, sea cual sea su peso: lo contagia todo (la objeción de MacAskill 2013). (3) Si no dar
-- valor es no dar razón, como argumenta Ross, añadirla no cambia nada.
theorem el_nihilismo_segun_como_se_cuente {C : Type} (p : Nat) (c c' : C) :
    (∀ L : List (Nat × (C → Bool)),
      puntos ((p, fun _ => true) :: L) c ≤ puntos ((p, fun _ => true) :: L) c' ↔
        puntos L c ≤ puntos L c') ∧
    (∀ L : List (Nat × (C → Option Nat)), valor ((p, fun _ => none) :: L) c = none) ∧
    (∀ L : List (Nat × (C → Option Nat)),
      razones ((p, fun _ => none) :: L) c ≤ razones ((p, fun _ => none) :: L) c' ↔
        razones L c ≤ razones L c') := by
  refine ⟨fun L => ?_, fun L => rfl, fun L => ?_⟩
  · show (if true = true then p else 0) + puntos L c ≤ (if true = true then p else 0) + puntos L c' ↔ _
    rw [if_pos rfl]
    constructor <;> intro <;> omega
  · show 0 + razones L c ≤ 0 + razones L c' ↔ _
    constructor <;> intro <;> omega

end Estudio25
