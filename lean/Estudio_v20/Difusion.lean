import Estudio_v19.Poblacion

/- Estudio v0.20 · Transmitir a muchos. Cada receptor de un saber quiere el bien o quiere dañar, y
   con lo que sabe afecta a una persona distinta. Con el saber, quien quiere el bien le da un
   bien g, y quien quiere dañar le quita h; sin él, nada cambia para ella. Un saber con h = 0 no
   sirve para dañar más de lo que ya se podía. El cambio se evalúa con la vía personal y con la
   suma de la v0.19. -/
namespace Estudio20
open Estudio19

-- Cada receptor: true si quiere el bien, false si quiere dañar.
def efectos (g h : Int) (r : List Bool) : Existentes := r.map fun b => (0, if b then g else -h)

theorem suma_de_efectos (g h : Int) (r : List Bool) :
    antes (efectos g h r) = 0 ∧
    despues (efectos g h r) = (r.count true : Int) * g - (r.count false : Int) * h := by
  induction r with
  | nil => exact ⟨rfl, by simp [efectos, despues]⟩
  | cons b r ih =>
    obtain ⟨ia, id⟩ := ih
    simp only [efectos, List.map_cons, antes, despues] at ia id ⊢
    refine ⟨by omega, ?_⟩
    cases b <;> simp only [List.count_cons, id] <;> push_cast <;> simp <;>
      rw [Int.add_mul, Int.one_mul] <;> omega

-- La vía personal aprueba transmitir un saber que no sirve para dañar si lo recibe alguien que
-- quiere el bien. Uno que sirve para dañar sólo lo aprueba si nadie que quiera dañar lo recibe.
-- La suma lo aprueba si el bien que hacen unos supera el daño que hacen los otros.
theorem el_saldo_depende_de_quien_recibe (g h : Int) (hg : 0 < g) (hh : 0 ≤ h) (r : List Bool) :
    (Personal (efectos g h r) [] ↔ true ∈ r ∧ (h = 0 ∨ false ∉ r)) ∧
    (SumaSube (efectos g h r) [] ↔ (r.count false : Int) * h < (r.count true : Int) * g) := by
  constructor
  · constructor
    · intro ⟨nadie, ⟨p, hp, gana⟩, _⟩
      obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hp
      refine ⟨?_, ?_⟩
      · cases b
        · simp at gana; omega
        · exact hb
      · by_cases h0 : h = 0
        · exact Or.inl h0
        · refine Or.inr fun hf => ?_
          have := nadie _ (List.mem_map.mpr ⟨false, hf, rfl⟩)
          simp at this; omega
    · intro ⟨t, hf⟩
      refine ⟨?_, ?_, fun _ m => nomatch m⟩
      · intro p hp
        obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hp
        cases b
        · rcases hf with rfl | hf
          · simp
          · exact absurd hb hf
        · simp; omega
      · exact ⟨(0, g), List.mem_map.mpr ⟨true, t, rfl⟩, hg⟩
  · obtain ⟨ia, id⟩ := suma_de_efectos g h r
    show antes _ < despues _ + llegan [] ↔ _
    rw [ia, id]; simp only [llegan, Int.add_zero]
    exact ⟨fun _ => by omega, fun _ => by omega⟩

-- Lo que se ve de cada receptor y su voluntad. Una regla decide a quién transmitir según lo que
-- se ve; quien no recibe el saber no cambia nada.
def transmitir {O : Type} (regla : O → Bool) (g h : Int) (r : List (O × Bool)) : Existentes :=
  r.map fun x => (0, if regla x.1 then (if x.2 then g else -h) else 0)

-- Si el saber sirve para dañar y cada receptor que quiere el bien se ve igual que alguno que
-- quiere dañar, ninguna regla que dependa de lo que se ve es aprobada por la vía personal: o
-- llega a quien daña, o no llega a nadie que haga bien. Publicar no distingue a nadie, y basta
-- un lector que quiera dañar. La suma aprueba publicar según la proporción. Si lo que se ve
-- separa las voluntades, la regla que sólo da el saber a quien quiere el bien es aprobada.
theorem la_voluntad_no_se_ve (g h : Int) (hg : 0 < g) (hh : 0 < h) :
    (∀ {O : Type} (r : List (O × Bool)),
      (∀ x ∈ r, x.2 = true → ∃ y ∈ r, y.1 = x.1 ∧ y.2 = false) →
      ∀ regla : O → Bool, ¬ Personal (transmitir regla g h r) []) ∧
    (∀ r : List (Unit × Bool), false ∈ r.map Prod.snd →
      ∀ regla : Unit → Bool, ¬ Personal (transmitir regla g h r) []) ∧
    (∀ r : List (Unit × Bool), SumaSube (transmitir (fun _ => true) g h r) [] ↔
      ((r.map Prod.snd).count false : Int) * h < ((r.map Prod.snd).count true : Int) * g) ∧
    Personal (transmitir id g h [(true, true), (false, false)]) [] := by
  have dilema : ∀ {O : Type} (r : List (O × Bool)),
      (∀ x ∈ r, x.2 = true → ∃ y ∈ r, y.1 = x.1 ∧ y.2 = false) →
      ∀ regla : O → Bool, ¬ Personal (transmitir regla g h r) [] := by
    intro O r parecidos regla ⟨nadie, ⟨p, hp, gana⟩, _⟩
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hp
    have hr : regla x.1 = true := by
      cases e : regla x.1
      · simp [e] at gana
      · rfl
    have hb : x.2 = true := by
      cases e : x.2
      · simp [hr, e] at gana; omega
      · rfl
    obtain ⟨y, hy, igual, mala⟩ := parecidos x hx hb
    have := nadie _ (List.mem_map.mpr ⟨y, hy, rfl⟩)
    simp [igual, hr, mala] at this; omega
  refine ⟨dilema, fun r hf => dilema r fun x _ _ => ?_, fun r => ?_, ?_⟩
  · obtain ⟨y, hy, mala⟩ := List.mem_map.mp hf
    exact ⟨y, hy, rfl, mala⟩
  · have : transmitir (fun _ => true) g h r = efectos g h (r.map Prod.snd) := by
      simp [transmitir, efectos]
    rw [this]
    exact (el_saldo_depende_de_quien_recibe g h hg (Int.le_of_lt hh) _).2
  · refine ⟨fun p hp => ?_, ⟨(0, g), by simp [transmitir], hg⟩, fun _ m => nomatch m⟩
    simp [transmitir] at hp
    rcases hp with rfl | rfl <;> simp; omega

end Estudio20
