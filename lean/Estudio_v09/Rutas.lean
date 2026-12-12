import Estudio_v09.Publicidad
import Estudio_v09.Exigencia

/- Estudio v0.9 · Balance de las rutas en una escena común. -/
namespace Estudio09

-- 0 Ana, 1 Bruno, 2 Carla y 3 un animal que siente, no puede exigir y sufre sin
-- que nadie lo oiga. Bruno pide ayuda a Ana. La humanidad es la capacidad de
-- elegir por razones.
abbrev interpelaEj (b c : Fin 4) : Prop := b = 1 ∧ c = 0
abbrev humanidad (x : Fin 4) : Bool := x.val < 3

-- Las rutas cuyo fundamento no es el sufrimiento pueden cumplirse a la vez sin
-- dar ninguna razón ni ningún deber respecto del animal.
theorem el_animal_queda_fuera :
    ∃ (razon : Fin 4 → Fin 4 → Prop) (debe : Fin 4 → Fin 4 → Pretension → Prop),
      FundadaEn humanidad razon ∧ (∀ x, humanidad x = true → razon x x) ∧
      Interpelacion interpelaEj (fun _ _ => True) razon ∧
      ExigirCompromete exigeEj competenteEj debe ∧
      (∀ a, ¬ razon a 3) ∧ ∀ a k, ¬ debe a 3 k :=
  ⟨fun _ b => humanidad b = true, fun a c k => (∃ b, exigeEj a b k) ∧ competenteEj c,
   fun _ _ _ _ e => by dsimp only; rw [e], fun _ h => h, by decide,
   fun _ b _ _ e hc => ⟨⟨b, e⟩, hc⟩, by decide, fun _ _ ⟨_, hc⟩ => hc rfl⟩

end Estudio09
