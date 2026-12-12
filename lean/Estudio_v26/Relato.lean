/- El relato. Quien tiene una experiencia la sabe (v0.18); los demás sólo oyen su relato. Donde H
   es verdadera, a casos tienen la experiencia y a' no; donde no, b y b'. De cada K casos, cuentan
   la experiencia r1 si la tuvieron y r0 si no la tuvieron; K se cancela y no aparece. -/
namespace Estudio26

-- (1) Un relato que se haría igual sin la experiencia no es indicio. (2) Si la experiencia no es
-- indicio de H, el relato tampoco. (3) Si se cuenta más con la experiencia que sin ella, el relato
-- es indicio si y sólo si la experiencia lo es. (4) Si la experiencia no es más frecuente donde H
-- es falsa, el cociente de frecuencias del relato no supera el de la experiencia: tras cancelar los
-- totales, que se suponen positivos, eso es la desigualdad del enunciado.
theorem el_relato_no_vale_mas_que_la_experiencia (a a' b b' r1 r0 : Nat) :
    (r1 = r0 → (b * r1 + b' * r0) * (a + a') = (a * r1 + a' * r0) * (b + b')) ∧
    (b * (a + a') = a * (b + b') → (b * r1 + b' * r0) * (a + a') = (a * r1 + a' * r0) * (b + b')) ∧
    (r0 < r1 → ((b * r1 + b' * r0) * (a + a') < (a * r1 + a' * r0) * (b + b') ↔
      b * (a + a') < a * (b + b'))) ∧
    (b * (a + a') ≤ a * (b + b') → (a * r1 + a' * r0) * b ≤ a * (b * r1 + b' * r0)) := by
  -- Las dos sumas difieren en r1 y r0 por X = b·a' e Y = a·b'.
  have id : (b * r1 + b' * r0) * (a + a') + (r1 * (a * b') + r0 * (b * a')) =
      (a * r1 + a' * r0) * (b + b') + (r1 * (b * a') + r0 * (a * b')) := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm, Nat.mul_assoc, Nat.mul_left_comm]
    omega
  have e : b * (a + a') = a * b + b * a' ∧ a * (b + b') = a * b + a * b' := by
    constructor <;> simp only [Nat.mul_add, Nat.mul_comm]
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · subst h; omega
  · have : b * a' = a * b' := by omega
    rw [this] at id; omega
  · have cruz : ∀ r1 r0 X Y : Nat, r0 < r1 → (r1 * X + r0 * Y < r1 * Y + r0 * X ↔ X < Y) := by
      intro r1 r0 X Y lt
      obtain ⟨d, rfl⟩ : ∃ d, r1 = r0 + (d + 1) := ⟨r1 - r0 - 1, by omega⟩
      rw [Nat.add_mul r0 (d + 1) X, Nat.add_mul r0 (d + 1) Y]
      constructor
      · intro l
        have hl : (d + 1) * X < (d + 1) * Y := by omega
        rcases Nat.lt_or_ge X Y with lt | ge
        · exact lt
        · exact absurd hl (Nat.not_lt.mpr (Nat.mul_le_mul_left (d + 1) ge))
      · intro l
        have : (d + 1) * X < (d + 1) * Y := Nat.mul_lt_mul_of_pos_left l (Nat.succ_pos d)
        omega
    have ⟨e1, e2⟩ := e
    rw [show (b * r1 + b' * r0) * (a + a') < (a * r1 + a' * r0) * (b + b') ↔
        r1 * (b * a') + r0 * (a * b') < r1 * (a * b') + r0 * (b * a') from
        ⟨fun _ => by omega, fun _ => by omega⟩, cruz r1 r0 _ _ h, e1, e2]
    constructor <;> intro <;> omega
  · have k : b * a' * r0 ≤ a * b' * r0 := Nat.mul_le_mul_right r0 (by omega)
    have e1 : a * r1 * b = a * (b * r1) := by rw [Nat.mul_assoc, Nat.mul_comm r1 b]
    have e2 : a' * r0 * b = b * a' * r0 := by
      rw [Nat.mul_assoc, Nat.mul_comm r0 b, ← Nat.mul_assoc, Nat.mul_comm a' b]
    rw [Nat.add_mul, Nat.mul_add, e1, e2, ← Nat.mul_assoc a b' r0]
    omega

end Estudio26
