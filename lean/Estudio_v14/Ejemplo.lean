import Estudio_v14.Muerte
import Estudio_v12.Reparacion

/- Estudio v0.14 · Un ejemplo con una molestia, un dolor intenso pasajero y muertes que quitan 1, 2,
   3… unidades de futuro: la muerte f quita f + 1. `nivel nd` ordena los daños por gravedad para
   quien los sufre, con el dolor intenso en el nivel nd. Con nd = 4, el dolor intenso es más grave
   que la muerte más corta y menos que las demás: la muerte pesa por el futuro que quita. Con
   nd = 2, toda muerte es más grave que cualquier daño pasajero. -/
namespace Estudio14

open Estudio11 Estudio12

inductive Dano where
  | molestia
  | dolor
  | muerte (f : Nat)

def nivel (nd : Nat) : Dano → Nat
  | .molestia => 1
  | .dolor => nd
  | .muerte f => 3 * (f + 1)

abbrev graveEj (nd : Nat) (a b : Dano) : Prop := nivel nd b < nivel nd a

-- Medios para compensar del todo, como en la v0.12: 12 molestias, 3 dolores intensos y
-- ninguna muerte.
def capEj : Dano → Nat
  | .molestia => 12
  | .dolor => 3
  | .muerte _ => 0

theorem graveEj_transitiva (nd : Nat) : ∀ a b c, graveEj nd a b → graveEj nd b c → graveEj nd a c :=
  fun _ _ _ h₁ h₂ => Nat.lt_trans h₂ h₁

theorem privacionEj (nd : Nat) : Privacion (graveEj nd) Dano.muerte := fun f g h => by
  simp only [graveEj, nivel]; omega

-- Si la muerte pesa por el futuro que quita: (1) sin pasos entre muertes, la clase de las
-- muertes que quitan dos unidades o más admite un régimen, como en la v0.11; (2) con pasos, no;
-- (3) con pasos, la admite la clase de todo lo que es al menos tan grave como la muerte más
-- corta, que deja fuera la molestia; (4) en todo régimen con pasos, bastantes dolores intensos
-- superan a cualquier muerte; (5) si el dolor intenso puede compensarse, ningún régimen cumple
-- la gravedad y la compensación de la v0.12.
theorem el_ejemplo_de_la_privacion :
    (∃ peor : Nat × Dano → Nat × Dano → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad (graveEj 4) peor ∧ RelevanciaDeClase (fun d => 6 ≤ nivel 4 d) peor) ∧
    (¬ ∃ peor : Nat × Dano → Nat × Dano → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad (graveEj 4) peor ∧ PasosEntreMuertes peor Dano.muerte ∧
      RelevanciaDeClase (fun d => 6 ≤ nivel 4 d) peor) ∧
    (∃ peor : Nat × Dano → Nat × Dano → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad (graveEj 4) peor ∧ PasosEntreMuertes peor Dano.muerte ∧
      RelevanciaDeClase (fun d => 3 ≤ nivel 4 d) peor) ∧
    (∀ peor : Nat × Dano → Nat × Dano → Prop, Transitiva peor → Gravedad (graveEj 4) peor →
      PasosEntreMuertes peor Dano.muerte → ∀ F, ∃ m, 0 < m ∧ peor (m, .dolor) (1, .muerte F)) ∧
    ¬ ∃ peor : Nat × Dano → Nat × Dano → Prop, Gravedad (graveEj 4) peor ∧ Compensacion capEj peor := by
  have alcance := fun alta => alcance_de_la_clase_con_muertes (graveEj 4) alta (graveEj_transitiva 4)
    Dano.muerte (privacionEj 4)
  refine ⟨(alcance_de_la_clase (graveEj 4) _ (graveEj_transitiva 4)).2
      fun _ _ hd he h => he (by omega), fun h => ?_,
    (alcance _).2 ⟨fun _ _ hd he h => he (by omega), .inl fun f => by simp only [nivel]; omega⟩,
    fun peor t g p F => ?_, fun ⟨peor, g, c⟩ => ?_⟩
  · rcases ((alcance _).1 h).2 with h | h
    · exact (by decide : ¬ 6 ≤ nivel 4 (.muerte 0)) (h 0)
    · exact h 1 (by decide)
  · rcases F with _ | F
    · exact ⟨1, Nat.one_pos, g 1 .dolor (.muerte 0) Nat.one_pos (by decide)⟩
    · exact el_puente_de_las_muertes (graveEj 4) peor t g Dano.muerte p .dolor 0 (.inr (by decide))
        (F + 1) (Nat.succ_pos F) 1 Nat.one_pos
  · exact (by decide : ¬ capEj .dolor ≤ capEj (.muerte 0))
      (compensacion_exige_monotonia (graveEj 4) capEj peor g c .dolor (.muerte 0) (by decide))

-- Si toda muerte es más grave que cualquier daño pasajero, la clase de lo que es al menos tan
-- grave como la muerte más corta son exactamente las muertes; admite un régimen con pasos entre
-- muertes, y la compensación de la v0.12 es posible.
theorem el_ejemplo_de_la_interrupcion :
    (∀ d, 3 ≤ nivel 2 d ↔ ∃ f, d = .muerte f) ∧
    (∃ peor : Nat × Dano → Nat × Dano → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad (graveEj 2) peor ∧ PasosEntreMuertes peor Dano.muerte ∧
      RelevanciaDeClase (fun d => 3 ≤ nivel 2 d) peor) ∧
    ∃ peor : Nat × Dano → Nat × Dano → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad (graveEj 2) peor ∧ Compensacion capEj peor := by
  refine ⟨fun d => ?_,
    (alcance_de_la_clase_con_muertes (graveEj 2) _ (graveEj_transitiva 2) Dano.muerte
      (privacionEj 2)).2 ⟨fun _ _ hd he h => he (by omega), .inl fun f => by simp only [nivel]; omega⟩,
    (alcance_de_la_compensacion (graveEj 2) capEj (graveEj_transitiva 2)).2 fun a b h => ?_⟩
  · cases d with
    | molestia => exact ⟨fun h => absurd h (by decide), fun ⟨_, h⟩ => Dano.noConfusion h⟩
    | dolor => exact ⟨fun h => absurd h (by decide), fun ⟨_, h⟩ => Dano.noConfusion h⟩
    | muerte f => exact ⟨fun _ => ⟨f, rfl⟩, fun _ => by simp only [nivel]; omega⟩
  · cases a <;> cases b <;> simp only [graveEj, nivel, capEj] at h ⊢ <;> omega

end Estudio14
