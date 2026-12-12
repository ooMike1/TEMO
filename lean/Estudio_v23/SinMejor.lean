import Estudio_v23.Revelado
import Estudio_v16.Menu

/- Estudio v0.23 · Deberes sin ningún «mejor» detrás. -/
namespace Estudio23
open Estudio11 Estudio14

-- Si en un menú toda opción es superada por otra del menú, ningún «mejor» explica un deber que
-- respete los pares y pueda cumplirse en ese menú.
theorem sin_mejor_detras {O : Type} (supera : O → O → Prop) (D : Deber O)
    (b : Estudio16.Binaria supera D) (M : List O) (h : ∀ z ∈ M, ∃ y ∈ M, supera y z) (z : O)
    (hz : D M z) : ¬ ∃ R, Explica R D := by
  rintro ⟨R, e⟩
  have a : Estudio16.Alfa D := fun N u v hu hv => by
    obtain ⟨huN, todos⟩ := (e N u).1 hu
    exact (e [u, v] u).2 ⟨.head _, fun w hw => todos w (par_dentro huN hv w hw)⟩
  exact Estudio16.sin_maximo_no_hay_eleccion supera D b a M h z ((e M z).1 hz).1 hz

-- La prioridad de la v0.16: si una muerte larga debe evitarse antes que cualquier número de daños
-- más graves que una muerte corta, hay un menú en el que ningún deber que respete los pares y pueda
-- cumplirse tiene un «mejor» detrás.
theorem la_prioridad_no_deja_mejor {D : Type} (grave : D → D → Prop)
    (peor : Nat × D → Nat × D → Prop) (g : Gravedad grave peor) (muerte : Nat → D)
    (p : PasosEntreMuertes peor muerte) (e : D) (f k : Nat) (ge : grave e (muerte f))
    (prio : ∀ m, 0 < m → peor (1, muerte (f + k)) (m, e)) :
    ∃ M : List (Nat × D), M ≠ [] ∧ ∀ debe : Deber (Nat × D), Estudio16.Binaria peor debe →
      (∃ z, debe M z) → ¬ ∃ R, Explica R debe := by
  obtain ⟨M, hM, sin, -⟩ := Estudio16.el_precio_de_la_prioridad grave peor g muerte p e f k ge prio
  exact ⟨M, hM, fun debe b ⟨z, hz⟩ => sin_mejor_detras peor debe b M sin z hz⟩

-- La bandeja de Sen: dos peras y dos manzanas. Norma de cortesía: no tomar la última fruta de su
-- clase, salvo que todas lo sean.
inductive Fruta
  | pera₁ | pera₂ | manzana₁ | manzana₂
  deriving DecidableEq

def Fruta.clase : Fruta → Bool
  | .pera₁ | .pera₂ => false
  | .manzana₁ | .manzana₂ => true

-- `ultima M x`: en la bandeja M no queda otra fruta de la clase de x.
def ultima (M : List Fruta) (x : Fruta) : Bool := !(M.any fun y => y != x && y.clase == x.clase)

abbrev cortesia : Deber Fruta := fun M x => x ∈ M ∧ (ultima M x = false ∨ ∀ y ∈ M, ultima M y = true)

-- La cortesía siempre puede cumplirse y no cumple alfa: con dos manzanas se puede tomar una, y si
-- se quita la otra, ya no. Ningún «mejor» entre frutas la explica. Si cada fruta se describe por
-- si es la última de su clase en la bandeja, la explica un «mejor» total y transitivo: no tomar
-- la última es mejor que tomarla.
theorem la_cortesia_no_tiene_mejor :
    Cumplible cortesia ∧ ¬ Alfa cortesia ∧ ¬ (∃ R, Explica R cortesia) ∧
    Transitiva (fun a b : Bool => a = false ∨ b = true) ∧
    Total (fun a b : Bool => a = false ∨ b = true) ∧
    ∀ M x, cortesia M x ↔ x ∈ M ∧ ∀ y ∈ M, (ultima M x = false ∨ ultima M y = true) := by
  have na : ¬ Alfa cortesia := fun a => absurd
    (a [.pera₁, .pera₂, .manzana₁] [.pera₁, .pera₂, .manzana₁, .manzana₂] .manzana₁ (by decide)
      (by decide) (by decide)) (by decide)
  refine ⟨fun M hM => ?_, na,
    fun h => na ((hay_mejor_si_alfa_y_gamma cortesia (fun _ _ h => h.1)).1 h).1,
    by decide, by decide, fun M x => ⟨fun ⟨hx, h⟩ => ⟨hx, fun y hy => ?_⟩, fun ⟨hx, h⟩ => ?_⟩⟩
  · cases M with
    | nil => exact absurd rfl hM
    | cons a r =>
      by_cases h : ∃ x ∈ a :: r, ultima (a :: r) x = false
      · obtain ⟨x, hx, hf⟩ := h
        exact ⟨x, hx, .inl hf⟩
      · refine ⟨a, .head _, .inr fun y hy => ?_⟩
        cases hu : ultima (a :: r) y
        · exact absurd ⟨y, hy, hu⟩ h
        · rfl
  · rcases h with h | h
    · exact .inl h
    · exact .inr (h y hy)
  · cases hu : ultima M x
    · exact ⟨hx, .inl hu⟩
    · exact ⟨hx, .inr fun y hy => (h y hy).resolve_left fun h' => absurd (hu.symm.trans h')
        (by decide)⟩

end Estudio23
