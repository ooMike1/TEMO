/-!
# Estudio v0.40 · ¿Quién vigila al vigilante? Jerarquía frente a reciprocidad

En cualquier organización finita de tamaño `n + 1`, una vigilancia puramente
jerárquica de arriba abajo (irreflexiva —nadie se vigila a sí mismo— y
transitiva) deja necesariamente al menos una cima sin vigilante alguno.
Además, con una sola posición sin autojuicio nadie puede vigilarla. En cambio,
a partir de 2 posiciones (`n + 2`), un ciclo de vigilancia recíproca vigila a
todas las autoridades sin que ninguna sea juez en su propia causa.
-/

namespace Estudio40

/-- Siguiente posición en un anillo de `n + 2` autoridades. -/
def sig (n : Nat) (i : Fin (n + 2)) : Fin (n + 2) :=
  if h : i.val + 1 < n + 2 then ⟨i.val + 1, h⟩ else ⟨0, Nat.zero_lt_succ (n + 1)⟩

/-- Relación de vigilancia recíproca en ciclo: cada autoridad vigila a la siguiente. -/
def vigilaReciproco (n : Nat) (i j : Fin (n + 2)) : Bool :=
  (sig n i).val == j.val

private theorem existe_cima_aux :
    ∀ (n : Nat) (vigila : Fin (n + 1) → Fin (n + 1) → Bool),
      (∀ i, vigila i i = false) →
      (∀ i j k, vigila i j = true → vigila j k = true → vigila i k = true) →
      ∃ cima : Fin (n + 1), ∀ x : Fin (n + 1), vigila x cima = false
  | 0, vigila, hirr, _ =>
      ⟨⟨0, Nat.zero_lt_succ 0⟩, fun x => by
        have hx : x = ⟨0, Nat.zero_lt_succ 0⟩ :=
          Fin.eq_of_val_eq (Nat.lt_one_iff.mp x.isLt)
        rw [hx]
        exact hirr _⟩
  | n + 1, vigila, hirr, htrans =>
      let vSub : Fin (n + 1) → Fin (n + 1) → Bool :=
        fun i j => vigila i.castSucc j.castSucc
      have hirrSub : ∀ i, vSub i i = false := fun i => hirr i.castSucc
      have htransSub : ∀ i j k, vSub i j = true → vSub j k = true → vSub i k = true :=
        fun i j k h1 h2 => htrans i.castSucc j.castSucc k.castSucc h1 h2
      let ⟨c, hc⟩ := existe_cima_aux n vSub hirrSub htransSub
      let ult : Fin (n + 2) := ⟨n + 1, Nat.lt_succ_self (n + 1)⟩
      match hult : vigila ult c.castSucc with
      | true =>
          ⟨ult, fun x =>
            match Nat.lt_or_eq_of_le (Nat.le_of_lt_succ x.isLt) with
            | Or.inl hx =>
                match hv : vigila x ult with
                | false => rfl
                | true =>
                    let x' : Fin (n + 1) := ⟨x.val, hx⟩
                    have hxeq : x'.castSucc = x := Fin.eq_of_val_eq rfl
                    have hv' : vigila x'.castSucc ult = true := by rw [hxeq]; exact hv
                    have hbad : vigila x'.castSucc c.castSucc = true :=
                      htrans _ _ _ hv' hult
                    have hgood : vigila x'.castSucc c.castSucc = false := hc x'
                    by rw [hbad] at hgood; exact absurd hgood (by decide)
            | Or.inr heq =>
                have hxeq : x = ult := Fin.eq_of_val_eq heq
                by rw [hxeq]; exact hirr ult⟩
      | false =>
          ⟨c.castSucc, fun x =>
            match Nat.lt_or_eq_of_le (Nat.le_of_lt_succ x.isLt) with
            | Or.inl hx =>
                let x' : Fin (n + 1) := ⟨x.val, hx⟩
                have hxeq : x'.castSucc = x := Fin.eq_of_val_eq rfl
                by rw [← hxeq]; exact hc x'
            | Or.inr heq =>
                have hxeq : x = ult := Fin.eq_of_val_eq heq
                by rw [hxeq]; exact hult⟩

/-- (1) Imposibilidad de la jerarquía estricta sin cima impune: en todo grupo
    finito de `n + 1` posiciones bajo vigilancia irreflexiva y transitiva,
    existe al menos una cima a la que nadie vigila.
    (2) Una autoridad única (`Fin 1`) sin autojuicio no puede ser vigilada.
    (3) Reciprocidad: en todo grupo de `n + 2` posiciones (al menos 2), el
    control recíproco es irreflexivo (nadie se juzga a sí mismo) y vigila a
    todas las posiciones sin dejar ninguna cima impune. -/
theorem jerarquia_exige_reciprocidad :
    (∀ (n : Nat) (vigila : Fin (n + 1) → Fin (n + 1) → Bool),
      (∀ i, vigila i i = false) →
      (∀ i j k, vigila i j = true → vigila j k = true → vigila i k = true) →
      ∃ cima : Fin (n + 1), ∀ x : Fin (n + 1), vigila x cima = false) ∧
    (∀ (vigila : Fin 1 → Fin 1 → Bool),
      (∀ i, vigila i i = false) →
      ∀ x : Fin 1, vigila x ⟨0, Nat.zero_lt_succ 0⟩ = false) ∧
    (∀ (n : Nat),
      (∀ i : Fin (n + 2), vigilaReciproco n i i = false) ∧
      (∀ j : Fin (n + 2), ∃ i : Fin (n + 2), vigilaReciproco n i j = true)) := by
  refine ⟨existe_cima_aux, ?_, ?_⟩
  · intro vigila hirr x
    have hx : x = ⟨0, Nat.zero_lt_succ 0⟩ :=
      Fin.eq_of_val_eq (Nat.lt_one_iff.mp x.isLt)
    rw [hx]
    exact hirr _
  · intro n
    refine ⟨?_, ?_⟩
    · intro i
      unfold vigilaReciproco sig
      split
      · next hlt =>
          have hne : i.val + 1 ≠ i.val := Nat.succ_ne_self i.val
          exact beq_false_of_ne hne
      · next hge =>
          have hi : i.val = n + 1 :=
            Nat.le_antisymm (Nat.le_of_lt_succ i.isLt) (Nat.le_of_lt_succ (Nat.not_lt.mp hge))
          have hne : 0 ≠ i.val := by rw [hi]; exact (Nat.succ_ne_zero n).symm
          exact beq_false_of_ne hne
    · intro j
      cases j with
      | mk jv hj =>
        cases jv with
        | zero =>
            refine ⟨⟨n + 1, Nat.lt_succ_self (n + 1)⟩, ?_⟩
            dsimp [vigilaReciproco, sig]
            split
            · next hbad => exact absurd hbad (Nat.lt_irrefl _)
            · exact beq_self_eq_true 0
        | succ k =>
            refine ⟨⟨k, Nat.lt_trans (Nat.lt_succ_self k) hj⟩, ?_⟩
            dsimp [vigilaReciproco, sig]
            split
            · exact beq_self_eq_true (k + 1)
            · next hbad => exact absurd hj hbad

end Estudio40
