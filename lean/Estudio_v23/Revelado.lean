/- Estudio v0.23 · ¿Sale lo mejor de lo debido?
   Un deber dice, para cada menú, qué opciones lo cumplen. Un «mejor» lo explica si en cada menú
   lo cumplen exactamente las opciones que son al menos tan buenas como todas las del menú. La
   v0.22 iba de lo mejor al deber; aquí se va del deber a lo mejor. -/
namespace Estudio23

variable {O : Type}

-- `D M x`: la opción x cumple el deber en el menú M.
abbrev Deber (O : Type) := List O → O → Prop

-- `R x y`: x es al menos tan buena como y. `mejores R M x`: x está en M y es al menos tan buena
-- como todas las opciones de M.
abbrev mejores (R : O → O → Prop) : Deber O := fun M x => x ∈ M ∧ ∀ y ∈ M, R x y

abbrev Explica (R : O → O → Prop) (D : Deber O) : Prop := ∀ M x, D M x ↔ mejores R M x

abbrev Transitiva (R : O → O → Prop) : Prop := ∀ x y z, R x y → R y z → R x z
abbrev Total (R : O → O → Prop) : Prop := ∀ x y, R x y ∨ R y x

-- Lo que el deber dice en los pares: x cumple el deber frente a y.
abbrev revelado (D : Deber O) : O → O → Prop := fun x y => D [x, y] x

-- Dentro: sólo cumplen el deber opciones del menú. Cumplible: en todo menú no vacío alguna opción
-- lo cumple. Alfa (Sen): lo que cumple el deber en un menú lo sigue cumpliendo si se quitan otras
-- opciones. Beta (Sen): si dos opciones cumplen el deber en un menú, al añadir opciones lo cumplen
-- las dos o ninguna. Gamma, forma para pares de la de Sen: lo que cumple el deber frente a cada
-- otra opción por separado lo cumple frente a todas juntas.
abbrev Dentro (D : Deber O) : Prop := ∀ M x, D M x → x ∈ M
abbrev Cumplible (D : Deber O) : Prop := ∀ M, M ≠ [] → ∃ x, D M x
abbrev Alfa (D : Deber O) : Prop := ∀ S T x, (∀ a ∈ S, a ∈ T) → x ∈ S → D T x → D S x
abbrev Beta (D : Deber O) : Prop :=
  ∀ S T x y, (∀ a ∈ S, a ∈ T) → D S x → D S y → D T x → D T y
abbrev Gamma (D : Deber O) : Prop := ∀ M x, x ∈ M → (∀ y ∈ M, D [x, y] x) → D M x

theorem par_dentro {x y : O} {M : List O} (hx : x ∈ M) (hy : y ∈ M) : ∀ a ∈ [x, y], a ∈ M := by
  intro a ha
  rcases List.mem_cons.1 ha with rfl | ha
  · exact hx
  · rcases List.mem_cons.1 ha with rfl | ha
    · exact hy
    · nomatch ha

-- Algún «mejor» explica el deber si y sólo si cumple alfa y gamma.
theorem hay_mejor_si_alfa_y_gamma (D : Deber O) (d : Dentro D) :
    (∃ R, Explica R D) ↔ Alfa D ∧ Gamma D := by
  constructor
  · rintro ⟨R, e⟩
    refine ⟨fun S T x sub hx hT => (e S x).2 ⟨hx, fun y hy => ((e T x).1 hT).2 y (sub y hy)⟩,
      fun M x hx h => (e M x).2 ⟨hx, fun y hy => ((e [x, y] x).1 (h y hy)).2 y (.tail _ (.head _))⟩⟩
  · rintro ⟨a, g⟩
    exact ⟨revelado D, fun M x => ⟨fun h => ⟨d M x h, fun y hy => a [x, y] M x
      (par_dentro (d M x h) hy) (.head _) h⟩, fun ⟨hx, h⟩ => g M x hx h⟩⟩

-- Si un deber que puede cumplirse lo explica un «mejor», ése es el que el deber dice en los pares:
-- no hay otro.
theorem el_mejor_es_el_revelado (D : Deber O) (c : Cumplible D) (R : O → O → Prop)
    (e : Explica R D) : ∀ x y, R x y ↔ revelado D x y := by
  intro x y
  have rxx : R x x := by
    obtain ⟨z, hz⟩ := c [x] (List.cons_ne_nil _ _)
    obtain ⟨hzx, todos⟩ := (e [x] z).1 hz
    rcases List.mem_cons.1 hzx with rfl | h
    · exact todos _ (.head _)
    · nomatch h
  refine ⟨fun r => (e [x, y] x).2 ⟨.head _, fun w hw => ?_⟩,
    fun h => ((e [x, y] x).1 h).2 y (.tail _ (.head _))⟩
  rcases List.mem_cons.1 hw with rfl | hw
  · exact rxx
  · rcases List.mem_cons.1 hw with rfl | hw
    · exact r
    · nomatch hw

-- Del deber a lo mejor (Arrow 1959; Sen 1971). Un «mejor» transitivo explica un deber que puede
-- cumplirse si y sólo si el deber cumple alfa y beta. Entonces lo explica el que dice en los
-- pares, que además es total.
theorem lo_mejor_sale_de_lo_debido (D : Deber O) (d : Dentro D) (c : Cumplible D) :
    ((∃ R, Transitiva R ∧ Explica R D) ↔ Alfa D ∧ Beta D) ∧
    (Alfa D → Beta D → Transitiva (revelado D) ∧ Total (revelado D) ∧ Explica (revelado D) D) := by
  have desde : Alfa D → Beta D →
      Transitiva (revelado D) ∧ Total (revelado D) ∧ Explica (revelado D) D := by
    intro a b
    have ex : Explica (revelado D) D := by
      intro M x
      refine ⟨fun h => ⟨d M x h, fun y hy => a [x, y] M x (par_dentro (d M x h) hy) (.head _) h⟩,
        fun ⟨hx, h⟩ => ?_⟩
      obtain ⟨z, hz⟩ := c M (List.ne_nil_of_mem hx)
      have hzM := d M z hz
      have zz : D [x, z] z := a [x, z] M z (par_dentro hx hzM) (.tail _ (.head _)) hz
      exact b [x, z] M z x (par_dentro hx hzM) zz (h z hzM) hz
    refine ⟨fun x y z hxy hyz => ?_, fun x y => ?_, ex⟩
    · have sxy : ∀ t ∈ [x, y], t ∈ [x, y, z] := par_dentro (.head _) (.tail _ (.head _))
      have syz : ∀ t ∈ [y, z], t ∈ [x, y, z] :=
        par_dentro (.tail _ (.head _)) (.tail _ (.tail _ (.head _)))
      have sxz : ∀ t ∈ [x, z], t ∈ [x, y, z] := par_dentro (.head _) (.tail _ (.tail _ (.head _)))
      have deY : D [x, y, z] y → D [x, y, z] x := fun h =>
        b [x, y] [x, y, z] y x sxy (a [x, y] [x, y, z] y sxy (.tail _ (.head _)) h) hxy h
      have deZ : D [x, y, z] z → D [x, y, z] y := fun h =>
        b [y, z] [x, y, z] z y syz (a [y, z] [x, y, z] z syz (.tail _ (.head _)) h) hyz h
      obtain ⟨w, hw⟩ := c [x, y, z] (List.cons_ne_nil _ _)
      have hx : D [x, y, z] x := by
        rcases List.mem_cons.1 (d _ w hw) with h | h
        · exact h ▸ hw
        · rcases List.mem_cons.1 h with h | h
          · exact deY (h ▸ hw)
          · rcases List.mem_cons.1 h with h | h
            · exact deY (deZ (h ▸ hw))
            · nomatch h
      exact a [x, z] [x, y, z] x sxz (.head _) hx
    · obtain ⟨w, hw⟩ := c [x, y] (List.cons_ne_nil _ _)
      rcases List.mem_cons.1 (d _ w hw) with h | h
      · exact .inl (h ▸ hw)
      · rcases List.mem_cons.1 h with h | h
        · exact .inr (a [y, x] [x, y] y (par_dentro (.tail _ (.head _)) (.head _)) (.head _)
            (h ▸ hw))
        · nomatch h
  refine ⟨⟨fun ⟨R, t, e⟩ => ⟨((hay_mejor_si_alfa_y_gamma D d).1 ⟨R, e⟩).1, ?_⟩,
    fun ⟨a, b⟩ => ⟨revelado D, (desde a b).1, (desde a b).2.2⟩⟩, desde⟩
  intro S T x y sub hSx hSy hTx
  obtain ⟨hxS, -⟩ := (e S x).1 hSx
  obtain ⟨hyS, sy⟩ := (e S y).1 hSy
  obtain ⟨-, tx⟩ := (e T x).1 hTx
  exact (e T y).2 ⟨sub y hyS, fun w hw => t y x w (sy x hxS) (tx w hw)⟩

-- De lo mejor al deber. Todo «mejor» total y transitivo da, en menús finitos, un deber que puede
-- cumplirse y cumple alfa y beta, y en los pares ese deber dice lo mismo que el «mejor». Con el
-- anterior, deber coherente y «mejor» total y transitivo se definen el uno por el otro.
theorem lo_debido_sale_de_lo_mejor (R : O → O → Prop) (t : Transitiva R) (tot : Total R) :
    Dentro (mejores R) ∧ Cumplible (mejores R) ∧ Alfa (mejores R) ∧ Beta (mejores R) ∧
    ∀ x y, revelado (mejores R) x y ↔ R x y := by
  have refl : ∀ x, R x x := fun x => (tot x x).elim id id
  have cumple : Cumplible (mejores R) := by
    intro M hM
    induction M with
    | nil => exact absurd rfl hM
    | cons a resto ih =>
      cases resto with
      | nil =>
        refine ⟨a, .head _, fun y hy => ?_⟩
        rcases List.mem_cons.1 hy with rfl | hy
        · exact refl _
        · nomatch hy
      | cons b r =>
        obtain ⟨m, hm, max⟩ := ih (List.cons_ne_nil b r)
        rcases tot a m with h | h
        · refine ⟨a, .head _, fun y hy => ?_⟩
          rcases List.mem_cons.1 hy with rfl | hy
          · exact refl _
          · exact t _ _ _ h (max y hy)
        · refine ⟨m, .tail _ hm, fun y hy => ?_⟩
          rcases List.mem_cons.1 hy with rfl | hy
          · exact h
          · exact max y hy
  refine ⟨fun M x h => h.1, cumple, fun S T x sub hx h => ⟨hx, fun y hy => h.2 y (sub y hy)⟩,
    fun S T x y sub hSx hSy hTx => ⟨sub y hSy.1, fun w hw => t y x w (hSy.2 x hSx.1) (hTx.2 w hw)⟩,
    fun x y => ⟨fun h => h.2 y (.tail _ (.head _)), fun h => ⟨.head _, fun w hw => ?_⟩⟩⟩
  rcases List.mem_cons.1 hw with rfl | hw
  · exact refl _
  · rcases List.mem_cons.1 hw with rfl | hw
    · exact h
    · nomatch hw

-- Si cada opción se describe junto con el menú en que se ofrece, todo deber tiene un «mejor»
-- transitivo detrás: «x en M es al menos tan buena como y en M» si x cumple el deber en M. Es
-- definicional, y ese «mejor» no dice nada que no diga el deber.
theorem con_el_menu_siempre_hay_mejor (D : Deber O) (d : Dentro D) :
    ∃ R : List O × O → List O × O → Prop, Transitiva R ∧
      ∀ M x, D M x ↔ x ∈ M ∧ ∀ y ∈ M, R (M, x) (M, y) :=
  ⟨fun a _ => D a.1 a.2, fun _ _ _ h _ => h,
    fun M x => ⟨fun h => ⟨d M x h, fun _ _ => h⟩, fun ⟨hx, h⟩ => h x hx⟩⟩

end Estudio23
