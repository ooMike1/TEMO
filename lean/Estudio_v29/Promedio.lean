-- Estudio v0.29 · Lo que se espera.
-- Cada mundo tiene un peso, su frecuencia verdadera, y cada acto un valor en cada mundo. Lo que
-- se espera de un acto es la suma de peso por valor. Good probó en 1967 que, para quien decide
-- así, observar algo gratis antes de decidir nunca reduce lo que espera.

namespace Estudio29

/-- La suma de `f` sobre una lista. -/
def suma {O : Type} (f : O → Nat) : List O → Nat
  | [] => 0
  | o :: os => f o + suma f os

/-- Lo que se espera de un acto de valor `valor` en una lista de mundos. -/
def espera {W : Type} (peso valor : W → Nat) (c : List W) : Nat :=
  suma (fun w => peso w * valor w) c

private theorem suma_le {O : Type} {f g : O → Nat} :
    ∀ os : List O, (∀ o ∈ os, f o ≤ g o) → suma f os ≤ suma g os
  | [] => fun _ => Nat.le_refl 0
  | _ :: os => fun h => Nat.add_le_add (h _ (.head _)) (suma_le os fun x hx => h x (.tail _ hx))

private theorem suma_mul {O : Type} (f : O → Nat) (k : Nat) :
    ∀ os : List O, suma (fun o => f o * k) os = suma f os * k
  | [] => (Nat.zero_mul k).symm
  | o :: os => by
    show f o * k + suma (fun o => f o * k) os = (f o + suma f os) * k
    rw [suma_mul f k os, Nat.mul_comm (f o + suma f os) k, Nat.mul_add, Nat.mul_comm k (f o),
      Nat.mul_comm k (suma f os)]

private theorem iguala {a b c d : Nat} (ab : a ≤ b) (cd : c ≤ d) (e : a + c = b + d) :
    a = b ∧ c = d :=
  ⟨(Nat.lt_or_ge a b).elim (fun lt => absurd (Nat.lt_of_le_of_lt (Nat.le_of_eq e.symm)
      (Nat.add_lt_add_of_lt_of_le lt cd)) (Nat.lt_irrefl _)) (Nat.le_antisymm ab),
    (Nat.lt_or_ge c d).elim (fun lt => absurd (Nat.lt_of_le_of_lt (Nat.le_of_eq e.symm)
      (Nat.add_lt_add_of_le_of_lt ab lt)) (Nat.lt_irrefl _)) (Nat.le_antisymm cd)⟩

private theorem iguales {O : Type} {f g : O → Nat} :
    ∀ os : List O, (∀ o ∈ os, f o ≤ g o) → suma f os = suma g os → ∀ o ∈ os, f o = g o
  | [], _, _, _, h => nomatch h
  | x :: os, le, eq, o, mem => by
    have i := iguala (le x (.head _)) (suma_le os fun y hy => le y (.tail _ hy))
      (show f x + suma f os = g x + suma g os from eq)
    cases mem with
    | head => exact i.1
    | tail _ h => exact iguales os (fun y hy => le y (.tail _ hy)) i.2 o h

-- Tres mundos de igual peso. Sin saber nada, el acto seguro (false) vale 2 en todos; el
-- arriesgado (true) vale 5 en el segundo y 0 en los demás. Se puede llegar a saber si el mundo
-- es el tercero o uno de los otros dos.
inductive Tres where
  | uno
  | dos
  | tres

def valorDe : Bool → Tres → Nat
  | false, _ => 2
  | true, .dos => 5
  | true, _ => 0

def celdasDe : List (List Tres) := [[.uno, .dos], [.tres]]

def eligeDe : List Tres → Bool
  | [.tres] => false
  | _ => true

/-- (1) Good. Las celdas son lo que puede llegar a saberse. Quien sabe en qué celda está el mundo
real y elige en cada una un acto que ningún otro supera en ella no espera menos, en total, que
con cualquier acto elegido sin saberlo. (2) Pero saber puede empeorar el resultado en un mundo
concreto. En el ejemplo de los tres mundos, sin saber lo mejor es el acto seguro, que da 6 en
total; sabiendo, se esperan 7, y en el primer mundo se obtiene 0 en lugar de 2. -/
theorem saber_no_empeora_en_promedio :
    (∀ {W A : Type} (peso : W → Nat) (valor : A → W → Nat) (celdas : List (List W))
      (elige : List W → A),
      (∀ c ∈ celdas, ∀ a, espera peso (valor a) c ≤ espera peso (valor (elige c)) c) →
      ∀ a, suma (espera peso (valor a)) celdas ≤
        suma (fun c => espera peso (valor (elige c)) c) celdas) ∧
    ((∀ c ∈ celdasDe, ∀ a, espera (fun _ => 1) (valorDe a) c ≤
        espera (fun _ => 1) (valorDe (eligeDe c)) c) ∧
      (∀ a, suma (espera (fun _ => 1) (valorDe a)) celdasDe ≤
        suma (espera (fun _ => 1) (valorDe false)) celdasDe) ∧
      suma (espera (fun _ => 1) (valorDe false)) celdasDe = 6 ∧
      suma (fun c => espera (fun _ => 1) (valorDe (eligeDe c)) c) celdasDe = 7 ∧
      valorDe (eligeDe [.uno, .dos]) .uno < valorDe false .uno) := by
  refine ⟨fun _ _ _ _ optima a => suma_le _ fun c hc => optima c hc a,
    ⟨fun c hc a => ?_, fun a => ?_, by decide, by decide, by decide⟩⟩
  · cases hc with
    | head => cases a <;> decide
    | tail _ h =>
      cases h with
      | head => cases a <;> decide
      | tail _ h => nomatch h
  · cases a <;> decide

/-- `Favorece h a os o`: el resultado `o` es más frecuente, en proporción, entre los casos de la
hipótesis `h` que entre los de la `a`. Es el indicio de la v0.18. -/
abbrev Favorece {O : Type} (h a : O → Nat) (os : List O) (o : O) : Prop :=
  a o * suma h os < h o * suma a os

/-- (1) Si cada resultado posible es al menos tan frecuente, en proporción, con la hipótesis `h`
como con la `a`, lo es igual en todos: ninguna hipótesis encaja mejor que otra con todo lo que
podría pasar. (2) Si algún resultado favorece a `h`, algún otro favorece a `a`. -/
theorem ninguna_explica_todo_mejor {O : Type} (h a : O → Nat) (os : List O) :
    ((∀ o ∈ os, a o * suma h os ≤ h o * suma a os) →
      ∀ o ∈ os, a o * suma h os = h o * suma a os) ∧
    ((∃ o ∈ os, Favorece h a os o) → ∃ o ∈ os, Favorece a h os o) := by
  have todos : (∀ o ∈ os, a o * suma h os ≤ h o * suma a os) →
      ∀ o ∈ os, a o * suma h os = h o * suma a os := fun le =>
    iguales os le (by rw [suma_mul, suma_mul, Nat.mul_comm])
  refine ⟨todos, fun ⟨o, mem, fav⟩ => Decidable.byContradiction fun no => ?_⟩
  have e := todos (fun x hx => Nat.not_lt.mp fun lt => no ⟨x, hx, lt⟩) o mem
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_eq fav e.symm)

end Estudio29
