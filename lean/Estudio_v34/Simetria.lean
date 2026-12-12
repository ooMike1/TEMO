import Estudio_v33.Autoridad

-- Estudio v0.34 · Simetría de nombres y límites de la precedencia.
-- La v0.33 mostró que el privilegio de una sola persona no se contradice consigo mismo. Aquí se
-- cruza la coherencia con el anonimato (que cambiar los nombres no cambie el juicio): el tirano
-- único cae y ninguna precedencia anónima puede desempatar un choque del todo simétrico.

namespace Estudio34

/-- Permutación simple sobre un tipo, dada por una función y su inversa. -/
structure Perm (X : Type) where
  f : X → X
  inv : X → X
  izq : ∀ x, inv (f x) = x
  der : ∀ x, f (inv x) = x

/-- Título obtenido al renombrar personas con `σ` y actos con `α`. -/
def renombraT {P A : Type} (σ : Perm P) (α : Perm A) (T : P → P → A → Prop) : P → P → A → Prop :=
  fun i j x => T (σ.inv i) (σ.inv j) (α.inv x)

/-- Dos títulos dicen exactamente lo mismo punto por punto. -/
def EquivT {P A : Type} (T₁ T₂ : P → P → A → Prop) : Prop :=
  ∀ i j x, T₁ i j x ↔ T₂ i j x

/-- Una regla de autoridad es anónima si renombrar personas y actos (respetando contrarios) en los
títulos renombra igual los deberes. -/
def Anonima {P A : Type} (contraria : A → A)
    (regla : (P → P → A → Prop) → P → A → Prop) : Prop :=
  ∀ (σ : Perm P) (α : Perm A) (T₁ T₂ : P → P → A → Prop),
    (∀ x, α.f (contraria x) = contraria (α.f x)) →
    EquivT (renombraT σ α T₁) T₂ →
    ∀ j x, regla T₂ (σ.f j) (α.f x) ↔ regla T₁ j x

/-- Una regla de precedencia es anónima si renombrar personas y actos en los títulos renombra igual
quién va antes que quién. -/
def AnonimaPrec {P A : Type} (contraria : A → A)
    (antes : (P → P → A → Prop) → P → P → Prop) : Prop :=
  ∀ (σ : Perm P) (α : Perm A) (T₁ T₂ : P → P → A → Prop),
    (∀ x, α.f (contraria x) = contraria (α.f x)) →
    EquivT (renombraT σ α T₁) T₂ →
    ∀ i k, antes T₂ (σ.f i) (σ.f k) ↔ antes T₁ i k

/-- (1) En una situación simétrica que fija a `j` y cambia `x` por su contrario, ninguna regla
anónima y coherente puede mandar a `j` hacer `x` ni su contrario. (2) Si una simetría intercambia a
`a` y `b`, ninguna precedencia anónima y asimétrica puede poner a uno delante del otro. (3) Por
tanto, en todo choque simétrico entre `a` y `b`, ninguno de los dos prevalece bajo una precedencia
anónima y asimétrica. -/
theorem simetria_bloquea_mandato :
    (∀ {P A : Type} (contraria : A → A) (regla : (P → P → A → Prop) → P → A → Prop)
        (T : P → P → A → Prop) (σ : Perm P) (α : Perm A) (j : P) (x : A),
      (∀ y, contraria (contraria y) = y) →
      Anonima contraria regla →
      Estudio33.Coherente (regla T) contraria →
      (∀ y, α.f (contraria y) = contraria (α.f y)) →
      EquivT (renombraT σ α T) T →
      σ.f j = j → α.f x = contraria x →
      ¬ regla T j x ∧ ¬ regla T j (contraria x)) ∧
    (∀ {P A : Type} (contraria : A → A) (antes : (P → P → A → Prop) → P → P → Prop)
        (T : P → P → A → Prop) (σ : Perm P) (α : Perm A) (a b : P),
      AnonimaPrec contraria antes →
      (∀ p q, antes T p q → ¬ antes T q p) →
      (∀ y, α.f (contraria y) = contraria (α.f y)) →
      EquivT (renombraT σ α T) T →
      σ.f a = b → σ.f b = a →
      ¬ antes T a b ∧ ¬ antes T b a) ∧
    (∀ {P A : Type} (contraria : A → A) (antes : (P → P → A → Prop) → P → P → Prop)
        (T : P → P → A → Prop) (σ : Perm P) (α : Perm A) (a b j : P) (x : A),
      (∀ y, contraria (contraria y) = y) →
      AnonimaPrec contraria antes →
      (∀ p q, antes T p q → ¬ antes T q p) →
      (∀ y, α.f (contraria y) = contraria (α.f y)) →
      EquivT (renombraT σ α T) T →
      σ.f a = b → σ.f b = a →
      T a j x → T b j (contraria x) →
      ¬ Estudio33.Prevalece T contraria (antes T) a j x ∧
      ¬ Estudio33.Prevalece T contraria (antes T) b j (contraria x)) := by
  have uno : ∀ {P A : Type} (contraria : A → A) (regla : (P → P → A → Prop) → P → A → Prop)
      (T : P → P → A → Prop) (σ : Perm P) (α : Perm A) (j : P) (x : A),
      (∀ y, contraria (contraria y) = y) → Anonima contraria regla →
      Estudio33.Coherente (regla T) contraria →
      (∀ y, α.f (contraria y) = contraria (α.f y)) → EquivT (renombraT σ α T) T →
      σ.f j = j → α.f x = contraria x → ¬ regla T j x ∧ ¬ regla T j (contraria x) := by
    intro P A contraria regla T σ α j x inv anon coh hα hT hj hx
    have h1 : regla T j (contraria x) ↔ regla T j x := by
      have := anon σ α T T hα hT j x
      rw [hj, hx] at this
      exact this
    exact ⟨fun h => coh j x h (h1.mpr h), fun h => coh j x (h1.mp h) h⟩
  have dos : ∀ {P A : Type} (contraria : A → A) (antes : (P → P → A → Prop) → P → P → Prop)
      (T : P → P → A → Prop) (σ : Perm P) (α : Perm A) (a b : P),
      AnonimaPrec contraria antes → (∀ p q, antes T p q → ¬ antes T q p) →
      (∀ y, α.f (contraria y) = contraria (α.f y)) → EquivT (renombraT σ α T) T →
      σ.f a = b → σ.f b = a → ¬ antes T a b ∧ ¬ antes T b a := by
    intro P A contraria antes T σ α a b anon asim hα hT hab hba
    have h1 : antes T b a ↔ antes T a b := by
      have := anon σ α T T hα hT a b
      rw [hab, hba] at this
      exact this
    exact ⟨fun h => asim a b h (h1.mpr h), fun h => asim a b (h1.mp h) h⟩
  refine ⟨uno, dos, fun contraria antes T σ α a b j x inv anon asim hα hT hab hba ta tb => ?_⟩
  have ⟨nab, nba⟩ := dos contraria antes T σ α a b anon asim hα hT hab hba
  exact ⟨fun ⟨_, h⟩ => nab (h b tb), fun ⟨_, h⟩ => nba (h a (by rw [inv x]; exact ta))⟩

/-- Intercambio de Ana y Bruno, dejando fija a Carla. -/
def cambiaAB : Perm Estudio33.Persona where
  f | .ana => .bruno | .bruno => .ana | .carla => .carla
  inv | .ana => .bruno | .bruno => .ana | .carla => .carla
  izq x := by cases x <;> rfl
  der x := by cases x <;> rfl

/-- Intercambio de los dos actos sobre el pan. -/
def cambiaBool : Perm Bool where
  f := (!·)
  inv := (!·)
  izq x := by cases x <;> rfl
  der x := by cases x <;> rfl

/-- Un hecho numérico por persona (por ejemplo, el instante de un acuerdo o un rasgo arbitrario)
renombrado al permutar las personas. -/
def renombraF {P : Type} (σ : Perm P) (dato : P → Nat) : P → Nat := fun i => dato (σ.inv i)

/-- Precedencia por dato menor: `i` va antes que `k` si su número es estrictamente menor. -/
def porMenor {P : Type} (dato : P → Nat) (i k : P) : Prop := dato i < dato k

/-- (1) En el caso del pan, ninguna regla anónima y coherente puede consagrar el privilegio de Ana ni
el de Bruno: el tirano único de la v0.33 cae al exigir anonimato. (2) La precedencia por dato menor
(como el instante de un acuerdo) es anónima y asimétrica: desempata cuando los datos difieren (Ana
en 1, Bruno en 2) y se abstiene cuando empatan (ambos en 1). (3) Pero el anonimato y la coherencia no
bastan para la imparcialidad sustantiva (N2): la misma regla anónima aplicada a un rasgo arbitrario
(como la estatura) manda dar el pan a quien menos sufre si tiene mayor valor en ese rasgo. -/
theorem tirano_y_desempate :
    (∀ (regla : (Estudio33.Persona → Estudio33.Persona → Bool → Prop) → Estudio33.Persona → Bool → Prop),
      Anonima (!·) regla → Estudio33.Coherente (regla Estudio33.pan) (!·) →
      ¬ regla Estudio33.pan .carla true ∧ ¬ regla Estudio33.pan .carla false) ∧
    (∀ {P : Type} (σ : Perm P) (dato : P → Nat) (i k : P),
      porMenor (renombraF σ dato) (σ.f i) (σ.f k) ↔ porMenor dato i k) ∧
    (∀ {P : Type} (dato : P → Nat) (i k : P), porMenor dato i k → ¬ porMenor dato k i) ∧
    (let tiempos : Estudio33.Persona → Nat := fun | .ana => 1 | .bruno => 2 | .carla => 0
      let empate : Estudio33.Persona → Nat := fun | .ana => 1 | .bruno => 1 | .carla => 0
      Estudio33.Prevalece Estudio33.pan (!·) (porMenor tiempos) .ana .carla true ∧
      ¬ Estudio33.Prevalece Estudio33.pan (!·) (porMenor tiempos) .bruno .carla false ∧
      ¬ Estudio33.Prevalece Estudio33.pan (!·) (porMenor empate) .ana .carla true ∧
      ¬ Estudio33.Prevalece Estudio33.pan (!·) (porMenor empate) .bruno .carla false) ∧
    (let hambre : Estudio33.Persona → Nat := fun | .ana => 1 | .bruno => 5 | .carla => 0
      let rasgoArbitrario : Estudio33.Persona → Nat := fun | .ana => 1 | .bruno => 2 | .carla => 0
      hambre .ana < hambre .bruno ∧
      Estudio33.Prevalece Estudio33.pan (!·) (porMenor rasgoArbitrario) .ana .carla true) := by
  have hpan : EquivT (renombraT cambiaAB cambiaBool Estudio33.pan) Estudio33.pan := by
    intro i j x
    constructor
    · rintro (⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩)
      · exact .inr ⟨by rw [← cambiaAB.der i, h1]; rfl, by rw [← cambiaAB.der j, h2]; rfl,
          by rw [← cambiaBool.der x, h3]; rfl⟩
      · exact .inl ⟨by rw [← cambiaAB.der i, h1]; rfl, by rw [← cambiaAB.der j, h2]; rfl,
          by rw [← cambiaBool.der x, h3]; rfl⟩
    · rintro (⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩)
      · exact .inr ⟨rfl, rfl, rfl⟩
      · exact .inl ⟨rfl, rfl, rfl⟩
  have prevT : Estudio33.Prevalece Estudio33.pan (!·)
      (porMenor (fun | .ana => 1 | .bruno => 2 | .carla => 0)) .ana .carla true :=
    ⟨.inl ⟨rfl, rfl, rfl⟩, fun k hk => by
      rcases hk with ⟨_, _, h⟩ | ⟨rfl, _, _⟩
      · exact nomatch h
      · exact Nat.lt_succ_self 1⟩
  refine ⟨fun regla anon coh =>
      simetria_bloquea_mandato.1 (!·) regla Estudio33.pan cambiaAB cambiaBool .carla true
        (fun y => by cases y <;> rfl) anon coh (fun y => by cases y <;> rfl) hpan rfl rfl,
    fun σ dato i k => by unfold porMenor renombraF; rw [σ.izq, σ.izq],
    fun dato i k h1 h2 => Nat.lt_asymm h1 h2,
    ⟨prevT,
      fun ⟨_, h⟩ => Nat.not_lt_of_ge (Nat.le_of_lt (Nat.lt_succ_self 1))
        (h .ana (.inl ⟨rfl, rfl, rfl⟩)),
      fun ⟨_, h⟩ => Nat.lt_irrefl 1 (h .bruno (.inr ⟨rfl, rfl, rfl⟩)),
      fun ⟨_, h⟩ => Nat.lt_irrefl 1 (h .ana (.inl ⟨rfl, rfl, rfl⟩))⟩,
    ⟨by decide, prevT⟩⟩

end Estudio34
