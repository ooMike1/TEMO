import Estudio_v34.Simetria

-- Estudio v0.36 · Amor selectivo frente a amor universal e imparcialidad (N2).
-- El amor selectivo (hacia alguien concreto) puede preferir un pequeño beneficio del amado a costa
-- de un gran perjuicio para un tercero y dejar sin amparo a quien nadie ama. El amor universal
-- (cuidado igual hacia todos) es anónimo e incluye a todos, pero no desempata choques simétricos.

namespace Estudio36

/-- Valoración de un reparto `(b, c)` (bienestar de Bruno y de Carla) bajo amor selectivo hacia
Bruno (`true`) o hacia Carla (`false`). -/
def valSelectivo (amado : Bool) (u : Bool → Nat) : Nat := u amado

/-- Valoración de un reparto `u : Bool → Nat` bajo amor universal (suma igual de ambos). -/
def valUniversal (u : Bool → Nat) : Nat := u true + u false

/-- Preferencia estricta generada por una valoración numérica de perfiles `u : Bool → Nat`. -/
abbrev prefierePor (v : (Bool → Nat) → Nat) (x y : Bool → Nat) : Prop := v y < v x

/-- La suma igual de ambos bienestares es invariante ante cualquier permutación de personas. -/
theorem valUniversal_perm (σ : Estudio34.Perm Bool) (u : Bool → Nat) :
    valUniversal (Estudio34.renombraF σ u) = valUniversal u := by
  unfold valUniversal Estudio34.renombraF
  have hne : σ.inv true ≠ σ.inv false := fun h => by
    have h1 := congrArg σ.f h
    rw [σ.der, σ.der] at h1
    exact nomatch h1
  cases ht : σ.inv true <;> cases hf : σ.inv false
  · exact absurd (ht.trans hf.symm) hne
  · exact Nat.add_comm (u false) (u true)
  · rfl
  · exact absurd (ht.trans hf.symm) hne

/-- Intercambio de Bruno (`true`) y Carla (`false`). -/
def cambiaBC : Estudio34.Perm Bool where
  f := (!·)
  inv := (!·)
  izq x := by cases x <;> rfl
  der x := by cases x <;> rfl

/-- Perfil de bienestar para Bruno (`true`) y Carla (`false`). -/
def perfil (b c : Nat) : Bool → Nat
  | true  => b
  | false => c

/-- (1) Parcialidad ante terceros: el amor selectivo hacia Bruno prefiere darle `2` a Bruno y `0` a
Carla frente a dar `1` a Bruno y `4` a Carla, y es indiferente a ayudar a Carla sola (`(1, 5)` no
supera a `(1, 0)`). (2) El amor selectivo hacia Bruno viola el anonimato al intercambiar Bruno y
Carla. (3) El amor universal (cuidado igual por ambos) prefiere `(1, 4)` a `(2, 0)`, prefiere
ayudar a Carla sola (`(1, 5)` a `(1, 0)`) y es anónimo ante cualquier permutación `σ : Perm Bool`.
(4) En un choque simétrico (`(2, 0)` frente a `(0, 2)`), el amor universal empata y no desempata
por sí solo. -/
theorem selectivo_y_universal :
    (prefierePor (valSelectivo true) (perfil 2 0) (perfil 1 4) ∧
      ¬ prefierePor (valSelectivo true) (perfil 1 5) (perfil 1 0)) ∧
    (prefierePor (valSelectivo true) (perfil 2 0) (perfil 0 2) ∧
      ¬ prefierePor (valSelectivo true)
        (Estudio34.renombraF cambiaBC (perfil 2 0)) (Estudio34.renombraF cambiaBC (perfil 0 2))) ∧
    (prefierePor valUniversal (perfil 1 4) (perfil 2 0) ∧
      prefierePor valUniversal (perfil 1 5) (perfil 1 0) ∧
      ∀ (σ : Estudio34.Perm Bool) (x y : Bool → Nat),
        prefierePor valUniversal (Estudio34.renombraF σ x) (Estudio34.renombraF σ y) ↔
          prefierePor valUniversal x y) ∧
    (¬ prefierePor valUniversal (perfil 2 0) (perfil 0 2) ∧
      ¬ prefierePor valUniversal (perfil 0 2) (perfil 2 0)) := by
  refine ⟨⟨by decide, by decide⟩,
    ⟨by decide, by decide⟩,
    ⟨by decide, by decide, fun σ x y => by unfold prefierePor; rw [valUniversal_perm σ x, valUniversal_perm σ y]⟩,
    ⟨by decide, by decide⟩⟩

end Estudio36
