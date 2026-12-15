import Estudio_v62.JustSociety
import Estudio_v41.Esferas

/-!
# Study v0.62 · What the minimum of opportunities adds

An agreement is valid only if whoever accepts it could refuse (N4). Being able to refuse takes a
real alternative (`Enlace`). So part of point 3 is already in point 1, and part of it is new.

The module also compares point 3 with the two readings that were set aside: letting each society
call anything «acceptable» (`MinimoLibre`), and asking for the same opportunities for everyone
(`OportunidadesIguales`).
-/

namespace Estudio62

variable {P : Type}

/-- Nobody could have refused a burden without a real alternative to it. -/
def Enlace (s : Sociedad P) : Prop :=
  ∀ xc ∈ s.impuestas, xc.2.pudoNegarse = true → PuedeDecirNo s.vital (s.opciones xc.1)

/-- Each society sets how many options are enough, whatever those options are worth. -/
def MinimoLibre (minimo : Nat) (s : Sociedad P) : Prop :=
  ∀ x, s.miembro x = true → minimo ≤ (s.opciones x).length

/-- All members have the same options. -/
def OportunidadesIguales (s : Sociedad P) : Prop :=
  ∀ x y, s.miembro x = true → s.miembro y = true → s.opciones x = s.opciones y

/-- Ana's family gives her one more option, with its own means. -/
def familiaQueAyuda : Sociedad Bool := { opciones := fun x => if x then [1, 1, 1] else [1, 1] }

/-- (1) If the burdens of a society meet point 1 and nobody could refuse without a real
        alternative, every member who bears a burden justified only by their acceptance can say
        no.
    (2) Where nobody relies on an agreement, point 3 does not follow from the other three: it is
        a new premise.
    (3) If each society sets the minimum freely, it can set it at nothing: then every society
        meets it, also one where nobody has any option.
    (4) Equal opportunities forbid what point 3 allows: a just society where a family helps its
        own with its own means, which v0.41 accepts whatever the merits.
    (5) Point 3 is not a guarantee of what is vital for everyone. Whoever can use opportunities
        has an option that pays for it; a society that leaves with nothing somebody who cannot
        use them may be just.
    (6) The minimum does not look at anybody's origin: it holds for all if and only if it holds
        for those of each origin. (By definition: point 3 speaks of every member.) -/
theorem minimo_de_oportunidades :
    (∀ {P : Type} (b : Bool) (s : Sociedad P), Punto1 b s → Enlace s →
      ∀ xc ∈ s.impuestas, s.miembro xc.1 = true →
        ¬ Frena xc.2 → ¬ Repara xc.2 → ¬ Cuida xc.2 → xc.2.comun = false →
          PuedeDecirNo s.vital (s.opciones xc.1)) ∧
    (∃ s : Sociedad Bool, Enlace s ∧ (∀ b, Punto1 b s ∧ Punto4 b s) ∧ Punto2 s ∧ ¬ Punto3 s) ∧
    ((∀ {P : Type} (s : Sociedad P), MinimoLibre 0 s) ∧
      ∃ s : Sociedad Bool, MinimoLibre 0 s ∧ ∀ x, s.opciones x = []) ∧
    (Justa false familiaQueAyuda ∧ ¬ OportunidadesIguales familiaQueAyuda ∧
      ∀ mCercano mAjeno : Nat, Estudio41.RespetaEsfera ⟨.privada, mCercano, mAjeno, true⟩) ∧
    ((∀ {P : Type} (s : Sociedad P), Punto3 s → s.tieneMedios = true →
        ∀ x, s.miembro x = true → s.puedeUsar x = true → ∃ j, Real s.vital (s.opciones x) j) ∧
      ∃ s : Sociedad Bool, Justa false s ∧ s.tieneMedios = true ∧
        ∃ x, s.miembro x = true ∧ s.opciones x = []) ∧
    ∀ {P O : Type} (origen : P → O) (s : Sociedad P), Punto3 s ↔
      ∀ o, s.tieneMedios = true → ∀ x, origen x = o → s.miembro x = true → s.puedeUsar x = true →
        PuedeDecirNo s.vital (s.opciones x) := by
  refine ⟨fun b s h1 he xc m hd hf hr hc hk => ?_,
    ⟨{ opciones := fun _ => [1] }, ?_, fun b => ?_, by decide, by decide⟩,
    ⟨fun _ _ _ => Nat.zero_le _, ⟨{ opciones := fun _ => [] }, fun _ _ => Nat.zero_le _, fun _ => rfl⟩⟩,
    ⟨by decide, fun h => ?_, fun _ _ => trivial⟩,
    ⟨fun s h3 hm x hx hu => ?_, ⟨{ puedeUsar := id, opciones := fun x => if x then [1, 1] else [] },
      by decide, rfl, false, rfl, rfl⟩⟩,
    fun origen s => ⟨fun h _ hm x _ => h hm x, fun h hm x => h (origen x) hm x rfl⟩⟩
  · rcases h1.1 xc m hd with h | h | h | h | h
    · exact he xc m h.1.2.1
    · exact absurd h hf
    · exact absurd h hr
    · exact absurd h.2 hc
    · have := h.2.1
      rw [hk] at this; cases this
  · intro _ m; cases m
  · cases b <;> decide
  · have := congrArg List.length (h true false rfl rfl)
    exact absurd this (by decide)
  · obtain ⟨j, _, hj⟩ := h3 hm x hx hu 0
    exact ⟨j, hj⟩

end Estudio62
