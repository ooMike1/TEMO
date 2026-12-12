import Estudio_v16.Menu
import Estudio_v15.Ejemplo

/- Estudio v0.16 · Un ejemplo de relevancia local con los daños de la v0.14 y nd = 4: la molestia
   en el nivel 1, el dolor intenso en el 4 y la muerte f en el 3 (f + 1). Para quien lo sufre, el
   dolor intenso es más grave que la muerte más corta. -/
namespace Estudio16
open Estudio11 Estudio14

-- Dos niveles son cercanos si ninguno pasa del doble del otro.
abbrev cerca (a b : Nat) : Prop := a ≤ 2 * b ∧ b ≤ 2 * a

-- Relevancia local, al estilo de Voorhoeve: entre daños cercanos se suman los niveles, como en
-- la v0.15; entre daños alejados pasa delante el más grave, sea cual sea el número.
abbrev localEj (x y : Nat × Dano) : Prop :=
  0 < x.1 ∧ (cerca (nivel 4 x.2) (nivel 4 y.2) ∧ Estudio15.porSuma 4 x y ∨ 2 * nivel 4 y.2 < nivel 4 x.2)

-- El régimen cumple el número, la gravedad y los pasos entre muertes. Una muerte que quita tres
-- unidades o más pasa delante de cualquier número de dolores intensos, y cualquier otro daño,
-- delante de cualquier número de molestias. Salvar a cuatro de un dolor intenso, a dos de una
-- muerte que quita dos unidades o a uno de una que quita tres forma un ciclo: el régimen no es
-- transitivo y de ese menú no puede elegirse nada con la elección binaria y alfa.
theorem el_ejemplo_local :
    Numero localEj ∧ Gravedad (graveEj 4) localEj ∧ PasosEntreMuertes localEj Dano.muerte ∧
    (∀ f m, 2 ≤ f → 0 < m →
      localEj (1, .muerte f) (m, .dolor) ∧ ¬ localEj (m, .dolor) (1, .muerte f)) ∧
    (∀ d m, d ≠ .molestia → 0 < m →
      localEj (1, d) (m, .molestia) ∧ ¬ localEj (m, .molestia) (1, d)) ∧
    ¬ Transitiva localEj ∧
    ∀ elige, Binaria localEj elige → Alfa elige → ∀ z ∈ [(4, .dolor), (2, .muerte 1), (1, .muerte 2)],
      ¬ elige [(4, .dolor), (2, .muerte 1), (1, .muerte 2)] z := by
  obtain ⟨-, n, g, p, -⟩ := Estudio15.tender_a_infinito_es_sumar 4 (by decide)
  refine ⟨fun d m k hk l => ⟨Nat.lt_trans hk l, .inl ⟨by dsimp only; omega, n d m k hk l⟩⟩,
    fun k d e hk h => ⟨hk, ?_⟩, fun f k hk => ?_, fun f m hf hm => ?_, fun d m hd hm => ?_,
    fun t => (by decide : ¬ localEj (4, .dolor) (1, .muerte 2))
      (t (4, .dolor) (2, .muerte 1) (1, .muerte 2) (by decide) (by decide)),
    fun elige b a => sin_maximo_no_hay_eleccion localEj elige b a _ fun z hz => ?_⟩
  · have h' : nivel 4 e < nivel 4 d := h
    show cerca (nivel 4 d) (nivel 4 e) ∧ Estudio15.porSuma 4 (k, d) (k, e) ∨ 2 * nivel 4 e < nivel 4 d
    by_cases c : 2 * nivel 4 e < nivel 4 d
    · exact .inr c
    · exact .inl ⟨⟨by omega, by omega⟩, g k d e hk h⟩
  · obtain ⟨m, hm, q⟩ := p f k hk
    exact ⟨m, hm, hm, .inl ⟨by simp only [cerca, nivel]; omega, q⟩⟩
  · simp only [localEj, cerca, Estudio15.porSuma, nivel]; omega
  · cases d <;> first | exact absurd rfl hd | (simp only [localEj, cerca, Estudio15.porSuma, nivel]; omega)
  · simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact ⟨_, .tail _ (.tail _ (.head _)), by decide⟩
    · exact ⟨_, .head _, by decide⟩
    · exact ⟨_, .tail _ (.head _), by decide⟩

end Estudio16
