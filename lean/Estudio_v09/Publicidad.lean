/- Estudio v0.9 · El fundamento y la publicidad de las razones (Nagel, Korsgaard).
   `razon a b`: a tiene alguna razón para aliviar el sufrimiento de b. -/
namespace Estudio09

-- Publicidad normativa: la razón que tiene uno respecto de b la tiene cualquiera.
abbrev Publica {P : Type} (razon : P → P → Prop) : Prop := ∀ a b c, razon a b → razon c b

-- Definicional. La publicidad normativa equivale a que la razón dependa sólo de
-- quien sufre, es decir, a la neutralidad respecto del agente. Con el punto de
-- partida mínimo, cada agente respecto de su propio sufrimiento, cualquiera
-- tiene razón respecto del sufrimiento de cualquier agente: es el paso mismo.
theorem publicidad_normativa {P : Type} (razon : P → P → Prop) :
    (Publica razon ↔ ∃ F : P → Prop, ∀ a b, razon a b ↔ F b) ∧
    ∀ agente : P → Prop, (∀ x, agente x → razon x x) → Publica razon →
      ∀ a b, agente b → razon a b :=
  ⟨⟨fun h => ⟨fun b => ∃ a, razon a b, fun a b => ⟨fun r => ⟨a, r⟩, fun ⟨c, r⟩ => h c b a r⟩⟩,
    fun ⟨_, hF⟩ a b c r => (hF c b).2 ((hF a b).1 r)⟩,
   fun _ propia pub a b hb => pub b b a (propia b hb)⟩

-- La razón se funda sólo en un rasgo F de quien sufre: los casos con el mismo
-- rasgo valen igual, sea quien sea el que tiene la razón.
abbrev FundadaEn {P : Type} (F : P → Bool) (razon : P → P → Prop) : Prop :=
  ∀ a b a' b', F b = F b' → (razon a b ↔ razon a' b')

-- Alcance exacto: si cada agente tiene razón respecto de su propio sufrimiento,
-- la razón respecto de b se sigue en todos los regímenes fundados en F
-- exactamente cuando algún agente comparte con b el rasgo.
theorem alcance_del_fundamento {P : Type} (F agente : P → Bool) (a b : P) :
    (∀ razon, FundadaEn F razon → (∀ x, agente x = true → razon x x) → razon a b) ↔
    ∃ x, agente x = true ∧ F x = F b :=
  ⟨fun h => h (fun _ b => ∃ x, agente x = true ∧ F x = F b)
      (fun _ _ _ _ e => by dsimp only; rw [e]) fun x hx => ⟨x, hx, rfl⟩,
   fun ⟨x, hx, e⟩ _ fundada propia => (fundada x x a b e).1 (propia x hx)⟩

-- Publicidad por interpelación: si b dirige a c la razón que le da su
-- sufrimiento y c la entiende, c tiene esa razón.
abbrev Interpelacion {P : Type} (interpela entiende : P → P → Prop)
    (razon : P → P → Prop) : Prop :=
  ∀ b c, interpela b c → entiende c b → razon c b

-- Alcance exacto: con el punto de partida mínimo, c tiene razón respecto del
-- sufrimiento de b en todos los regímenes exactamente cuando c es un agente y b
-- es c, o bien b interpela a c y c le entiende.
theorem alcance_de_la_interpelacion {P : Type} (agente : P → Prop)
    (interpela entiende : P → P → Prop) (c b : P) :
    (∀ razon, (∀ x, agente x → razon x x) → Interpelacion interpela entiende razon → razon c b) ↔
    (c = b ∧ agente c) ∨ (interpela b c ∧ entiende c b) :=
  ⟨fun h => h (fun c b => (c = b ∧ agente c) ∨ (interpela b c ∧ entiende c b))
      (fun _ hx => .inl ⟨rfl, hx⟩) fun _ _ i e => .inr ⟨i, e⟩,
   fun h _ propia inter => h.elim (fun ⟨e, hc⟩ => by subst e; exact propia c hc)
      fun ⟨i, e⟩ => inter b c i e⟩

end Estudio09
