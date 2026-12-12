import Estudio_v20.Difusion

/- Estudio v0.21 · La tentación. Quien ha tomado con calma una resolución, como dejar de fumar, pasa
   por episodios en que le parece mejor abandonarla. En unos ha cambiado de verdad la situación, y
   abandonarla gana G para el fin que tenía con calma. En otros es una tentación, y abandonarla le
   hace perder L. Lo que siente en el momento es una señal, y una regla decide según la señal si
   la abandona. Cada episodio pasa de 0, lo que da mantener la resolución, a lo que da la regla:
   es la forma de las listas de la v0.20, con episodios de una persona en lugar de personas. -/
namespace Estudio21
open Estudio19 Estudio20

-- Una regla domina a mantener si no es peor en ningún episodio y es mejor en alguno.
abbrev Domina (e : Existentes) : Prop := NadiePierde e ∧ AlguienGana e

-- Si cada cambio real se siente igual que alguna tentación, ninguna regla que dependa de lo que
-- se siente domina a mantener: o abandona en una tentación, o no abandona en ningún cambio real.
-- Seguir siempre lo que se siente gana en total si G por los cambios reales supera a L por las
-- tentaciones. Si con calma se distinguen, esperar a la calma domina a mantener cuando hay algún
-- cambio real, siempre que esperar no cueste toda la ganancia (w menor que G).
theorem la_tentacion_no_se_ve (G L : Int) (hG : 0 < G) (hL : 0 < L) :
    (∀ {O : Type} (r : List (O × Bool)),
      (∀ x ∈ r, x.2 = true → ∃ y ∈ r, y.1 = x.1 ∧ y.2 = false) →
      ∀ regla : O → Bool, ¬ Domina (transmitir regla G L r)) ∧
    (∀ r : List (Unit × Bool), SumaSube (transmitir (fun _ => true) G L r) [] ↔
      ((r.map Prod.snd).count false : Int) * L < ((r.map Prod.snd).count true : Int) * G) ∧
    (∀ w, w < G → ∀ r : List (Bool × Bool), (∀ x ∈ r, x.1 = x.2) →
      true ∈ r.map Prod.snd → Domina (transmitir id (G - w) L r)) := by
  have dilema : ∀ {O : Type} (r : List (O × Bool)),
      (∀ x ∈ r, x.2 = true → ∃ y ∈ r, y.1 = x.1 ∧ y.2 = false) →
      ∀ regla : O → Bool, ¬ Personal (transmitir regla G L r) [] :=
    (la_voluntad_no_se_ve G L hG hL).1
  refine ⟨fun r par regla ⟨n, a⟩ => dilema r par regla ⟨n, a, fun _ m => nomatch m⟩,
    (la_voluntad_no_se_ve G L hG hL).2.2.1, fun w hw r igual hay => ⟨fun p hp => ?_, ?_⟩⟩
  · obtain ⟨⟨a, b⟩, hx, rfl⟩ := List.mem_map.mp hp
    have e : a = b := igual _ hx
    subst e
    cases a
    · simp
    · simp; omega
  · obtain ⟨⟨a, b⟩, hx, t⟩ := List.mem_map.mp hay
    have e : a = b := igual _ hx
    simp only at t
    subst e; subst t
    refine ⟨_, List.mem_map.mpr ⟨_, hx, rfl⟩, ?_⟩
    simp; omega

end Estudio21
