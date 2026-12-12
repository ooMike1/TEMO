import Estudio_v08.Silencio

/- Estudio v0.18 · Qué puede saberse con la experiencia repetible. Un mundo es una manera completa
   de ser las cosas. `obs w` reúne lo que dejan ver en w las pruebas que cualquiera puede repetir:
   dos mundos con la misma observación no se distinguen por experiencia. Una afirmación es un
   predicado sobre los mundos. -/
namespace Estudio18

variable {W O : Type}

-- Lo que se ve en w no refuta P: algún mundo que se ve igual cumple P.
abbrev NoRefuta (obs : W → O) (P : W → Prop) (w : W) : Prop := ∃ v, obs v = obs w ∧ P v

-- Lo que se ve en w decide P: todo mundo que se ve igual cumple P.
abbrev Decide (obs : W → O) (P : W → Prop) (w : W) : Prop := ∀ v, obs v = obs w → P v

-- Dar por cierto lo no refutado acepta una afirmación y su contraria exactamente cuando lo que
-- se ve no decide ninguna de las dos. Lo decidido es verdadero, y nunca se deciden a la vez una
-- afirmación y su contraria.
theorem lo_no_refutado_admite_contrarios (obs : W → O) (P : W → Prop) (w : W) :
    (NoRefuta obs P w ∧ NoRefuta obs (fun v => ¬ P v) w ↔
      ¬ Decide obs P w ∧ ¬ Decide obs (fun v => ¬ P v) w) ∧
    (Decide obs P w → P w) ∧ ¬ (Decide obs P w ∧ Decide obs (fun v => ¬ P v) w) := by
  refine ⟨⟨fun ⟨⟨a, ha, pa⟩, b, hb, nb⟩ => ⟨fun d => nb (d b hb), fun d => d a ha pa⟩,
    fun ⟨n, m⟩ => ⟨?_, ?_⟩⟩, fun d => d w rfl, fun ⟨d, e⟩ => e w rfl (d w rfl)⟩
  · exact Classical.byContradiction fun h => m fun v hv pv => h ⟨v, hv, pv⟩
  · exact Classical.byContradiction fun h =>
      n fun v hv => Classical.byContradiction fun pv => h ⟨v, hv, pv⟩

-- Una prueba puede refutar P si alguno de sus resultados la refuta. P supera la prueba en w si
-- la prueba puede refutarla y lo que se ve en w no la refuta.
abbrev Supera (obs : W → O) (P : W → Prop) (w : W) : Prop :=
  (∃ u, Decide obs (fun v => ¬ P v) u) ∧ NoRefuta obs P w

-- Cuatro mundos y una prueba con tres resultados. P vale en a y en b. El resultado 0 sólo sale en
-- a y refuta la contraria de P; el 2 sólo sale en d y refuta P; el 1 sale en b y en c.
inductive Mundo where
  | a | b | c | d

def prueba : Mundo → Nat
  | .a => 0
  | .b => 1
  | .c => 1
  | .d => 2

def enAoB : Mundo → Prop
  | .a => True
  | .b => True
  | _ => False

-- Superar una prueba que podía refutarla no basta: con el resultado 1, P y su contraria la superan.
theorem superar_una_prueba_no_basta :
    Supera prueba enAoB .b ∧ Supera prueba (fun v => ¬ enAoB v) .b :=
  ⟨⟨⟨.d, fun v hv => by cases v <;> simp_all [prueba, enAoB]⟩, .b, rfl, trivial⟩,
    ⟨.a, fun v hv => by cases v <;> simp_all [prueba, enAoB]⟩, .c, rfl, id⟩

-- Frecuencias de una muestra: `sc` seres que sienten y muestran la señal, `ss` que sienten y no la
-- muestran, `nc` que no sienten y la muestran, `ns` que ni sienten ni la muestran. Que sientan se
-- supone comprobado por otra vía. La señal eleva la proporción de los que sienten exactamente
-- cuando es más frecuente entre ellos que entre los demás. Si es igual de frecuente, no la eleva,
-- y tampoco la señal de quien la muestra siempre, sienta o no.
theorem el_indicio_exige_diferencia (sc ss nc ns : Nat) :
    ((sc + ss) * (sc + nc) < sc * (sc + ss + nc + ns) ↔ nc * (sc + ss) < sc * (nc + ns)) ∧
    (nc * (sc + ss) = sc * (nc + ns) → ¬ (sc + ss) * (sc + nc) < sc * (sc + ss + nc + ns)) ∧
    (ss = 0 → ns = 0 → ¬ (sc + ss) * (sc + nc) < sc * (sc + ss + nc + ns)) := by
  have e : nc * (sc + ss) = sc * nc + ss * nc := by
    rw [Nat.mul_add, Nat.mul_comm nc sc, Nat.mul_comm nc ss]
  rw [Estudio08.cuando_el_silencio_favorece_la_aceptacion, e, Nat.mul_add sc nc ns]
  exact ⟨by omega, fun _ => by omega, fun a b => by subst a b; omega⟩

end Estudio18
