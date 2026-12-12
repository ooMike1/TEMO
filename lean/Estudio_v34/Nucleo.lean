import Estudio_v34.NoForzar
import Estudio_v34.Simetria
import Estudio_v34.Poder

-- Estudio v0.34 · Frontera y consistencia del núcleo ampliado.
-- Incluso combinando coherencia, anonimato, «deber implica poder» y realizabilidad conjunta, la
-- moral vacía cumple todas las condiciones lógicas: la lógica recorta mandatos, no crea deberes.
-- A la vez, el núcleo ampliado junto con la premisa puente de no forzar sí admite morales no vacías.

namespace Estudio34

/-- En el puente estrecho, dado el orden de llegada `t : Bool → Nat`, quien llegó estrictamente antes
debe cruzar (`true`) y quien llegó después debe esperar (`false`). Si empatan en llegada, ninguno
recibe mandato. -/
def reglaPuente (t : Bool → Nat) (j x : Bool) : Prop :=
  (t j < t (!j) ∧ x = true) ∨ (t (!j) < t j ∧ x = false)

/-- Quien no tiene deber de hacer `x` no puede ser forzado a ello. -/
def noForzarPuente (t : Bool → Nat) (_ j x : Bool) : Prop :=
  ¬ reglaPuente t j x

/-- (1) Si existe al menos un mundo posible, la moral vacía cumple a la vez coherencia, «deber
implica poder», aglomeración, realizabilidad conjunta y anonimato: ninguna condición puramente
lógica produce por sí sola un deber ni prohíbe forzar. (2) El núcleo ampliado junto con la premisa
puente de no forzar es consistente y no trivial: la regla de llegada al puente es composible para
todo perfil de tiempos, anónima ante el intercambio de personas, cumple «no forzar sin deber»,
manda cruzar a quien llega antes y esperar a quien llega después, y prohíbe forzar cuando
empatan. -/
theorem limites_del_nucleo_ampliado :
    (∀ {M P A : Type} (cumple : M → P → A → Prop) (contraria : A → A),
      (∃ _ : M, True) →
      Estudio33.Coherente (@moralVacia P A) contraria ∧
      DeberImplicaPoder cumple (@moralVacia P A) ∧
      Aglomera cumple (@moralVacia P A) ∧
      Composible cumple (@moralVacia P A) ∧
      Anonima contraria (fun (_ : P → P → A → Prop) => @moralVacia P A)) ∧
    ((∀ t : Bool → Nat,
        Composible cumplePuente (reglaPuente t) ∧
        NoForzarSinDeber (reglaPuente t) (noForzarPuente t)) ∧
      (∀ (σ : Perm Bool) (t : Bool → Nat) (j x : Bool),
        reglaPuente (renombraF σ t) (σ.f j) x ↔ reglaPuente t j x) ∧
      (let llegaAntes : Bool → Nat := fun | true => 1 | false => 2
        let empate : Bool → Nat := fun _ => 1
        reglaPuente llegaAntes true true ∧
        reglaPuente llegaAntes false false ∧
        ¬ reglaPuente empate true true ∧ ¬ reglaPuente empate false true ∧
        noForzarPuente empate true false true ∧ noForzarPuente empate false true true)) := by
  have comp : ∀ t : Bool → Nat, Composible cumplePuente (reglaPuente t) := by
    intro t
    by_cases h1 : t true < t false
    · refine ⟨.soloAna, fun j x hj => ?_⟩
      cases j
      · rcases hj with ⟨h, _⟩ | ⟨_, hx⟩
        · exact absurd h (Nat.not_lt_of_ge (Nat.le_of_lt h1))
        · exact hx
      · rcases hj with ⟨_, hx⟩ | ⟨h, _⟩
        · exact hx
        · exact absurd h (Nat.not_lt_of_ge (Nat.le_of_lt h1))
    · by_cases h2 : t false < t true
      · refine ⟨.soloBruno, fun j x hj => ?_⟩
        cases j
        · rcases hj with ⟨_, hx⟩ | ⟨h, _⟩
          · exact hx
          · exact absurd h (Nat.not_lt_of_ge (Nat.le_of_lt h2))
        · rcases hj with ⟨h, _⟩ | ⟨_, hx⟩
          · exact absurd h (Nat.not_lt_of_ge (Nat.le_of_lt h2))
          · exact hx
      · refine ⟨.nadie, fun j x hj => ?_⟩
        cases j
        · rcases hj with ⟨h, _⟩ | ⟨h, _⟩
          · exact absurd h h2
          · exact absurd h h1
        · rcases hj with ⟨h, _⟩ | ⟨h, _⟩
          · exact absurd h h1
          · exact absurd h h2
  have anonP : ∀ (σ : Perm Bool) (t : Bool → Nat) (j x : Bool),
      reglaPuente (renombraF σ t) (σ.f j) x ↔ reglaPuente t j x := by
    intro σ t j x
    have hnot : σ.inv (!(σ.f j)) = !j := by
      have hne : σ.inv (!(σ.f j)) ≠ j := fun h => by
        have h1 := congrArg σ.f h
        rw [σ.der] at h1
        cases hf : σ.f j
        · rw [hf] at h1; exact nomatch h1
        · rw [hf] at h1; exact nomatch h1
      cases hj : j <;> cases hv : σ.inv (!(σ.f j))
      · exact absurd (hv.trans hj.symm) hne
      · rw [hj] at hv; exact hv
      · rw [hj] at hv; exact hv
      · exact absurd (hv.trans hj.symm) hne
    unfold reglaPuente renombraF
    rw [σ.izq, hnot]
  refine ⟨fun cumple contraria ⟨m, _⟩ =>
      ⟨fun _ _ h => (nomatch h), fun _ _ h => (nomatch h), fun _ _ _ h => (nomatch h),
        ⟨m, fun _ _ h => (nomatch h)⟩, fun _ _ _ _ _ _ _ _ => Iff.rfl⟩,
    ⟨fun t => ⟨comp t, fun _ _ _ h => h⟩, anonP,
      ⟨.inl ⟨Nat.lt_succ_self 1, rfl⟩, .inr ⟨Nat.lt_succ_self 1, rfl⟩,
        fun h => h.elim (fun ⟨hlt, _⟩ => Nat.lt_irrefl 1 hlt) (fun ⟨hlt, _⟩ => Nat.lt_irrefl 1 hlt),
        fun h => h.elim (fun ⟨hlt, _⟩ => Nat.lt_irrefl 1 hlt) (fun ⟨hlt, _⟩ => Nat.lt_irrefl 1 hlt),
        fun h => h.elim (fun ⟨hlt, _⟩ => Nat.lt_irrefl 1 hlt) (fun ⟨hlt, _⟩ => Nat.lt_irrefl 1 hlt),
        fun h => h.elim (fun ⟨hlt, _⟩ => Nat.lt_irrefl 1 hlt) (fun ⟨hlt, _⟩ => Nat.lt_irrefl 1 hlt)⟩⟩⟩

end Estudio34
