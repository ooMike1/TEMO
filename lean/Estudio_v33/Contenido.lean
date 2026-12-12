import Estudio_v33.Autoridad

-- Estudio v0.33 · Lo que la lógica no fija.
-- La coherencia y la objetividad dicen qué no puede dar autoridad, pero no qué cuenta como bien. Aquí
-- se ve con modelos pequeños, que no dependen de quién juzga.

namespace Estudio33

/-- Beneficio de cada opción de Carla, con una medida común y un máximo único. -/
def beneficio (x : Bool) : Nat := if x then 2 else 1

/-- (1) Dos morales coherentes pueden discrepar: una manda a Carla dar el pan a Bruno, que sufre más
hambre, y otra, a Ana, a quien lo prometió primero. (2) Un privilegio que tiene uno solo y que nunca
manda cosas contrarias no está enfrentado. (3) Con una medida común y un máximo único, «el máximo
beneficio» no está enfrentado; (4) con un empate, sí. (5) Una moral que manda no golpear a nadie, ni
siquiera para defenderse, es coherente. -/
theorem lo_que_no_fija_la_logica :
    (Coherente (fun j x => j = Persona.carla ∧ x = false) (!·) ∧
      Coherente (fun j x => j = Persona.carla ∧ x = true) (!·)) ∧
    (∀ {P A : Type} (a : P) (manda : P → A → Prop) (contraria : A → A),
      (∀ j x, manda j x → ¬ manda j (contraria x)) →
      ¬ Enfrentados (fun i j x => i = a ∧ manda j x) contraria) ∧
    ¬ Enfrentados (fun (_ _ : Persona) x => ∀ y, beneficio y ≤ beneficio x) (!·) ∧
    Enfrentados (fun (_ _ : Persona) (x : Bool) => ∀ y : Bool, (fun _ => 1) y ≤ (fun _ => 1) x)
      (!·) ∧
    Coherente (fun (_ : Persona) (golpear : Bool) => golpear = false) (!·) := by
  refine ⟨⟨fun _ _ ⟨_, hx⟩ ⟨_, hx'⟩ => (by subst hx; exact nomatch hx'),
      fun _ _ ⟨_, hx⟩ ⟨_, hx'⟩ => (by subst hx; exact nomatch hx')⟩,
    fun _ _ _ coh ⟨_, _, j, x, ⟨_, h⟩, _, h'⟩ => coh j x h h', ?_,
    ⟨.ana, .bruno, .carla, true, fun _ => Nat.le_refl 1, fun _ => Nat.le_refl 1⟩,
    fun _ _ hx h => (by subst hx; exact nomatch h)⟩
  rintro ⟨_, _, _, x, h, h'⟩
  cases x
  · exact absurd (h true) (by decide)
  · exact absurd (h' true) (by decide)

end Estudio33
