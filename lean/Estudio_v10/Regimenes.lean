import Estudio_v10.Gravedad

/- Estudio v0.10 · Tres regímenes que muestran que cada premisa del trilema hace falta. -/
namespace Estudio10

-- Prioridad a lo más grave: decide la gravedad y, a igual gravedad, el número.
abbrev prioridadGrave : Carga → Carga → Prop := porClave (·.2) (·.1)

-- Suma ponderada: personas por gravedad. Supone medir cuánto más grave es un daño.
abbrev sumaPonderada : Carga → Carga → Prop := porClave (fun _ => 0) (fun x => x.1 * x.2)

-- Pretensiones relevantes: el número sólo cuenta entre gravedades iguales o contiguas,
-- y un daño un nivel más grave pesa como dos; entre niveles más alejados, el más grave
-- pasa siempre delante.
abbrev relevantes (x y : Carga) : Prop :=
  (x.2 = y.2 ∧ y.1 < x.1) ∨ (x.2 + 1 = y.2 ∧ 2 * y.1 < x.1) ∨
    (x.2 = y.2 + 1 ∧ y.1 < 2 * x.1) ∨ y.2 + 2 ≤ x.2

-- Los tres conservan el número y la gravedad, y cada uno cumple dos de las tres
-- premisas del trilema entre las gravedades 1 y 3.
theorem cada_premisa_del_trilema_hace_falta :
    (Transitiva prioridadGrave ∧ MasEsPeor prioridadGrave ∧ MasGraveEsPeor prioridadGrave ∧
      Irrelevante prioridadGrave 1 3 ∧ ¬ PequenosPasos prioridadGrave 1 3) ∧
    (Transitiva sumaPonderada ∧ MasEsPeor sumaPonderada ∧ MasGraveEsPeor sumaPonderada ∧
      PequenosPasos sumaPonderada 1 3 ∧ ¬ Irrelevante sumaPonderada 1 3) ∧
    (MasEsPeor relevantes ∧ MasGraveEsPeor relevantes ∧ PequenosPasos relevantes 1 3 ∧
      Irrelevante relevantes 1 3 ∧ ¬ Transitiva relevantes) :=
  ⟨⟨porClave_transitiva _ _, fun _ _ _ _ _ h => .inr ⟨rfl, h⟩, fun _ _ _ _ _ h => .inl h,
     fun _ h => by simp only [prioridadGrave, porClave] at h <;> omega,
     fun h => match h 1 (Nat.le_refl 1) (by decide) 1 Nat.one_pos with
       | ⟨_, _, q⟩ => by simp only [prioridadGrave, porClave] at q <;> omega⟩,
   ⟨porClave_transitiva _ _, fun _ _ _ hk _ h => .inr ⟨rfl, Nat.mul_lt_mul_of_pos_right h hk⟩,
     fun _ _ _ hn _ h => .inr ⟨rfl, Nat.mul_lt_mul_of_pos_left h hn⟩,
     fun k hk hkl n _ => ⟨2 * n + 1, by omega, .inr ⟨rfl, by
       rcases (by omega : k = 1 ∨ k = 2) with rfl | rfl
       · show n * 2 < (2 * n + 1) * 1; omega
       · show n * 3 < (2 * n + 1) * 2; omega⟩⟩,
     fun h => h 4 (by decide)⟩,
   ⟨fun _ _ _ _ _ h => .inl ⟨rfl, h⟩, fun _ _ _ _ _ h => by simp only [relevantes]; omega,
     fun _ _ _ n _ => ⟨2 * n + 1, by omega, .inr (.inl ⟨rfl, by omega⟩)⟩,
     fun _ => by simp only [relevantes]; omega,
     fun t => absurd (t (7, 1) (3, 2) (1, 3) (by decide) (by decide)) (by decide)⟩⟩

end Estudio10
