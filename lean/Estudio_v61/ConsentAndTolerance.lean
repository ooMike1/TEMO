import Estudio_v08.Silencio
import Estudio_v61.WordsWithSeveralSenses
import Estudio_v61.Dictionary

/-!
# Study v0.61 · Consent and tolerance

In v0.08 the silence of everyone shows that everyone accepts exactly when everyone is reliable:
whoever does not accept objects (`Estudio08.cuando_el_silencio_acredita_acuerdo`). The synthesis
words that result with «acceptance» in English, Spanish, Catalan and French and with 承諾 in
Japanese; German and Chinese use the word for consent (*Zustimmung*, 同意), which there means
only «accept». The word for consent, which every synthesis uses for v0.13 («the one who consents
pays»), also means «not to oppose» in Catalan and French. This module shows what the silence
result would say if it were worded with that word.

1. **By sense.** Silence gives consent in every group, whatever its members are like, if and only
   if consent means «not to oppose».
2. **«Accept».** With consent as acceptance, the result of v0.08 stands.
3. **Broad reading.** Worded with the Catalan or French word for consent and read broadly, every
   silence would be a consent, and the conditions of v0.08 would drop out. In English, Spanish,
   German, Chinese and Japanese the word means only «accept», and v0.08 stands under every
   reading.
-/

namespace Estudio61

/-- The senses of «consent» on people: «accept» and «not to oppose»; any other sense is open. -/
def consentSentido {P : Type} (acepta objeta : P → Bool) (otro : Sentido → P → Prop) :
    Sentido → P → Prop
  | .accept, p => acepta p = true
  | .tolerate, p => objeta p = false
  | s, p => otro s p

/-- If every reliable person who does not accept objects, and nobody objects, everyone consents. -/
def SilencioDa {P : Type} (fiable acepta objeta : P → Bool) (consiente : P → Prop) : Prop :=
  (∀ p, fiable p = true → acepta p = false → objeta p = true) → (∀ p, objeta p = false) →
    ∀ p, consiente p

theorem consentimiento_por_sentido :
    (∀ s : Sentido,
      (∀ {P : Type} (fiable acepta objeta : P → Bool) (otro : Sentido → P → Prop),
        SilencioDa fiable acepta objeta (consentSentido acepta objeta otro s)) ↔ s = .tolerate) ∧
    (∀ {P : Type} (fiable : P → Bool),
      (∀ acepta objeta : P → Bool,
        SilencioDa fiable acepta objeta (consentSentido acepta objeta (fun _ _ => False) .accept)) ↔
      ∀ p, fiable p = true) ∧
    ((∀ l : Lengua, Cubre .consent l .tolerate →
        ∀ {P : Type} (fiable acepta objeta : P → Bool) (otro : Sentido → P → Prop),
          SilencioDa fiable acepta objeta (Amplia (consentSentido acepta objeta otro) (Cubre .consent l))) ∧
     (∀ l : Lengua, Cubre .consent l .tolerate ↔ (l = .ca ∨ l = .fr)) ∧
     ∀ l : Lengua, (l = .en ∨ l = .es ∨ l = .de ∨ l = .zh ∨ l = .ja) → junta .consent l = [.accept]) := by
  refine ⟨fun s => ⟨fun h => ?_, ?_⟩, fun fiable => Estudio08.cuando_el_silencio_acredita_acuerdo fiable,
    ⟨fun l hl _ _ _ _ _ _ sil p => ⟨.tolerate, hl, sil p⟩, fun l => by cases l <;> decide,
      by rintro l (rfl | rfl | rfl | rfl | rfl) <;> rfl⟩⟩
  · have hc := h (P := Unit) (fun _ => false) (fun _ => false) (fun _ => false) (fun _ _ => False)
      (fun _ h _ => nomatch h) (fun _ => rfl) ()
    revert hc
    cases s <;> first | (intro; rfl) | (intro hc; exact nomatch hc)
  · rintro rfl _ _ _ _ _ _ sil p
    exact sil p

end Estudio61
