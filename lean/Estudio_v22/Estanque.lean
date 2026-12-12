import Estudio_v22.Suma

/- Estudio v0.22 · El estanque. Quien pasa junto a un estanque puede sacar a un niño que se ahoga, a
   costa de mojarse la ropa. Una regla de clases obliga a evitar un daño de una clase de gravedad
   más alta que lo que cuesta evitarlo, como el escalón de la v0.11. La clase de un daño es un
   número y es monótona: ningún daño de una clase baja es más grave que uno de una alta. -/
namespace Estudio22

abbrev Monotona (clase : Int → Nat) : Prop := ∀ a b, a ≤ b → clase a ≤ clase b

-- Clases de ejemplo: nada (0), un daño leve, hasta 5 (1), y uno grave, como una muerte (2).
def clase3 (d : Int) : Nat := if d ≤ 0 then 0 else if d ≤ 5 then 1 else 2

-- Con clases monótonas, la regla de clases sólo obliga donde también obliga la suma. Si todo daño
-- es de una clase más alta que no perder nada, obliga siempre que obliga la regla de no
-- desperdiciar. En el estanque, mojarse cuesta 1 y la muerte del niño pesa 100: la regla de no
-- desperdiciar no obliga a sacarlo, y la de clases y la suma, sí. En la granada, el soldado pierde
-- la vida (100) para salvar a otros tres (300): es la misma clase, y la regla de clases no obliga,
-- mientras que la suma sí. En el límite entre clases, evitar un daño de 5 no obliga a pagar 1, y
-- evitar uno de 6 obliga a pagar 5.
theorem el_estanque_y_la_granada :
    (∀ clase : Int → Nat, Monotona clase → ∀ k b, clase k < clase b →
      ¬ DebidaSuma (ayuda k b) (0, 0)) ∧
    (∀ clase : Int → Nat, (∀ b, 0 < b → clase 0 < clase b) → ∀ k b, 0 ≤ k →
      ¬ Permitida (ayuda k b) (0, 0) → clase k < clase b) ∧
    (Monotona clase3 ∧ Permitida (ayuda 1 100) (0, 0) ∧ clase3 1 < clase3 100 ∧
      ¬ DebidaSuma (ayuda 1 100) (0, 0)) ∧
    (clase3 300 = clase3 100 ∧ ¬ DebidaSuma (ayuda 100 300) (0, 0)) ∧
    (¬ clase3 1 < clase3 5 ∧ clase3 5 < clase3 6) := by
  refine ⟨fun clase m k b lt => ?_, fun clase nada k b hk no => ?_, ⟨?_, by decide, by decide, by decide⟩,
    by decide, by decide⟩
  · by_cases h : k < b
    · intro ⟨_, todas⟩
      have : -k + b ≤ 0 + 0 := todas (-k, b) ((mem_ayuda k b _).mpr (Or.inr rfl))
      omega
    · exact absurd lt (Nat.not_lt.mpr (m b k (by omega)))
  · obtain ⟨h0, hb⟩ := (cuando_obliga_ayudar k b hk).1.mp no
    subst h0
    exact nada b hb
  · intro a b h
    unfold clase3
    repeat' split
    all_goals omega

-- Dos clases: no perder nada y perder algo.
def dosClases (d : Int) : Nat := if d ≤ 0 then 0 else 1

-- En el menú de ayudar, la regla de no desperdiciar es la regla de clases con dos clases, y la suma
-- es la regla de clases con una clase para cada cantidad. Las dos clasificaciones son monótonas.
theorem tres_reglas_una_familia :
    Monotona dosClases ∧ Monotona Int.toNat ∧
    ∀ k b, 0 ≤ k →
      (¬ Permitida (ayuda k b) (0, 0) ↔ dosClases k < dosClases b) ∧
      (¬ DebidaSuma (ayuda k b) (0, 0) ↔ k.toNat < b.toNat) := by
  refine ⟨fun a b h => ?_, fun a b h => by omega, fun k b hk => ?_⟩
  · unfold dosClases
    split <;> split <;> omega
  · rw [(cuando_obliga_ayudar k b hk).1, (cuando_obliga_ayudar k b hk).2]
    refine ⟨?_, fun h => by omega, fun h => by omega⟩
    unfold dosClases
    split <;> split
    all_goals exact ⟨fun h => by omega, fun h => ⟨by omega, by omega⟩⟩

end Estudio22
