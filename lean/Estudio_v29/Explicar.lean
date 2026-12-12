import Estudio_v29.Promedio

-- Estudio v0.29 · Explicar el bien y el mal.
-- Una observación es indicio a favor de una hipótesis frente a otra si es más frecuente, en
-- proporción, entre los casos de la primera (v0.18). Se comparan Dios, un realismo sin Dios y
-- una teoría sin valores objetivos. Para el mal, un Dios bueno, un Dios con razones para
-- permitirlo y la hipótesis de la indiferencia de Hume y Draper. Los números sólo ilustran.

namespace Estudio29

-- Lo que puede pasar: un mundo sólo bueno, uno con bien y mal mezclados y uno sólo malo.
inductive Mundo where
  | soloBien
  | mezcla
  | soloMal

def mundos : List Mundo := [.soloBien, .mezcla, .soloMal]

-- Con la indiferencia, la mezcla es lo más frecuente. Un Dios bueno hace sobre todo mundos sólo
-- buenos y nunca uno sólo malo. Un Dios con razones para permitir el mal hace mundos mezclados.
def indiferencia : Mundo → Nat
  | .soloBien => 1
  | .mezcla => 2
  | .soloMal => 1

def diosBueno : Mundo → Nat
  | .soloBien => 3
  | .mezcla => 1
  | .soloMal => 0

def diosConRazones : Mundo → Nat
  | .mezcla => 1
  | _ => 0

/-- (1) Los casos de Dios y los de un realismo sin Dios tienen siempre valores objetivos; los de
una teoría sin valores, nunca. Que haya valores (`true`) favorece a Dios frente a las otras dos
juntas exactamente cuando hay casos de Dios y de la teoría sin valores. Frente al realismo sin
Dios solo, no lo favorece nunca. (2) Un mundo mezclado favorece a la indiferencia frente al Dios
bueno, y uno sólo bueno, al Dios bueno. (3) Un mundo mezclado favorece al Dios con razones frente
a la indiferencia, y uno sólo bueno, a la indiferencia. -/
theorem el_bien_y_el_mal_como_indicios :
    (∀ dios realismo nada : Nat,
      (Favorece (fun b => bif b then dios else 0) (fun b => bif b then realismo else nada)
        [true, false] true ↔ 0 < dios ∧ 0 < nada) ∧
      ¬ Favorece (fun b => bif b then dios else 0) (fun b => bif b then realismo else 0)
        [true, false] true) ∧
    (Favorece indiferencia diosBueno mundos .mezcla ∧
      Favorece diosBueno indiferencia mundos .soloBien) ∧
    (Favorece diosConRazones indiferencia mundos .mezcla ∧
      Favorece indiferencia diosConRazones mundos .soloBien) := by
  refine ⟨fun dios realismo nada => ⟨?_, fun h => ?_⟩, by decide, by decide⟩
  · show realismo * dios < dios * (realismo + nada) ↔ 0 < dios ∧ 0 < nada
    rw [Nat.mul_add, Nat.mul_comm realismo dios]
    refine ⟨fun h => ?_, fun ⟨d, n⟩ => Nat.lt_add_of_pos_right (Nat.mul_pos d n)⟩
    have p := Nat.lt_of_add_lt_add_left (show dios * realismo + 0 < _ from h)
    exact ⟨Nat.pos_of_ne_zero fun e => Nat.lt_irrefl 0 (by rw [e, Nat.zero_mul] at p; exact p),
      Nat.pos_of_ne_zero fun e => Nat.lt_irrefl 0 (by rw [e, Nat.mul_zero] at p; exact p)⟩
  · exact Nat.lt_irrefl _ (Nat.lt_of_le_of_lt (Nat.le_of_eq (Nat.mul_comm dios realismo))
      (show realismo * dios < dios * realismo from h))

end Estudio29
