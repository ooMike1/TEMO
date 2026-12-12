import Estudio_v26.Origen

/- El acuerdo entre personas. Si todas sacan su intuición del mismo origen, que coincidan es otra
   intuición que sale de ese origen. Si cada una la saca de manera independiente dentro de cada
   caso, con las mismas frecuencias, el acuerdo de k personas tiene las frecuencias de una
   elevadas a k: de cH casos entre tH donde H es verdadera y de cN entre tN donde no. -/
namespace Estudio26

-- (1) Con un origen común, ninguna cantidad de personas que coinciden es indicio si el origen no
-- sigue a la verdad. (2) Con k ≥ 1 personas independientes, el acuerdo es indicio si y sólo si lo
-- es la intuición de una, y si la de una no lo es, el acuerdo tampoco.
theorem el_acuerdo_segun_el_origen {O P : Type} (os : List O) (n : Bool → O → Nat)
    (ps : List P) (r : P → O → Bool) :
    (Independiente os n →
      con os n (fun _ o => ps.all fun p => r p o) false * total os n true =
        con os n (fun _ o => ps.all fun p => r p o) true * total os n false) ∧
    ∀ cH tH cN tN k : Nat, k ≠ 0 →
      (cN ^ k * tH ^ k < cH ^ k * tN ^ k ↔ cN * tH < cH * tN) ∧
      (cN * tH = cH * tN → cN ^ k * tH ^ k = cH ^ k * tN ^ k) := by
  refine ⟨(el_dilema_del_origen os n _).1 rfl, fun cH tH cN tN k hk => ?_⟩
  rw [← Nat.mul_pow, ← Nat.mul_pow]
  refine ⟨⟨fun h => ?_, fun h => Nat.pow_lt_pow_left h hk⟩, fun e => by rw [e]⟩
  rcases Nat.lt_or_ge (cN * tH) (cH * tN) with lt | ge
  · exact lt
  · exact absurd h (Nat.not_lt.mpr (Nat.pow_le_pow_left ge k))

end Estudio26
