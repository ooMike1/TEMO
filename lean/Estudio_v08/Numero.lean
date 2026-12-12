import Mathlib.Data.Finset.Card
import Mathlib.Logic.Equiv.Basic

namespace Estudio08

section Numero
variable {V : Type} [DecidableEq V]

-- «noPeor Y X»: rescatar al grupo Y no es peor que rescatar al grupo X.
-- «mejor Y X»: es estrictamente mejor. Todas las personas están en la misma
-- situación y cada plan se describe por el conjunto de personas que atiende.

-- Atender además a alguien sin dejar a nadie no empeora (regla de auxilio).
abbrev Ampliar (noPeor : Finset V → Finset V → Prop) : Prop := ∀ X Y, X ⊆ Y → noPeor Y X
-- Atender a b en lugar de a, en igual situación, no empeora (anonimato).
abbrev Sustituir (noPeor : Finset V → Finset V → Prop) : Prop :=
  ∀ X a b, a ∈ X → b ∉ X → noPeor (insert b (X.erase a)) X
-- Las comparaciones se encadenan.
abbrev Encadenar (noPeor : Finset V → Finset V → Prop) : Prop :=
  ∀ X Y Z, noPeor Z Y → noPeor Y X → noPeor Z X
-- Atender además a alguien es estrictamente mejor (auxilio obligatorio de v0.7).
abbrev Anadir (mejor : Finset V → Finset V → Prop) : Prop := ∀ X b, b ∉ X → mejor (insert b X) X
-- Lo que no es peor que algo mejor es mejor: el paso del equilibrio.
abbrev Combinar (noPeor mejor : Finset V → Finset V → Prop) : Prop :=
  ∀ X Y Z, noPeor Z Y → mejor Y X → mejor Z X

structure Comparacion (noPeor : Finset V → Finset V → Prop) : Prop where
  ampliar : Ampliar noPeor
  sustituir : Sustituir noPeor
  transitiva : Encadenar noPeor

theorem imagen_del_intercambio {X : Finset V} {a b : V} (ha : a ∈ X) (hb : b ∉ X) :
    X.image (Equiv.swap a b) = insert b (X.erase a) := by
  ext x
  simp only [Finset.mem_image, Finset.mem_insert, Finset.mem_erase]
  constructor
  · rintro ⟨y, hy, rfl⟩
    by_cases hya : y = a
    · subst hya; exact Or.inl (Equiv.swap_apply_left y b)
    · have hyb : y ≠ b := fun h => hb (h ▸ hy)
      rw [Equiv.swap_apply_of_ne_of_ne hya hyb]
      exact Or.inr ⟨hya, hy⟩
  · rintro (rfl | ⟨hxa, hxX⟩)
    · exact ⟨a, ha, Equiv.swap_apply_left a x⟩
    · have hxb : x ≠ b := fun h => hb (h ▸ hxX)
      exact ⟨x, hxX, Equiv.swap_apply_of_ne_of_ne hxa hxb⟩

-- La cláusula de sustitución se sigue del anonimato de v0.7 cuando la situación
-- es simétrica: permutar a las personas no altera la valoración de un plan.
theorem sustituir_desde_anonimato {noPeor : Finset V → Finset V → Prop}
    (anonimato : ∀ (π : Equiv.Perm V) X, noPeor (X.image π) X) : Sustituir noPeor := by
  intro X a b ha hb
  rw [← imagen_del_intercambio ha hb]
  exact anonimato _ X

theorem card_sustituir {X : Finset V} {a b : V} (ha : a ∈ X) (hb : b ∉ X) :
    (insert b (X.erase a)).card = X.card := by
  rw [Finset.card_insert_of_not_mem (fun h => hb (Finset.mem_of_mem_erase h)),
    Finset.card_erase_of_mem ha]
  have := Finset.card_pos.mpr ⟨a, ha⟩
  omega

theorem cardinal_es_comparacion : Comparacion (V := V) (fun Y X => X.card ≤ Y.card) where
  ampliar _ _ h := Finset.card_le_card h
  sustituir _ _ _ ha hb := (card_sustituir ha hb).ge
  transitiva _ _ _ h₁ h₂ := Nat.le_trans h₂ h₁

theorem hay_otra_persona {X Y : Finset V} (h : X.card < Y.card + (X \ Y).card) :
    ∃ b, b ∈ Y ∧ b ∉ X := by
  have h1 := Finset.card_sdiff_add_card_inter X Y
  have h2 := Finset.card_sdiff_add_card_inter Y X
  rw [Finset.inter_comm] at h2
  obtain ⟨b, hb⟩ := Finset.card_pos.mp (show 0 < (Y \ X).card by omega)
  exact ⟨b, (Finset.mem_sdiff.mp hb).1, (Finset.mem_sdiff.mp hb).2⟩

-- Punto común de los dos resultados: una propiedad de los planes que se
-- conserva al ampliar y al sustituir pasa de un plan a cualquier otro que
-- atienda al menos a tantas personas. Se sustituye una a una a las personas que
-- el primero atiende y el segundo no, y después se amplía.
theorem pasa_por_el_numero {Q : Finset V → Prop} (ampliar : ∀ X Y, X ⊆ Y → Q X → Q Y)
    (sustituir : ∀ X a b, a ∈ X → b ∉ X → Q X → Q (insert b (X.erase a))) :
    ∀ n (X Y : Finset V), (X \ Y).card = n → X.card ≤ Y.card → Q X → Q Y := by
  intro n
  induction n with
  | zero =>
    intro X Y hn _ hX
    rw [Finset.card_eq_zero, Finset.sdiff_eq_empty_iff_subset] at hn
    exact ampliar X Y hn hX
  | succ n ih =>
    intro X Y hn hle hX
    obtain ⟨a, ha⟩ : (X \ Y).Nonempty := by
      rw [← Finset.card_pos, hn]; exact Nat.succ_pos n
    obtain ⟨b, hbY, hbX⟩ := hay_otra_persona (X := X) (Y := Y) (by omega)
    have haX := (Finset.mem_sdiff.mp ha).1
    have hdiff : insert b (X.erase a) \ Y = (X \ Y).erase a := by
      ext x
      simp only [Finset.mem_sdiff, Finset.mem_insert, Finset.mem_erase]
      constructor
      · rintro ⟨rfl | ⟨hxa, hxX⟩, hxY⟩
        · exact absurd hbY hxY
        · exact ⟨hxa, hxX, hxY⟩
      · rintro ⟨hxa, hxX, hxY⟩
        exact ⟨Or.inr ⟨hxa, hxX⟩, hxY⟩
    exact ih (insert b (X.erase a)) Y
      (by rw [hdiff, Finset.card_erase_of_mem ha, hn]; rfl)
      (by rw [card_sustituir haX hbX]; exact hle) (sustituir X a b haX hbX hX)

-- Alcance exacto: con ampliar, sustituir y encadenar, «no peor» queda fijado
-- precisamente por el número de personas atendidas.
theorem el_numero_cuenta (X Y : Finset V) :
    (∀ noPeor, Comparacion noPeor → noPeor Y X) ↔ X.card ≤ Y.card :=
  ⟨fun h => h _ cardinal_es_comparacion,
   fun hle noPeor h => pasa_por_el_numero (Q := fun W => noPeor W X)
     (fun W Z hWZ hW => h.transitiva X W Z (h.ampliar W Z hWZ) hW)
     (fun W a b ha hb hW => h.transitiva X W _ (h.sustituir W a b ha hb) hW)
     _ X Y rfl hle (h.ampliar X X (Finset.Subset.refl X))⟩

-- Para «mejor» no hace falta encadenar: combinar hace el encadenamiento.
structure ComparacionEstricta (noPeor mejor : Finset V → Finset V → Prop) : Prop where
  ampliar : Ampliar noPeor
  sustituir : Sustituir noPeor
  anadir : Anadir mejor
  combinar : Combinar noPeor mejor

theorem salvar_a_mas_es_mejor (X Y : Finset V) :
    (∀ noPeor mejor, ComparacionEstricta noPeor mejor → mejor Y X) ↔ X.card < Y.card := by
  constructor
  · intro h
    exact h (fun Y X => X.card ≤ Y.card) (fun Y X => X.card < Y.card)
      { ampliar := cardinal_es_comparacion.ampliar
        sustituir := cardinal_es_comparacion.sustituir
        anadir := fun _ _ hb => by simp only [Finset.card_insert_of_not_mem hb]; omega
        combinar := fun _ _ _ h₁ h₂ => Nat.lt_of_lt_of_le h₂ h₁ }
  · intro hlt noPeor mejor h
    obtain ⟨b, _, hbX⟩ := hay_otra_persona (X := X) (Y := Y) (by omega)
    exact pasa_por_el_numero (Q := fun W => mejor W X)
      (fun W Z hWZ hW => h.combinar X W Z (h.ampliar W Z hWZ) hW)
      (fun W a c ha hc hW => h.combinar X W _ (h.sustituir W a c ha hc) hW)
      _ (insert b X) Y rfl (by rw [Finset.card_insert_of_not_mem hbX]; omega) (h.anadir X b hbX)

-- Sin encadenar, ampliar y sustituir no deciden entre atender a una persona o a dos.
theorem sin_transitividad_el_numero_no_cuenta :
    ∃ noPeor : Finset (Fin 3) → Finset (Fin 3) → Prop,
      Ampliar noPeor ∧ Sustituir noPeor ∧ ¬ noPeor {1, 2} {0} := by
  refine ⟨fun Y X => X ⊆ Y ∨ ∃ a b, a ∈ X ∧ b ∉ X ∧ Y = insert b (X.erase a),
    fun _ _ h => Or.inl h, fun _ a b ha hb => Or.inr ⟨a, b, ha, hb, rfl⟩, ?_⟩
  rintro (h | ⟨a, b, ha, _, igual⟩)
  · exact absurd (h (Finset.mem_singleton_self 0)) (by decide)
  · rw [Finset.mem_singleton] at ha
    subst ha
    have := congrArg Finset.card igual
    simp at this

-- Las otras dos premisas tampoco sobran. Sin sustituir, la inclusión cumple
-- ampliar y encadenar, pero no compara a dos personas distintas. Sin ampliar,
-- la igualdad de tamaño cumple sustituir y encadenar, pero no prefiere a dos
-- personas frente a una.
theorem sin_sustituir_o_sin_ampliar :
    (∃ noPeor : Finset (Fin 2) → Finset (Fin 2) → Prop,
      Ampliar noPeor ∧ Encadenar noPeor ∧ ¬ noPeor {1} {0}) ∧
    (∃ noPeor : Finset (Fin 2) → Finset (Fin 2) → Prop,
      Sustituir noPeor ∧ Encadenar noPeor ∧ ¬ noPeor {0, 1} {0}) :=
  ⟨⟨fun Y X => X ⊆ Y, fun _ _ h => h, fun _ _ _ h₁ h₂ => Finset.Subset.trans h₂ h₁,
     fun h => absurd (h (Finset.mem_singleton_self 0)) (by decide)⟩,
   ⟨fun Y X => X.card = Y.card, fun _ _ _ ha hb => (card_sustituir ha hb).symm,
     fun _ _ _ h₁ h₂ => h₂.trans h₁, by decide⟩⟩

-- Para «mejor» hace falta cada una de las cuatro premisas. Los tres primeros
-- contramodelos cumplen además encadenar: sin ampliar (igual tamaño y uno más),
-- sin sustituir (inclusión) y sin añadir (nada es mejor). El cuarto es una
-- lectura de Taurek: sólo es mejor atender a los mismos y a alguien más, y no es
-- peor todo lo que no atiende a menos de los mismos. Rechaza combinar, y sus
-- empates no se encadenan.
theorem cada_premisa_estricta_hace_falta :
    (∃ noPeor mejor : Finset (Fin 2) → Finset (Fin 2) → Prop, Sustituir noPeor ∧
      Encadenar noPeor ∧ Anadir mejor ∧ Combinar noPeor mejor ∧ ¬ mejor {0, 1} ∅) ∧
    (∃ noPeor mejor : Finset (Fin 3) → Finset (Fin 3) → Prop, Ampliar noPeor ∧
      Encadenar noPeor ∧ Anadir mejor ∧ Combinar noPeor mejor ∧ ¬ mejor {1, 2} {0}) ∧
    (∃ noPeor mejor : Finset (Fin 1) → Finset (Fin 1) → Prop, Ampliar noPeor ∧
      Sustituir noPeor ∧ Encadenar noPeor ∧ Combinar noPeor mejor ∧ ¬ mejor {0} ∅) ∧
    (∃ noPeor mejor : Finset (Fin 3) → Finset (Fin 3) → Prop, Ampliar noPeor ∧
      Sustituir noPeor ∧ Anadir mejor ∧ ¬ Encadenar noPeor ∧ ¬ mejor {1, 2} {0}) :=
  ⟨⟨fun Y X => X.card = Y.card, fun Y X => Y.card = X.card + 1,
      fun _ _ _ ha hb => (card_sustituir ha hb).symm, fun _ _ _ h₁ h₂ => h₂.trans h₁,
      fun _ _ hb => Finset.card_insert_of_not_mem hb, fun _ _ _ h₁ h₂ => h₁.symm.trans h₂,
      by decide⟩,
   ⟨fun Y X => X ⊆ Y, fun Y X => X ⊂ Y, fun _ _ h => h,
      fun _ _ _ h₁ h₂ => Finset.Subset.trans h₂ h₁, fun _ _ hb => Finset.ssubset_insert hb,
      fun _ _ _ h₁ h₂ => ssubset_of_ssubset_of_subset h₂ h₁, by decide⟩,
   ⟨fun Y X => X.card ≤ Y.card, fun _ _ => False, cardinal_es_comparacion.ampliar,
      cardinal_es_comparacion.sustituir, cardinal_es_comparacion.transitiva,
      fun _ _ _ _ h => h, id⟩,
   ⟨fun Y X => ¬ Y ⊂ X, fun Y X => X ⊂ Y, fun _ _ h => h.not_ssubset,
      fun _ _ _ ha hb h => absurd (Finset.card_lt_card h) (by rw [card_sustituir ha hb]; omega),
      fun _ _ hb => Finset.ssubset_insert hb,
      fun h => h {0, 1} {1, 2} {0} (by decide) (by decide) (by decide), by decide⟩⟩

-- Si «mejor» es la parte estricta de un «no peor» que se encadena, combinar se
-- cumple solo. Quien rechace combinar con esa lectura de «mejor» ha de rechazar
-- también encadenar.
omit [DecidableEq V] in
theorem empate_transitivo_combina {noPeor : Finset V → Finset V → Prop}
    (encadena : Encadenar noPeor) : Combinar noPeor fun Y X => noPeor Y X ∧ ¬ noPeor X Y :=
  fun X Y Z hZY ⟨hYX, nXY⟩ =>
    ⟨encadena X Y Z hZY hYX, fun hXZ => nXY (encadena Y Z X hXZ hZY)⟩

end Numero

end Estudio08
