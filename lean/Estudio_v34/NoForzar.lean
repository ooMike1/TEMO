import Estudio_v33.Autoridad

-- Estudio v0.34 · No deber obedecer no prohíbe forzar.
-- La v0.33 probó que ningún título enfrentado puede obligar a otro a obedecer en una moral
-- coherente. Aquí se muestra que eso sólo da libertad de desobedecer, no el deber ajeno de no
-- forzar (N3): pasar de una cosa a otra exige una premisa puente.

namespace Estudio34

/-- Moral que no manda nada a nadie. -/
def moralVacia {P A : Type} : P → A → Prop := fun _ _ => False

/-- Alguien tiene permiso (libertad) de hacer `a` si no tiene el deber de hacer lo contrario. -/
def Permite {P A : Type} (debe : P → A → Prop) (contraria : A → A) (i : P) (a : A) : Prop :=
  ¬ debe i (contraria a)

/-- Títulos que sólo cuentan cuando nadie los tiene para lo contrario. -/
def SoloSinOposicion {P A : Type} (titulo : P → P → A → Prop) (contraria : A → A)
    (i j : P) (x : A) : Prop :=
  titulo i j x ∧ ∀ k, ¬ titulo k j (contraria x)

/-- Premisa puente: si `j` no tiene deber de hacer `x`, nadie tiene permiso de forzarlo a hacerlo
(es decir, todos tienen el deber de no forzarlo). -/
def NoForzarSinDeber {P A : Type} (obedece : P → A → Prop)
    (debeNoForzar : P → P → A → Prop) : Prop :=
  ∀ i j x, ¬ obedece j x → debeNoForzar i j x

/-- (1) La moral vacía es coherente, no da autoridad por sí solo a ningún título no vacío y permite
cualquier acto a cualquiera. (2) En el caso del pan de la v0.33, que Carla no deba obedecer ni a Ana
ni a Bruno es compatible tanto con que ambos tengan permiso de forzarla (estado de naturaleza) como
con que ambos tengan prohibido forzarla (N3). (3) Con la premisa puente «no forzar a quien no
debe», si la obligación de obedecer sólo nace de títulos sin oposición, en todo choque nadie está
obligado a obedecer y todos tienen deber de no forzar. (4) Cuando sí hay deber de obedecer, la
premisa puente deja abierto si el titular tiene permiso de usar la fuerza para cobrarlo. -/
theorem no_obedecer_no_prohibe_forzar :
    (∀ {P A : Type} (titulo : P → P → A → Prop) (contraria : A → A),
      Estudio33.Coherente (@moralVacia P A) contraria ∧
      ((∃ i j x, titulo i j x) → ¬ Estudio33.DaAutoridad titulo (@moralVacia P A)) ∧
      ∀ i a, Permite (@moralVacia P A) contraria i a) ∧
    (∃ (obedece : Estudio33.Persona → Bool → Prop)
        (debeNoForzar1 debeNoForzar2 : Estudio33.Persona → Estudio33.Persona → Bool → Prop),
      Estudio33.Coherente obedece (!·) ∧
      ¬ Estudio33.DaAutoridad Estudio33.pan obedece ∧
      ¬ obedece .carla true ∧ ¬ obedece .carla false ∧
      (¬ debeNoForzar1 .ana .carla true ∧ ¬ debeNoForzar1 .bruno .carla false) ∧
      (debeNoForzar2 .ana .carla true ∧ debeNoForzar2 .bruno .carla false)) ∧
    (∀ {P A : Type} (titulo : P → P → A → Prop) (contraria : A → A)
        (obedece : P → A → Prop) (debeNoForzar : P → P → A → Prop),
      (∀ x, contraria (contraria x) = x) →
      (∀ j a, obedece j a → ∃ p, SoloSinOposicion titulo contraria p j a) →
      NoForzarSinDeber obedece debeNoForzar →
      ∀ i k j x, titulo i j x → titulo k j (contraria x) →
        ¬ obedece j x ∧ ¬ obedece j (contraria x) ∧
        (∀ p, debeNoForzar p j x) ∧ (∀ p, debeNoForzar p j (contraria x))) ∧
    (∃ (obedece : Estudio33.Persona → Bool → Prop)
        (debeNoForzar1 debeNoForzar2 : Estudio33.Persona → Estudio33.Persona → Bool → Prop),
      obedece .carla true ∧
      NoForzarSinDeber obedece debeNoForzar1 ∧ NoForzarSinDeber obedece debeNoForzar2 ∧
      ¬ debeNoForzar1 .ana .carla true ∧ debeNoForzar2 .ana .carla true) := by
  refine ⟨fun titulo contraria => ⟨fun _ _ h => (nomatch h),
      fun ⟨i, j, x, ht⟩ da => da i j x ht, fun _ _ h => (nomatch h)⟩,
    ⟨moralVacia, fun _ _ _ => False, fun _ _ _ => True,
      ⟨fun _ _ h => (nomatch h),
       fun da => da .ana .carla true (.inl ⟨rfl, rfl, rfl⟩),
       fun h => (nomatch h), fun h => (nomatch h),
       ⟨fun h => (nomatch h), fun h => (nomatch h)⟩, ⟨trivial, trivial⟩⟩⟩,
    fun titulo contraria obedece debeNoForzar inv solo puente i k j x hi hk => ?_,
    ⟨fun j x => j = .carla ∧ x = true,
      fun _ j x => ¬ (j = .carla ∧ x = true), fun _ _ _ => True,
      ⟨⟨rfl, rfl⟩, fun _ _ _ h => h, fun _ _ _ _ => trivial,
       fun h => h ⟨rfl, rfl⟩, trivial⟩⟩⟩
  have noX : ¬ obedece j x := by
    intro hx
    obtain ⟨_, _, hop⟩ := solo j x hx
    exact hop k hk
  have noCX : ¬ obedece j (contraria x) := by
    intro hcx
    obtain ⟨_, _, hop⟩ := solo j (contraria x) hcx
    exact hop i (by rw [inv x]; exact hi)
  exact ⟨noX, noCX, fun p => puente p j x noX, fun p => puente p j (contraria x) noCX⟩

end Estudio34
