import Estudio_v14.Muerte

/- Estudio v0.16 · ¿Puede la muerte quedar fuera de la suma si se renuncia a la transitividad?
   Una carga (n, d): n personas sufren cada una un daño de tipo d. `peor x y`: la carga x es
   peor que la y. `muerte f`: morir perdiendo f + 1 unidades de futuro, como en la v0.14. -/
namespace Estudio16
open Estudio11 Estudio14

variable {D : Type}

-- Sin transitividad, la clase no cambia. Si una clase que impide sumar contiene una muerte,
-- las contiene todas: las más cortas porque los pasos entre muertes no pueden cruzar la
-- frontera de la clase; las más largas por la privación y la separación. Sin unidad mínima,
-- lo contiene todo. Es la v0.14 sin la transitividad.
theorem la_clase_sin_transitividad (grave : D → D → Prop) (alta : D → Prop)
    (peor : Nat × D → Nat × D → Prop) (g : Gravedad grave peor) (muerte : Nat → D)
    (pr : Privacion grave muerte) (p : PasosEntreMuertes peor muerte)
    (r : RelevanciaDeClase alta peor) (F : Nat) (hF : alta (muerte F)) :
    (∀ f, alta (muerte f)) ∧ ((∀ e, ∃ f, e = muerte f ∨ grave e (muerte f)) → ∀ e, alta e) := by
  have baja : ∀ d f, f + d = F → alta (muerte f) := by
    intro d
    induction d with
    | zero => intro f h; rw [show f = F by omega]; exact hF
    | succ d ih =>
      intro f h
      refine Classical.byContradiction fun hf => ?_
      obtain ⟨m, hm, q⟩ := p f 1 Nat.one_pos
      exact r _ _ m hm (ih (f + 1) (by omega)) hf q
  have todas : ∀ f, alta (muerte f) := fun f => by
    rcases Nat.lt_or_ge F f with l | l
    · exact Classical.byContradiction fun hf =>
        separacion_necesaria grave alta peor g r _ _ hF hf (pr F f l)
    · exact baja (F - f) f (by omega)
  refine ⟨todas, fun fina e => ?_⟩
  obtain ⟨f, rfl | ge⟩ := fina e
  · exact todas f
  · exact Classical.byContradiction fun he =>
      separacion_necesaria grave alta peor g r _ _ (todas f) he ge

-- El alcance exacto de la v0.14 vale igual si no se exige la transitividad.
theorem alcance_sin_transitividad (grave : D → D → Prop) (alta : D → Prop)
    (tg : ∀ a b c, grave a b → grave b c → grave a c) (muerte : Nat → D)
    (pr : Privacion grave muerte) :
    (∃ peor : Nat × D → Nat × D → Prop, Numero peor ∧ Gravedad grave peor ∧
      PasosEntreMuertes peor muerte ∧ RelevanciaDeClase alta peor) ↔
    Separadas grave alta ∧ ((∀ f, alta (muerte f)) ∨ ∀ f, ¬ alta (muerte f)) := by
  constructor
  · rintro ⟨peor, -, g, p, r⟩
    refine ⟨separacion_necesaria grave alta peor g r, ?_⟩
    by_cases h : ∃ F, alta (muerte F)
    · obtain ⟨F, hF⟩ := h
      exact .inl (la_clase_sin_transitividad grave alta peor g muerte pr p r F hF).1
    · exact .inr fun f hf => h ⟨f, hf⟩
  · intro h
    obtain ⟨peor, -, n, g, p, r⟩ := (alcance_de_la_clase_con_muertes grave alta tg muerte pr).2 h
    exact ⟨peor, n, g, p, r⟩

-- Elegir de un menú. `elige M z`: z puede elegirse del menú M. Binaria: de un par no se elige
-- la opción superada. Alfa, de Sen, sólo para pares: lo que se elige de un menú se elige también
-- del par que forma con cualquier otra opción del menú.
abbrev Binaria {O : Type} (supera : O → O → Prop) (elige : List O → O → Prop) : Prop :=
  ∀ x y, supera y x → ¬ elige [x, y] x

abbrev Alfa {O : Type} (elige : List O → O → Prop) : Prop :=
  ∀ M z y, elige M z → y ∈ M → elige [z, y] z

-- Si cada opción de un menú es superada por otra del mismo menú, no puede elegirse ninguna.
theorem sin_maximo_no_hay_eleccion {O : Type} (supera : O → O → Prop)
    (elige : List O → O → Prop) (b : Binaria supera elige) (a : Alfa elige) (M : List O)
    (h : ∀ z ∈ M, ∃ y ∈ M, supera y z) : ∀ z ∈ M, ¬ elige M z := fun z hz e =>
  let ⟨y, hy, s⟩ := h z hz
  b z y s (a M z y e hy)

-- El precio de la prioridad. Sea e un daño más grave que la muerte f. Si la muerte f + k debe
-- evitarse antes que cualquier número de daños e, la gravedad y los pasos entre muertes
-- forman un menú finito en el que toda opción es superada por otra. De él no puede elegirse nada
-- con la elección binaria y alfa. No se supone la transitividad: se sigue que falla.
theorem el_precio_de_la_prioridad (grave : D → D → Prop) (peor : Nat × D → Nat × D → Prop)
    (g : Gravedad grave peor) (muerte : Nat → D) (p : PasosEntreMuertes peor muerte) (e : D)
    (f k : Nat) (ge : grave e (muerte f)) (prio : ∀ m, 0 < m → peor (1, muerte (f + k)) (m, e)) :
    ∃ M : List (Nat × D), M ≠ [] ∧ (∀ z ∈ M, ∃ y ∈ M, peor y z) ∧
      ∀ elige, Binaria peor elige → Alfa elige → ∀ z ∈ M, ¬ elige M z := by
  have cadena : ∀ k n, 0 < n → ∃ (L : List (Nat × D)) (m : Nat), 0 < m ∧ (m, muerte f) ∈ L ∧
      (n, muerte (f + k)) ∈ L ∧ ∀ z ∈ L, z = (m, muerte f) ∨ ∃ y ∈ L, peor y z := by
    intro k
    induction k with
    | zero => exact fun n hn => ⟨[(n, muerte f)], n, hn, .head _, .head _,
        fun _ hz => .inl (List.mem_singleton.1 hz)⟩
    | succ k ih =>
      intro n hn
      obtain ⟨m', hm', q⟩ := p (f + k) n hn
      obtain ⟨L, m, hm, h₀, h₁, h⟩ := ih m' hm'
      refine ⟨(n, muerte (f + k + 1)) :: L, m, hm, .tail _ h₀, .head _, fun z hz => ?_⟩
      rcases List.mem_cons.1 hz with rfl | hz
      · exact .inr ⟨_, .tail _ h₁, q⟩
      · rcases h z hz with rfl | ⟨y, hy, s⟩
        · exact .inl rfl
        · exact .inr ⟨y, .tail _ hy, s⟩
  obtain ⟨L, m, hm, h₀, h₁, h⟩ := cadena k 1 Nat.one_pos
  have sin : ∀ z ∈ (m, e) :: L, ∃ y ∈ (m, e) :: L, peor y z := fun z hz => by
    rcases List.mem_cons.1 hz with rfl | hz
    · exact ⟨_, .tail _ h₁, prio m hm⟩
    · rcases h z hz with rfl | ⟨y, hy, s⟩
      · exact ⟨_, .head _, g m e (muerte f) hm ge⟩
      · exact ⟨y, .tail _ hy, s⟩
  exact ⟨_, List.cons_ne_nil _ _, sin, fun elige b a => sin_maximo_no_hay_eleccion peor elige b a _ sin⟩

end Estudio16
