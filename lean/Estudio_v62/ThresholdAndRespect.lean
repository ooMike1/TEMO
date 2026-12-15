import Estudio_v62.JustSociety

/-!
# Study v0.62 · The threshold of each society, and respect between societies

Each society decides how much it makes obligatory: the highest common contribution it demands of
its members (`umbral`). Respect for other societies does not depend on anybody's threshold.

**Respect** here means not imposing one's own model, also on a society that asks for less or does
not reach the minimum. It does not forbid criticism, taking in whoever leaves, or stopping,
within limits, whoever is harming others. Two other readings are compared: never intervening
(`NoIntervenirNunca`), and respecting only whoever is just enough in the judge's eyes
(`LicenciaPorMenos`, `LicenciaPorDistinta`).
-/

namespace Estudio62

variable {P : Type}

/-- A society that also chooses which of the four points bind it. -/
def JustaSegun (exige : Fin 4 → Bool) (cuidar : Bool) (s : Sociedad P) : Prop :=
  (exige 0 = true → Punto1 cuidar s) ∧ (exige 1 = true → Punto2 s) ∧
  (exige 2 = true → Punto3 s) ∧ (exige 3 = true → Punto4 cuidar s)

/-- It lays no burden on anybody outside, whatever the reason. -/
def NoIntervenirNunca (s : Sociedad P) : Prop := ∀ xc ∈ s.impuestas, s.miembro xc.1 = true

/-- A society with threshold `u` may impose itself on one with threshold `v` if the other asks
    for less. -/
def LicenciaPorMenos (u v : Nat) : Prop := v < u

/-- A society with threshold `u` may impose itself on one with threshold `v` if the other is
    different. -/
def LicenciaPorDistinta (u v : Nat) : Prop := u ≠ v

private theorem vale_sube {b d : Bool} {u v : Nat} {c : Carga} (h : u ≤ v) :
    Vale b u d c → Vale b v d c := by
  rintro (k | k | k | k | ⟨hd, hc, hu, hv⟩)
  · exact .inl k
  · exact .inr (.inl k)
  · exact .inr (.inr (.inl k))
  · exact .inr (.inr (.inr (.inl k)))
  · exact .inr (.inr (.inr (.inr ⟨hd, hc, Nat.le_trans hu h, hv⟩)))

private theorem fuera_sin_umbral (b : Bool) (u v : Nat) (c : Carga) :
    Vale b u false c ↔ Vale b v false c := by
  simp only [Vale, Bool.false_eq_true, false_and]

/-- (1) Raising the threshold never makes a just society unjust.
    (2) There are just societies with any threshold, and each of them demands all of it.
    (3) A burden whose only reason is the common good is valid if and only if it falls on a
        member, does not exceed the threshold, and leaves what is vital.
    (4) If a society could also choose which of the four points bind it, any society would be
        just by its own choice. If all four bind, this is the definition. -/
theorem umbral_de_cada_sociedad :
    (∀ {P : Type} (b : Bool) (s : Sociedad P) (v : Nat), s.umbral ≤ v → Justa b s →
      Justa b { s with umbral := v }) ∧
    (∀ (b : Bool) (u : Nat),
      Justa b ({ umbral := u, impuestas := [(true, cuota u), (false, cuota u)] } : Sociedad Bool)) ∧
    (∀ (b d : Bool) (u n : Nat) (vital : Bool),
      Vale b u d { comun := true, coste := n, dejaLoVital := vital } ↔
        d = true ∧ n ≤ u ∧ vital = true) ∧
    ∀ {P : Type} (b : Bool) (s : Sociedad P),
      (∃ exige, JustaSegun exige b s) ∧ (JustaSegun (fun _ => true) b s ↔ Justa b s) := by
  refine ⟨fun b s v h j => ⟨⟨fun xc m k => vale_sube h (j.1.1 xc m k), j.1.2⟩, j.2.1, j.2.2.1,
      fun xc m k => (fuera_sin_umbral b s.umbral v xc.2).mp (j.2.2.2 xc m k)⟩,
    fun b u => ⟨⟨fun xc m _ => ?_, fun _ _ _ k => nomatch k⟩, fun _ k => (nomatch k),
      (by decide : Punto3 ({} : Sociedad Bool)), fun _ _ k => nomatch k⟩,
    fun b d u n vital => ⟨?_, fun ⟨hd, hn, hv⟩ => .inr (.inr (.inr (.inr ⟨hd, rfl, hn, hv⟩)))⟩,
    fun b s => ⟨⟨fun _ => false, fun k => (nomatch k), fun k => (nomatch k), fun k => (nomatch k),
      fun k => (nomatch k)⟩, fun h => ⟨h.1 rfl, h.2.1 rfl, h.2.2.1 rfl, h.2.2.2 rfl⟩,
      fun h => ⟨fun _ => h.1, fun _ => h.2.1, fun _ => h.2.2.1, fun _ => h.2.2.2⟩⟩⟩
  · simp only [List.mem_cons, List.not_mem_nil, or_false] at m
    rcases m with rfl | rfl <;>
      exact .inr (.inr (.inr (.inr ⟨rfl, rfl, Nat.le_refl u, rfl⟩)))
  · rintro (k | k | k | k | ⟨hd, _, hn, hv⟩)
    · exact nomatch k.2
    · exact nomatch k.1
    · exact nomatch k.1
    · exact nomatch k.2.1
    · exact ⟨hd, hn, hv⟩

/-- (1) Respect is point 1 for those outside: every burden, inside or outside, has a valid reason
        if and only if the members' burdens have one and point 4 holds.
    (2) If point 1 protected members only, a society just on the inside could charge outsiders
        for its own model.
    (3) What may be imposed on somebody outside depends on nobody's threshold.
    (4) Whoever harms others may be stopped, within limits: inside or outside, and at every
        threshold.
    (5) Never intervening is enough for point 4, and asks for more: a just society that stops an
        attacker from outside does not meet it.
    (6) If asking for less is a reason to impose, of two societies with different thresholds
        exactly one has a licence over the other. If being different is enough, both have it. -/
theorem respeto_entre_sociedades :
    (∀ {P : Type} (b : Bool) (s : Sociedad P),
      (∀ xc ∈ s.impuestas, Vale b s.umbral (s.miembro xc.1) xc.2) ↔
        (∀ xc ∈ s.impuestas, s.miembro xc.1 = true → Vale b s.umbral true xc.2) ∧ Punto4 b s) ∧
    (∀ b : Bool, ∃ s : Sociedad Bool, Punto1 b s ∧ Punto2 s ∧ Punto3 s ∧ ¬ Punto4 b s ∧
      ∀ xc ∈ s.impuestas, Comun s.umbral xc.2) ∧
    (∀ (b : Bool) (u v : Nat) (c : Carga), Vale b u false c ↔ Vale b v false c) ∧
    (∀ (b d : Bool) (u : Nat) (c : Carga), Frena c → Vale b u d c) ∧
    ((∀ {P : Type} (b : Bool) (s : Sociedad P), NoIntervenirNunca s → Punto4 b s) ∧
      ∃ s : Sociedad Bool, Justa false s ∧ ¬ NoIntervenirNunca s ∧
        ∀ xc ∈ s.impuestas, Frena xc.2) ∧
    ∀ u v : Nat, u ≠ v →
      ((LicenciaPorMenos u v ∧ ¬ LicenciaPorMenos v u) ∨
        (¬ LicenciaPorMenos u v ∧ LicenciaPorMenos v u)) ∧
      LicenciaPorDistinta u v ∧ LicenciaPorDistinta v u := by
  refine ⟨fun b s => ⟨fun h => ⟨fun xc m k => ?_, fun xc m k => ?_⟩, fun h xc m => ?_⟩,
    fun b => ⟨{ miembro := id, umbral := 1, impuestas := [(false, cuota 1)] }, ?_⟩,
    fuera_sin_umbral, fun _ _ _ _ h => .inr (.inl h),
    ⟨fun b s h xc m k => absurd (h xc m) (by rw [k]; decide),
      ⟨{ miembro := id, impuestas := [(false, frena)] }, by decide,
        fun h => absurd (h _ (.head _)) (by decide), by decide⟩⟩,
    fun u v h => ⟨?_, h, Ne.symm h⟩⟩
  · have := h xc m; rwa [k] at this
  · have := h xc m; rwa [k] at this
  · cases k : s.miembro xc.1
    · exact h.2 xc m k
    · exact h.1 xc m k
  · cases b <;> decide
  · rcases Nat.lt_or_gt_of_ne h with k | k
    · exact .inr ⟨Nat.lt_asymm k, k⟩
    · exact .inl ⟨k, Nat.lt_asymm k⟩

end Estudio62
