import Estudio_v62.JustSociety
import Estudio_v42.Mundo

/-!
# Study v0.62 · Is the model society of v0.42 just?

`CumpleMarco` (v0.42) gathers the pillars of the society that the study describes. Its fifth
pillar speaks of two things that the definition looks at: what a shared fund charges each person,
and how a victim is paid when the culprit cannot pay it all. `deMarco` translates those two, and
only those two, into burdens and harms. Both are the ones built in v0.39, so they meet points 1, 2
and 4 by themselves: the proof needs nothing else from the framework. Ana takes part in the
activity and is a member; Bruno is an outsider.

The options of each person are not in the model of v0.42, so they are added from outside.

**Limits.** The fund charges whoever shares the activity that causes the harm, so its fee counts
as a repair. That the culprit acknowledges the fault is added here, because v0.38 asks for it and
the settlement of v0.39 does not record it. The other six pillars speak of other things
(coherence, cooperation, local decision, control of power, private ties), and no burden is made up
for them.
-/

namespace Estudio62

/-- What the fund charges Ana, who takes part. -/
def pagaAna (m : Estudio42.SociedadModelo) : Nat :=
  Estudio39.fondoActividad m.cuotaFondo ⟨true, false, m.beneficioActividad⟩

/-- What the fund charges Bruno, an outsider. -/
def pagaBruno (m : Estudio42.SociedadModelo) : Nat :=
  Estudio39.fondoActividad m.cuotaFondo ⟨false, false, 0⟩

/-- The model society, with the options that each one has. -/
def deMarco (m : Estudio42.SociedadModelo) (ops : Bool → List Nat) : Sociedad Bool where
  miembro := id
  impuestas :=
    (if pagaAna m = 0 then [] else
      [(true, { repara := true, sinPasarse := decide (pagaAna m ≤ m.beneficioActividad) })]) ++
    (if pagaBruno m = 0 then [] else [(false, {})])
  perjuicios := [⟨10, (Estudio39.respaldoConRecobro 10 4).recibeVictima, true, true, false⟩]
  opciones := ops

/-- (1) The fund and the settlement of v0.39, which the model society uses, meet points 1, 2 and 4,
        whatever the options and whatever the rest of the framework says.
    (2) So, in what is translated, the society is just if and only if its member can say no.
    (3) The framework does not settle that: the base society of v0.42 is just with some options
        and not with others. -/
theorem sociedad_modelo_y_justicia :
    (∀ (m : Estudio42.SociedadModelo) (ops : Bool → List Nat),
      Punto1 false (deMarco m ops) ∧ Punto2 (deMarco m ops) ∧ Punto4 false (deMarco m ops)) ∧
    (∀ (m : Estudio42.SociedadModelo) (ops : Bool → List Nat),
      (Justa false (deMarco m ops) ↔ PuedeDecirNo 1 (ops true))) ∧
    (Estudio42.CumpleMarco Estudio42.sociedadBase ∧
      Justa false (deMarco Estudio42.sociedadBase fun _ => [1, 1]) ∧
      ¬ Justa false (deMarco Estudio42.sociedadBase fun _ => [1])) := by
  have tres : ∀ (m : Estudio42.SociedadModelo) (ops : Bool → List Nat),
      Punto1 false (deMarco m ops) ∧ Punto2 (deMarco m ops) ∧ Punto4 false (deMarco m ops) := by
    intro m ops
    obtain ⟨ajenos, participan⟩ := Estudio39.quien_responde_por_el_dano.2.2.1 m.cuotaFondo
    have hb : pagaBruno m = 0 := ajenos ⟨false, false, 0⟩ ⟨rfl, rfl, rfl⟩
    have ha : pagaAna m ≤ m.beneficioActividad :=
      participan ⟨true, false, m.beneficioActividad⟩ rfl
    have solo : ∀ xc ∈ (deMarco m ops).impuestas, xc.1 = true ∧ Repara xc.2 := by
      intro xc mx
      simp only [deMarco, hb, if_true, List.append_nil] at mx
      split at mx
      · cases mx
      · cases List.mem_singleton.mp mx
        exact ⟨rfl, rfl, decide_eq_true ha⟩
    refine ⟨⟨fun xc mx _ => .inr (.inr (.inl (solo xc mx).2)), fun _ _ _ k => nomatch k⟩,
      fun d k => ?_, fun xc mx k => ?_⟩
    · cases List.mem_singleton.mp k
      exact ⟨fun _ => Nat.le_refl 10, fun _ => rfl⟩
    · have := (solo xc mx).1
      simp only [deMarco, id, this] at k
      cases k
  have dos : ∀ (m : Estudio42.SociedadModelo) (ops : Bool → List Nat),
      (Justa false (deMarco m ops) ↔ PuedeDecirNo 1 (ops true)) := by
    intro m ops
    refine ⟨fun j => j.2.2.1 rfl true rfl rfl, fun k =>
      ⟨(tres m ops).1, (tres m ops).2.1, fun _ x hx _ => ?_, (tres m ops).2.2⟩⟩
    cases x
    · cases hx
    · exact k
  have base := Estudio42.consistencia_unificada.1
  exact ⟨tres, dos, base, (dos _ _).mpr (by decide), fun j => absurd ((dos _ _).mp j) (by decide)⟩

end Estudio62
