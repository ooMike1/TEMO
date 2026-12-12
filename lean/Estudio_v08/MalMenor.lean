import Estudio_v06.Prudencia
import Estudio_v08.Prevision

namespace Estudio08

-- La regla prudente de v0.6 descarta una opción admisible si otra admisible
-- nunca es peor en los casos posibles y en alguno es mejor. Los casos pueden ser
-- estados del mundo o pares de estado y persona: la regla compara caso a caso,
-- sin sumar entre estados ni entre personas. Esperar siempre es admisible;
-- actuar ya, sólo si es legítimo y de coste razonable. Si actuar ya nunca es
-- peor en ningún caso posible, la regla nunca lo descarta, y descarta esperar
-- exactamente cuando actuar ya es admisible y en algún caso posible esperar agrava.
theorem cuando_esperar_solo_puede_empeorar {X : Type} (k : X → Prop)
    (perdida : X → Bool → Nat) (nunca : ∀ x, k x → perdida x true ≤ perdida x false)
    (admisible : Prop) :
    (admisible → Estudio06.Prudente (fun _ => True) (fun b => b = true → admisible) k perdida true) ∧
    (¬ Estudio06.Prudente (fun _ => True) (fun b => b = true → admisible) k perdida false ↔
      admisible ∧ ∃ x, k x ∧ Agrava perdida x) := by
  refine ⟨fun adm => ⟨⟨trivial, fun _ => adm⟩, fun b _ ⟨_, x, kx, lt⟩ => ?_⟩,
    fun np => Classical.byContradiction fun hn => np ⟨⟨trivial, nofun⟩, fun b hb ⟨_, x, kx, lt⟩ => ?_⟩,
    fun ⟨adm, x, kx, agr⟩ ⟨_, h⟩ => h true ⟨trivial, fun _ => adm⟩ ⟨nunca, x, kx, agr⟩⟩
  · cases b
    · exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le lt (nunca x kx))
    · exact Nat.lt_irrefl _ lt
  · cases b
    · exact Nat.lt_irrefl _ lt
    · exact hn ⟨hb.2 rfl, x, kx, lt⟩

-- En el plazo de dos niveles, esperar nunca mejora si el conflicto tardío no es
-- menor y esperar no es anterior a actuar ya.
theorem en_plazo_esperar_nunca_mejora {S : Type} {menor mayor demora ahora despues : Nat}
    (cierre : S → Nat) (crece : menor ≤ mayor) (antes : ahora ≤ despues) (y : S) :
    plazo menor mayor demora ahora despues cierre y true ≤
      plazo menor mayor demora ahora despues cierre y false := by
  dsimp only [plazo, conflicto]; split <;> split <;> omega

-- Ana puede cercar esta noche o no, y Bruno no lo distingue. Objetar hoy (true)
-- evita el conflicto mayor si iba a cercar y provoca un roce innecesario si no.
def cercadoIncierto (cercara objetar : Bool) : Nat :=
  if objetar then 1 else if cercara then 2 else 0

-- Las dos opciones superan la regla prudente y cada una resulta peor que la otra
-- en algún estado posible. Esperar no libra del riesgo de equivocarse, y objetar
-- con prudencia puede resultar un error si Ana no iba a cercar.
theorem esperar_tambien_es_apostar :
    (∀ objetar, Estudio06.Prudente (fun _ => True) (fun _ => True) (fun _ => True)
      cercadoIncierto objetar) ∧
    ∀ objetar, ∃ cercara, cercadoIncierto cercara (!objetar) < cercadoIncierto cercara objetar := by
  unfold Estudio06.Prudente Estudio05.Admissible
  decide

-- En el plazo incierto de Prevision.lean, esperar no supera la regla prudente
-- porque el plazo podría ser corto. Si en realidad era largo, esperar no agrava
-- nada: la imprudencia queda sin daño.
theorem imprudencia_sin_dano :
    ¬ Estudio06.Prudente (fun _ => True) (fun _ => True) (fun _ => True) plazoIncierto false ∧
      ¬ Agrava plazoIncierto false := by
  unfold Estudio06.Prudente Estudio05.Admissible
  decide

end Estudio08
