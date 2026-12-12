import Estudio_v11.Clase

/- Estudio v0.12 · ¿Justifica la reparación que la clase impida sumar?
   Una carga (n, d): n personas sufren cada una un daño de tipo d. `grave d e`: para quien
   los sufre, d es más grave que e. `cap d`: cuántos daños de tipo d puede compensar del todo
   quien elige, con sus medios. Compensar del todo es dejar a la persona, a su propio juicio,
   no peor que si no hubiera sufrido el daño. `cap d = 0` si el daño no admite compensación,
   como la muerte, si lo vivido durante el daño no puede compensarse o si faltan medios. -/

namespace Estudio12

open Estudio11

variable {D : Type}

-- Compensación: si todos los afectados pueden quedar compensados del todo, la carga no es
-- peor que otra que deja a alguien sin compensar.
abbrev Compensacion (cap : D → Nat) (peor : Nat × D → Nat × D → Prop) : Prop :=
  ∀ x y : Nat × D, 0 < x.1 → x.1 ≤ cap x.2 → cap y.2 < y.1 → ¬ peor x y

-- Monotonía: un daño más grave nunca es más fácil de compensar del todo.
abbrev Monotona (grave : D → D → Prop) (cap : D → Nat) : Prop :=
  ∀ a b, grave a b → cap a ≤ cap b

-- Orden por claves: primero la clave k; a igual clave, la relación r.
abbrev lex {α : Type} (k : α → Nat) (r : α → α → Prop) (x y : α) : Prop :=
  k y < k x ∨ (k y = k x ∧ r x y)

theorem lex_transitiva {α : Type} (k : α → Nat) (r : α → α → Prop)
    (t : ∀ x y z, r x y → r y z → r x z) :
    ∀ x y z, lex k r x y → lex k r y z → lex k r x z := by
  intro x y z h₁ h₂
  rcases h₁ with l₁ | ⟨e₁, r₁⟩ <;> rcases h₂ with l₂ | ⟨e₂, r₂⟩
  · exact .inl (by omega)
  · exact .inl (by omega)
  · exact .inl (by omega)
  · exact .inr ⟨by omega, t _ _ _ r₁ r₂⟩

-- Primero, si alguien queda sin compensar; después, el número; a igual número, la gravedad.
abbrev compensarPrimero (grave : D → D → Prop) (cap : D → Nat) : Nat × D → Nat × D → Prop :=
  lex (fun x => min 1 (x.1 - cap x.2)) (lex Prod.fst fun x y => grave x.2 y.2)

-- Primero, si el daño no admite ninguna compensación; después, como el anterior.
abbrev irreparablePrimero (grave : D → D → Prop) (cap : D → Nat) : Nat × D → Nat × D → Prop :=
  lex (fun x => 1 - min 1 (cap x.2)) (compensarPrimero grave cap)

-- Si se admiten la gravedad y la compensación, un daño más grave nunca es más fácil de
-- compensar: con tantas personas como admite el más grave, las dos premisas chocarían.
theorem compensacion_exige_monotonia (grave : D → D → Prop) (cap : D → Nat)
    (peor : Nat × D → Nat × D → Prop) (g : Gravedad grave peor) (c : Compensacion cap peor) :
    Monotona grave cap := fun a b h =>
  Nat.not_lt.mp fun l => c (cap a, a) (cap a, b) (Nat.lt_of_le_of_lt (Nat.zero_le _) l)
    (Nat.le_refl _) l (g _ a b (Nat.lt_of_le_of_lt (Nat.zero_le _) l) h)

-- Con monotonía, «primero compensar» cumple las cuatro premisas.
theorem compensarPrimero_cumple (grave : D → D → Prop) (cap : D → Nat)
    (tg : ∀ a b c, grave a b → grave b c → grave a c) (hm : Monotona grave cap) :
    Transitiva (compensarPrimero grave cap) ∧ Numero (compensarPrimero grave cap) ∧
      Gravedad grave (compensarPrimero grave cap) ∧
      Compensacion cap (compensarPrimero grave cap) := by
  refine ⟨lex_transitiva _ _ (lex_transitiva _ _ fun _ _ _ => tg _ _ _),
    fun d m n _ h => ?_, fun n a b _ h => ?_, ?_⟩
  · by_cases hc : min 1 (n - cap d) = min 1 (m - cap d)
    · exact .inr ⟨hc, .inl h⟩
    · exact .inl (by show min 1 (n - cap d) < min 1 (m - cap d); omega)
  · by_cases hc : min 1 (n - cap b) = min 1 (n - cap a)
    · exact .inr ⟨hc, .inr ⟨rfl, h⟩⟩
    · have := hm a b h
      exact .inl (by show min 1 (n - cap b) < min 1 (n - cap a); omega)
  · rintro ⟨m, a⟩ ⟨n, b⟩ h₀ hx hy (h | ⟨h, -⟩) <;> simp only at h hx hy <;> omega

-- Alcance exacto. Con una gravedad transitiva, completa o no, hay un régimen con número,
-- gravedad, transitividad y compensación exactamente cuando la compensación es monótona.
theorem alcance_de_la_compensacion (grave : D → D → Prop) (cap : D → Nat)
    (tg : ∀ a b c, grave a b → grave b c → grave a c) :
    (∃ peor : Nat × D → Nat × D → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad grave peor ∧ Compensacion cap peor) ↔ Monotona grave cap :=
  ⟨fun ⟨peor, _, _, g, c⟩ => compensacion_exige_monotonia grave cap peor g c,
    fun hm => ⟨_, compensarPrimero_cumple grave cap tg hm⟩⟩

-- Alcance de la reparación. Frente a un daño sin compensación posible, las premisas impiden
-- que m ≥ 2 daños de tipo e pesen más exactamente cuando los m pueden compensarse del todo.
theorem alcance_de_la_reparacion (grave : D → D → Prop) (cap : D → Nat)
    (tg : ∀ a b c, grave a b → grave b c → grave a c) (hm : Monotona grave cap)
    (d e : D) (hd : cap d = 0) (m : Nat) (h2 : 2 ≤ m) :
    (∀ peor : Nat × D → Nat × D → Prop, Transitiva peor → Numero peor →
      Gravedad grave peor → Compensacion cap peor → ¬ peor (m, e) (1, d)) ↔ m ≤ cap e := by
  refine ⟨fun h => Nat.not_lt.mp fun l => ?_, fun h peor _ _ _ c =>
    c (m, e) (1, d) (by show 0 < m; omega) h (by show cap d < 1; omega)⟩
  obtain ⟨t, n, g, c⟩ := compensarPrimero_cumple grave cap tg hm
  exact h _ t n g c (.inr ⟨by show min 1 (1 - cap d) = min 1 (m - cap e); omega,
    .inl (by show 1 < m; omega)⟩)

-- La clase de lo que no admite compensación queda separada, pero la compensación no decide
-- si impide sumar: hay regímenes con las cuatro premisas que lo impiden y otros que no.
theorem la_compensacion_no_decide_la_clase (grave : D → D → Prop) (cap : D → Nat)
    (tg : ∀ a b c, grave a b → grave b c → grave a c) (hm : Monotona grave cap)
    (d e : D) (hd : cap d = 0) (he : 0 < cap e) :
    Separadas grave (fun a => cap a = 0) ∧
      (∃ peor : Nat × D → Nat × D → Prop, Transitiva peor ∧ Numero peor ∧
        Gravedad grave peor ∧ Compensacion cap peor ∧
        RelevanciaDeClase (fun a => cap a = 0) peor) ∧
      ∃ peor : Nat × D → Nat × D → Prop, Transitiva peor ∧ Numero peor ∧
        Gravedad grave peor ∧ Compensacion cap peor ∧
        ¬ RelevanciaDeClase (fun a => cap a = 0) peor := by
  obtain ⟨t, nu, g, c⟩ := compensarPrimero_cumple grave cap tg hm
  refine ⟨fun a b (ha : cap a = 0) (hb : ¬ cap b = 0) h => hb (by have := hm b a h; omega),
    ⟨irreparablePrimero grave cap, lex_transitiva _ _ t, fun d m n hn h => .inr ⟨rfl, nu d m n hn h⟩,
      fun k a b hk h => ?_, ?_, ?_⟩,
    ⟨_, t, nu, g, c, fun r => r d e (cap e + 1) (Nat.succ_pos _) hd (by omega)
      (.inr ⟨by show min 1 (1 - cap d) = min 1 (cap e + 1 - cap e); omega,
        .inl (by show 1 < cap e + 1; omega)⟩)⟩⟩
  · by_cases hc : 1 - min 1 (cap b) = 1 - min 1 (cap a)
    · exact .inr ⟨hc, g k a b hk h⟩
    · have := hm a b h
      exact .inl (by show 1 - min 1 (cap b) < 1 - min 1 (cap a); omega)
  · rintro ⟨m, a⟩ ⟨k, b⟩ h₀ hx hy (h | ⟨-, h⟩)
    · simp only at h hx; omega
    · exact c _ _ h₀ hx hy h
  · rintro d' e' m - (hd' : cap d' = 0) (he' : ¬ cap e' = 0) (h | ⟨h, -⟩) <;> simp only at h <;> omega

end Estudio12
