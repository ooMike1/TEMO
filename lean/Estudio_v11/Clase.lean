/- Estudio v0.11 · ¿Justifica una diferencia de clase el escalón de la v0.10?
   Un daño es de un tipo d. Una carga (n, d): n personas sufren cada una un daño de tipo d.
   `grave d e`: para quien los sufre, el daño d es más grave que el e. No se supone que
   todos los tipos se comparen. `alta d`: el daño d es de la clase alta. -/
namespace Estudio11

variable {D : Type}

abbrev Transitiva (peor : Nat × D → Nat × D → Prop) : Prop :=
  ∀ x y z, peor x y → peor y z → peor x z

-- Con daños iguales, más personas es peor.
abbrev Numero (peor : Nat × D → Nat × D → Prop) : Prop :=
  ∀ d m n, 0 < n → n < m → peor (m, d) (n, d)

-- Con el mismo número de personas, un daño más grave es peor.
abbrev Gravedad (grave : D → D → Prop) (peor : Nat × D → Nat × D → Prop) : Prop :=
  ∀ n d e, 0 < n → grave d e → peor (n, d) (n, e)

-- Relevancia de clase: ningún número de daños de la clase baja es peor que un daño de
-- la clase alta.
abbrev RelevanciaDeClase (alta : D → Prop) (peor : Nat × D → Nat × D → Prop) : Prop :=
  ∀ d e m, 0 < m → alta d → ¬ alta e → ¬ peor (m, e) (1, d)

-- Separación: ningún daño de la clase baja es más grave que uno de la alta.
abbrev Separadas (grave : D → D → Prop) (alta : D → Prop) : Prop :=
  ∀ d e, alta d → ¬ alta e → ¬ grave e d

-- Si la clase bloquea la agregación, las clases tienen que estar separadas.
theorem separacion_necesaria (grave : D → D → Prop) (alta : D → Prop)
    (peor : Nat × D → Nat × D → Prop) (g : Gravedad grave peor)
    (r : RelevanciaDeClase alta peor) : Separadas grave alta :=
  fun d e hd he h => r d e 1 Nat.one_pos hd he (g 1 e d Nat.one_pos h)

-- Primero la clase; dentro de una misma clase, dominancia.
abbrev claseYDominancia (grave : D → D → Prop) (alta : D → Prop) (x y : Nat × D) : Prop :=
  (alta x.2 ∧ ¬ alta y.2) ∨
    ((alta x.2 ↔ alta y.2) ∧ y.1 ≤ x.1 ∧ (x.2 = y.2 ∨ grave x.2 y.2) ∧
      (y.1 < x.1 ∨ grave x.2 y.2))

-- Alcance exacto. Con una gravedad transitiva, completa o no, hay un régimen con número,
-- gravedad, transitividad y relevancia de clase exactamente cuando las clases están separadas.
theorem alcance_de_la_clase (grave : D → D → Prop) (alta : D → Prop)
    (tg : ∀ a b c, grave a b → grave b c → grave a c) :
    (∃ peor : Nat × D → Nat × D → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad grave peor ∧ RelevanciaDeClase alta peor) ↔ Separadas grave alta := by
  constructor
  · rintro ⟨peor, -, -, g, r⟩
    exact separacion_necesaria grave alta peor g r
  · intro s
    refine ⟨claseYDominancia grave alta, ?_, ?_, ?_, ?_⟩
    · rintro ⟨a, p⟩ ⟨b, q⟩ ⟨c, r⟩ h₁ h₂
      rcases h₁ with ⟨hp, hq⟩ | ⟨ipq, hba, epq, spq⟩ <;>
        rcases h₂ with ⟨hq', hr⟩ | ⟨iqr, hcb, eqr, sqr⟩
      · exact absurd hq' hq
      · exact .inl ⟨hp, fun hr => hq (iqr.2 hr)⟩
      · exact .inl ⟨ipq.2 hq', hr⟩
      · refine .inr ⟨ipq.trans iqr, Nat.le_trans hcb hba, ?_, ?_⟩
        · rcases epq with e₁ | g₁ <;> rcases eqr with e₂ | g₂
          · exact .inl (e₁.trans e₂)
          · exact .inr (by rw [e₁]; exact g₂)
          · exact .inr (by rw [← e₂]; exact g₁)
          · exact .inr (tg _ _ _ g₁ g₂)
        · rcases spq with l₁ | g₁
          · exact .inl (Nat.lt_of_le_of_lt hcb l₁)
          · rcases sqr with l₂ | g₂
            · exact .inl (Nat.lt_of_lt_of_le l₂ hba)
            · exact .inr (tg _ _ _ g₁ g₂)
    · exact fun _ _ _ _ h => .inr ⟨Iff.rfl, Nat.le_of_lt h, .inl rfl, .inl h⟩
    · intro n d e _ h
      by_cases hd : alta d <;> by_cases he : alta e
      · exact .inr ⟨⟨fun _ => he, fun _ => hd⟩, Nat.le_refl n, .inr h, .inr h⟩
      · exact .inl ⟨hd, he⟩
      · exact absurd h (s e d he hd)
      · exact .inr ⟨⟨fun x => absurd x hd, fun x => absurd x he⟩, Nat.le_refl n, .inr h, .inr h⟩
    · rintro d e m - hd he (⟨h, -⟩ | ⟨h, -⟩)
      · exact he h
      · exact he (h.2 hd)

-- Primero el número; a igual número, la gravedad.
abbrev numeroPrimero (grave : D → D → Prop) (x y : Nat × D) : Prop :=
  y.1 < x.1 ∨ (y.1 = x.1 ∧ grave x.2 y.2)

-- La relevancia de clase no se sigue de las demás premisas, aunque las clases estén
-- separadas: basta que cada clase tenga algún daño.
theorem la_clase_no_bloquea_por_si_sola (grave : D → D → Prop) (alta : D → Prop)
    (tg : ∀ a b c, grave a b → grave b c → grave a c) (d e : D) (hd : alta d) (he : ¬ alta e) :
    Transitiva (numeroPrimero grave) ∧ Numero (numeroPrimero grave) ∧
      Gravedad grave (numeroPrimero grave) ∧ ¬ RelevanciaDeClase alta (numeroPrimero grave) := by
  refine ⟨?_, fun _ _ _ _ h => .inl h, fun _ _ _ _ h => .inr ⟨rfl, h⟩,
    fun r => r d e 2 (by decide) hd he (.inl Nat.one_lt_two)⟩
  rintro ⟨a, p⟩ ⟨b, q⟩ ⟨c, r⟩ h₁ h₂
  rcases h₁ with l₁ | ⟨e₁, g₁⟩ <;> rcases h₂ with l₂ | ⟨e₂, g₂⟩
  · exact .inl (by omega)
  · exact .inl (by omega)
  · exact .inl (by omega)
  · exact .inr ⟨by omega, tg _ _ _ g₁ g₂⟩

-- Si la relevancia vale para un daño bajo e' frente a uno alto d', vale para cualquier
-- daño igual o menos grave que e' frente a cualquiera igual o más grave que d'.
theorem relevancia_monotona (grave : D → D → Prop) (peor : Nat × D → Nat × D → Prop)
    (t : Transitiva peor) (g : Gravedad grave peor) (d d' e e' : D)
    (hd : d = d' ∨ grave d d') (he : e = e' ∨ grave e' e)
    (r : ∀ m, 0 < m → ¬ peor (m, e') (1, d')) : ∀ m, 0 < m → ¬ peor (m, e) (1, d) := by
  intro m hm h
  have h₁ : peor (m, e') (1, d) := by
    rcases he with rfl | ge
    · exact h
    · exact t _ _ _ (g m e' e hm ge) h
  rcases hd with rfl | gd
  · exact r m hm h₁
  · exact r m hm (t _ _ _ h₁ (g 1 d d' Nat.one_pos gd))

-- La mayor clase separada dentro de los daños a un bien básico: los daños tales que todo
-- daño igual o más grave afecta a un bien básico.
abbrev mayorSeparada (grave : D → D → Prop) (basico : D → Prop) (d : D) : Prop :=
  ∀ e, (e = d ∨ grave e d) → basico e

theorem la_mayor_clase_separada (grave : D → D → Prop) (basico : D → Prop)
    (tg : ∀ a b c, grave a b → grave b c → grave a c) :
    Separadas grave (mayorSeparada grave basico) ∧
      (∀ d, mayorSeparada grave basico d → basico d) ∧
      ∀ alta : D → Prop, Separadas grave alta → (∀ d, alta d → basico d) →
        ∀ d, alta d → mayorSeparada grave basico d := by
  refine ⟨fun d e hd he ge => he fun f hf => ?_, fun d h => h d (.inl rfl), ?_⟩
  · rcases hf with ef | gf
    · rw [ef]; exact hd e (.inr ge)
    · exact hd f (.inr (tg _ _ _ gf ge))
  · intro alta s sub d hd e he
    rcases he with ed | ge
    · rw [ed]; exact sub d hd
    · exact sub e (Classical.byContradiction fun ne => s d e hd ne ge)

end Estudio11
