import Estudio_v10.Gravedad
import Estudio_v11.Clase

/- Estudio v0.14 · ¿Cuánto pesa una muerte?
   Una carga (n, d): n personas sufren cada una un daño de tipo d. `grave d e`: para quien los
   sufre, d es más grave que e. `muerte f`: morir perdiendo f + 1 unidades de futuro consciente.
   La muerte 0 es la más corta que se considera; la unidad puede ser tan pequeña como se quiera. -/

namespace Estudio14

open Estudio11

variable {D : Type}

-- Privación: una muerte que quita más futuro es más grave.
abbrev Privacion (grave : D → D → Prop) (muerte : Nat → D) : Prop :=
  ∀ f g, f < g → grave (muerte g) (muerte f)

-- Pasos entre muertes: para cualquier número de muertes que quitan una unidad más, bastantes
-- muertes que quitan una unidad menos son peores.
abbrev PasosEntreMuertes (peor : Nat × D → Nat × D → Prop) (muerte : Nat → D) : Prop :=
  ∀ f n, 0 < n → ∃ m, 0 < m ∧ peor (m, muerte f) (n, muerte (f + 1))

-- El puente de las muertes. Con transitividad y gravedad, una muerte, y cualquier daño más grave
-- que ella, supera en número suficiente a cualquier número de muertes que quitan más.
theorem el_puente_de_las_muertes (grave : D → D → Prop) (peor : Nat × D → Nat × D → Prop)
    (t : Transitiva peor) (g : Gravedad grave peor) (muerte : Nat → D)
    (p : PasosEntreMuertes peor muerte) (e : D) (f : Nat) (he : e = muerte f ∨ grave e (muerte f))
    (F : Nat) (hF : f < F) (n : Nat) (hn : 0 < n) : ∃ m, 0 < m ∧ peor (m, e) (n, muerte F) := by
  obtain ⟨m, hm, q⟩ := Estudio10.pequenos_pasos_llevan_a_agregar
    (fun x y => peor (x.1, muerte x.2) (y.1, muerte y.2)) (fun _ _ _ => t _ _ _) f F
    (fun k _ _ => p k) hF n hn
  rcases he with rfl | ge
  · exact ⟨m, hm, q⟩
  · exact ⟨m, hm, t _ _ _ (g m e (muerte f) hm ge) q⟩

-- Si una clase que impide sumar contiene una muerte, contiene todas: las más cortas por los
-- pasos entre muertes; las más largas por la privación.
theorem la_clase_contiene_todas_las_muertes (grave : D → D → Prop) (alta : D → Prop)
    (peor : Nat × D → Nat × D → Prop) (t : Transitiva peor) (g : Gravedad grave peor)
    (muerte : Nat → D) (pr : Privacion grave muerte) (p : PasosEntreMuertes peor muerte)
    (r : RelevanciaDeClase alta peor) (F : Nat) (hF : alta (muerte F)) : ∀ f, alta (muerte f) :=
  fun f => Classical.byContradiction fun hf => by
    rcases Nat.lt_or_ge f F with l | l
    · obtain ⟨m, hm, q⟩ := el_puente_de_las_muertes grave peor t g muerte p _ f (.inl rfl) F l 1
        Nat.one_pos
      exact r _ _ m hm hF hf q
    · rcases Nat.eq_or_lt_of_le l with e | l
      · exact hf (e ▸ hF)
      · exact separacion_necesaria grave alta peor g r _ _ hF hf (pr F f l)

-- Primero la clase; dentro de una misma clase, primero el número y después la gravedad.
abbrev claseYNumero (grave : D → D → Prop) (alta : D → Prop) (x y : Nat × D) : Prop :=
  (alta x.2 ∧ ¬ alta y.2) ∨ ((alta x.2 ↔ alta y.2) ∧ numeroPrimero grave x y)

-- Alcance exacto. Con una gravedad transitiva y la privación, hay un régimen con número,
-- gravedad, transitividad, pasos entre muertes y relevancia de clase exactamente cuando las
-- clases están separadas y la clase alta contiene todas las muertes o ninguna.
theorem alcance_de_la_clase_con_muertes (grave : D → D → Prop) (alta : D → Prop)
    (tg : ∀ a b c, grave a b → grave b c → grave a c) (muerte : Nat → D)
    (pr : Privacion grave muerte) :
    (∃ peor : Nat × D → Nat × D → Prop, Transitiva peor ∧ Numero peor ∧ Gravedad grave peor ∧
      PasosEntreMuertes peor muerte ∧ RelevanciaDeClase alta peor) ↔
    Separadas grave alta ∧ ((∀ f, alta (muerte f)) ∨ ∀ f, ¬ alta (muerte f)) := by
  constructor
  · rintro ⟨peor, t, -, g, p, r⟩
    refine ⟨separacion_necesaria grave alta peor g r, ?_⟩
    by_cases h : ∃ F, alta (muerte F)
    · obtain ⟨F, hF⟩ := h
      exact .inl (la_clase_contiene_todas_las_muertes grave alta peor t g muerte pr p r F hF)
    · exact .inr fun f hf => h ⟨f, hf⟩
  · rintro ⟨s, todas⟩
    refine ⟨claseYNumero grave alta, ?_, fun _ _ _ _ h => .inr ⟨Iff.rfl, .inl h⟩, ?_, ?_, ?_⟩
    · rintro ⟨a, p⟩ ⟨b, q⟩ ⟨c, r⟩ h₁ h₂
      rcases h₁ with ⟨hp, hq⟩ | ⟨ipq, npq⟩ <;> rcases h₂ with ⟨hq', hr⟩ | ⟨iqr, nqr⟩
      · exact absurd hq' hq
      · exact .inl ⟨hp, fun hr => hq (iqr.2 hr)⟩
      · exact .inl ⟨ipq.2 hq', hr⟩
      · refine .inr ⟨ipq.trans iqr, ?_⟩
        rcases npq with l₁ | ⟨e₁, g₁⟩ <;> rcases nqr with l₂ | ⟨e₂, g₂⟩
        · exact .inl (by omega)
        · exact .inl (by omega)
        · exact .inl (by omega)
        · exact .inr ⟨by omega, tg _ _ _ g₁ g₂⟩
    · intro n d e _ h
      by_cases hd : alta d <;> by_cases he : alta e
      · exact .inr ⟨⟨fun _ => he, fun _ => hd⟩, .inr ⟨rfl, h⟩⟩
      · exact .inl ⟨hd, he⟩
      · exact absurd h (s e d he hd)
      · exact .inr ⟨⟨fun x => absurd x hd, fun x => absurd x he⟩, .inr ⟨rfl, h⟩⟩
    · intro f n _
      refine ⟨n + 1, Nat.succ_pos n, .inr ⟨?_, .inl (Nat.lt_succ_self n)⟩⟩
      rcases todas with h | h
      · exact ⟨fun _ => h _, fun _ => h _⟩
      · exact ⟨fun x => absurd x (h _), fun x => absurd x (h _)⟩
    · rintro d e m - hd he (⟨h, -⟩ | ⟨h, -⟩)
      · exact he h
      · exact he (h.2 hd)

-- Sin unidad mínima. Si cada daño es una muerte o es más grave que alguna, una clase que impide
-- sumar y contiene una muerte lo contiene todo: no deja ningún daño en la clase baja.
theorem sin_unidad_minima (grave : D → D → Prop) (alta : D → Prop)
    (peor : Nat × D → Nat × D → Prop) (t : Transitiva peor) (g : Gravedad grave peor)
    (muerte : Nat → D) (pr : Privacion grave muerte) (p : PasosEntreMuertes peor muerte)
    (r : RelevanciaDeClase alta peor) (F : Nat) (hF : alta (muerte F))
    (fina : ∀ e, ∃ f, e = muerte f ∨ grave e (muerte f)) : ∀ e, alta e := fun e => by
  have todas := la_clase_contiene_todas_las_muertes grave alta peor t g muerte pr p r F hF
  obtain ⟨f, rfl | ge⟩ := fina e
  · exact todas f
  · exact Classical.byContradiction fun he =>
      separacion_necesaria grave alta peor g r _ _ (todas f) he ge

end Estudio14
