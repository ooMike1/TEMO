import Estudio_v46.ComplejidadComoBarrera
import Estudio_v53.ControlConCosteCiudadano
import Estudio_v53.TensionEntrePilaresYLimites

/-!
# Study v0.57 · Who has to understand the law: the citizen or the whole system

`Estudio_v46` sets a clarity ceiling `K` equal to what ordinary citizens can
understand, and shows that beyond it `(corrupto, corrupto)` is an equilibrium.
Denmark has far more law than an ordinary citizen can follow and the lowest
perceived corruption in the world, so this module separates what that theorem proves from
what its prose suggested, and adds a second reading of `K`. The first reading is
kept as an alternative hypothesis.

1. **Capture is possible, not forced.** Beyond the ceiling, the honest and the
   captured outcome are both equilibria, for any payoffs.
2. **Second reading: the capacity of the whole system.** Press, auditors, and
   courts (`Vigilante`) can check more than one citizen can. The ceiling rises to
   the best reliable watcher (`capacidadMejor`), or to their joint capacity if
   they split the work (`capacidadReparto`), and the healthy band widens with it.
3. **Limits of that reading.** Captured watchers bring the ceiling back to the
   citizen, no finite set of watchers removes it, and without recall no amount of
   checking rules out collusion.
4. **Independence.** If every watcher has the same owner, capturing the owner
   brings the ceiling back to the citizen. Oversight survives the capture of any
   single owner if and only if two capable watchers have different owners.
-/

namespace Estudio57

open Estudio40 (Actitud EsEquilibrioPago)

/-- A watcher other than the ordinary citizen: the legal complexity it can check
    on its own, and whether it is independent rather than captured. -/
structure Vigilante where
  cap    : Nat
  fiable : Bool
  deriving DecidableEq, Repr

/-- Highest complexity that some reliable party, citizen or watcher, can check. -/
def capacidadMejor (K : Nat) (vs : List Vigilante) : Nat :=
  vs.foldr (fun v m => if v.fiable then max v.cap m else m) K

/-- Highest complexity covered when citizens and reliable watchers split the text
    without overlap. -/
def capacidadReparto (K : Nat) (vs : List Vigilante) : Nat :=
  vs.foldr (fun v m => (if v.fiable then v.cap else 0) + m) K

/-- Watchers given as (owner, capacity), after the owner `d` has been captured. -/
def trasCaptura (d : Nat) (vs : List (Nat × Nat)) : List Vigilante :=
  vs.map fun v => ⟨v.2, decide (v.1 ≠ d)⟩

private theorem le_capacidadMejor (L K : Nat) (vs : List Vigilante) :
    L ≤ capacidadMejor K vs ↔ L ≤ K ∨ ∃ v ∈ vs, v.fiable = true ∧ L ≤ v.cap := by
  induction vs with
  | nil => simp [capacidadMejor]
  | cons v vs ih =>
    have e : capacidadMejor K (v :: vs) =
      if v.fiable then max v.cap (capacidadMejor K vs) else capacidadMejor K vs := rfl
    rw [e]
    have hm : ∀ a b, L ≤ max a b ↔ L ≤ a ∨ L ≤ b := fun a b => by omega
    cases hf : v.fiable
    · simp [ih, hf]
    · simp only [if_true, hm, ih, List.mem_cons, exists_eq_or_imp, hf, true_and]
      exact or_left_comm

private theorem le_tras_captura (L K d : Nat) (vs : List (Nat × Nat)) (h : K < L) :
    L ≤ capacidadMejor K (trasCaptura d vs) ↔ ∃ v ∈ vs, v.1 ≠ d ∧ L ≤ v.2 := by
  rw [le_capacidadMejor]
  constructor
  · rintro (h' | ⟨_, hv, hf, hL⟩)
    · omega
    · obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hv
      exact ⟨w, hw, of_decide_eq_true hf, hL⟩
  · rintro ⟨w, hw, hne, hL⟩
    exact .inr ⟨_, List.mem_map.mpr ⟨w, hw, rfl⟩, decide_eq_true hne, hL⟩

/-- (1) Beyond the ceiling of v0.46, with recall, `(honesto, honesto)` and
        `(corrupto, corrupto)` are both equilibria; the same holds with the general
        payoffs of v0.53 whenever citizens do not mobilize.
    (2) The citizen's capacity never exceeds that of the best reliable watcher, nor
        this one their joint capacity. If `K < L ≤ capacidadMejor K vs`, the law is
        opaque to the citizen but not to the system, and with recall the honest
        outcome is the only equilibrium. A framework fits in the healthy band of the
        system if and only if `Lmin ≤ capacidadMejor K vs`.
    (3) With every watcher captured both capacities fall back to `K`; every finite
        set of watchers leaves laws that nobody covers; and without recall
        `(corrupto, corrupto)` stays an equilibrium however transparent the system.
    (4) Capturing the single owner of all watchers brings the ceiling back to `K`;
        a law beyond the citizen stays covered after the capture of any one owner if
        and only if two watchers able to check it have different owners. -/
theorem vigilancia_de_todo_el_sistema :
    ((∀ L K : Nat, K < L →
        EsEquilibrioPago
          (Estudio40.pagoA (Estudio46.transparenciaEfectiva L K) true)
          (Estudio40.pagoB (Estudio46.transparenciaEfectiva L K) true) .honesto .honesto ∧
        EsEquilibrioPago
          (Estudio40.pagoA (Estudio46.transparenciaEfectiva L K) true)
          (Estudio40.pagoB (Estudio46.transparenciaEfectiva L K) true) .corrupto .corrupto) ∧
      (∀ pSolo pHonesto pColusion pSancion : Nat,
        pSolo ≤ pHonesto → pHonesto ≤ pColusion →
        EsEquilibrioPago
          (Estudio53.pagoOrganoA pSolo pHonesto pColusion pSancion false)
          (Estudio53.pagoOrganoB pSolo pHonesto pColusion pSancion false) .honesto .honesto ∧
        EsEquilibrioPago
          (Estudio53.pagoOrganoA pSolo pHonesto pColusion pSancion false)
          (Estudio53.pagoOrganoB pSolo pHonesto pColusion pSancion false) .corrupto .corrupto)) ∧
    ((∀ (K : Nat) (vs : List Vigilante),
        K ≤ capacidadMejor K vs ∧ capacidadMejor K vs ≤ capacidadReparto K vs) ∧
      (∀ (L K : Nat) (vs : List Vigilante), K < L → L ≤ capacidadMejor K vs →
        Estudio46.transparenciaEfectiva L K = false ∧
        Estudio46.transparenciaEfectiva L (capacidadMejor K vs) = true ∧
        ∀ a b : Actitud,
          EsEquilibrioPago
            (Estudio40.pagoA (Estudio46.transparenciaEfectiva L (capacidadMejor K vs)) true)
            (Estudio40.pagoB (Estudio46.transparenciaEfectiva L (capacidadMejor K vs)) true) a b →
          a = .honesto ∧ b = .honesto) ∧
      (∀ (Lmin K : Nat) (vs : List Vigilante),
        (∃ L, Estudio53.enCorredorSano Lmin L (capacidadMejor K vs)) ↔
          Lmin ≤ capacidadMejor K vs)) ∧
    ((∀ (K : Nat) (vs : List Vigilante), (∀ v ∈ vs, v.fiable = false) →
        capacidadMejor K vs = K ∧ capacidadReparto K vs = K) ∧
      (∀ (K : Nat) (vs : List Vigilante), ∃ L,
        Estudio46.transparenciaEfectiva L (capacidadReparto K vs) = false) ∧
      (∀ t : Bool,
        EsEquilibrioPago (Estudio40.pagoA t false) (Estudio40.pagoB t false)
          .corrupto .corrupto)) ∧
    ((∀ (K d : Nat) (vs : List (Nat × Nat)), (∀ v ∈ vs, v.1 = d) →
        capacidadMejor K (trasCaptura d vs) = K) ∧
      (∀ (L K : Nat) (vs : List (Nat × Nat)), K < L →
        ((∀ d, L ≤ capacidadMejor K (trasCaptura d vs)) ↔
          ∃ v ∈ vs, ∃ w ∈ vs, v.1 ≠ w.1 ∧ L ≤ v.2 ∧ L ≤ w.2))) := by
  have captados : ∀ (K : Nat) (vs : List Vigilante), (∀ v ∈ vs, v.fiable = false) →
      capacidadMejor K vs = K ∧ capacidadReparto K vs = K := by
    intro K vs h
    induction vs with
    | nil => exact ⟨rfl, rfl⟩
    | cons v vs ih =>
      have hv := h v (List.mem_cons_self ..)
      have ⟨h1, h2⟩ := ih fun w hw => h w (List.mem_cons_of_mem _ hw)
      refine ⟨?_, ?_⟩
      · show (if v.fiable then max v.cap (capacidadMejor K vs) else capacidadMejor K vs) = K
        simp [hv, h1]
      · show (if v.fiable then v.cap else 0) + capacidadReparto K vs = K
        simp [hv, h2]
  refine ⟨⟨fun L K h => ?_, fun s h c x hsh hhc => ?_⟩, ⟨fun K vs => ⟨?_, ?_⟩, fun L K vs h hL => ?_,
    fun Lmin K vs => ⟨?_, fun h => ⟨Lmin, ?_, ?_⟩⟩⟩, ⟨captados, fun K vs => ?_, fun t => ?_⟩,
    ⟨fun K d vs h => ?_, fun L K vs h => ?_⟩⟩
  · have ht : Estudio46.transparenciaEfectiva L K = false :=
      decide_eq_false (Nat.not_le_of_gt h)
    rw [ht]
    exact ⟨⟨fun a => by cases a <;> decide, fun b => by cases b <;> decide⟩,
      ⟨fun a => by cases a <;> decide, fun b => by cases b <;> decide⟩⟩
  · refine ⟨⟨fun a => ?_, fun b => ?_⟩, ⟨fun a => ?_, fun b => ?_⟩⟩
    · cases a <;> simp [Estudio53.pagoOrganoA, hsh]
    · cases b <;> simp [Estudio53.pagoOrganoB, Estudio53.pagoOrganoA, hsh]
    · cases a <;> simp [Estudio53.pagoOrganoA, hhc]
    · cases b <;> simp [Estudio53.pagoOrganoB, Estudio53.pagoOrganoA, hhc]
  · exact (le_capacidadMejor K K vs).mpr (.inl (Nat.le_refl K))
  · induction vs with
    | nil => exact Nat.le_refl K
    | cons v vs ih =>
      show (if v.fiable then max v.cap (capacidadMejor K vs) else capacidadMejor K vs) ≤
        (if v.fiable then v.cap else 0) + capacidadReparto K vs
      cases v.fiable
      · simpa using ih
      · simp only [if_true]
        omega
  · have ht : Estudio46.transparenciaEfectiva L (capacidadMejor K vs) = true := decide_eq_true hL
    refine ⟨decide_eq_false (Nat.not_le_of_gt h), ht, ?_⟩
    rw [ht]
    exact Estudio40.contrapesos_y_colusion.2.2.2.2
  · rintro ⟨L, h1, h2⟩
    exact Nat.le_trans (of_decide_eq_true h1) (of_decide_eq_true h2)
  · exact decide_eq_true (Nat.le_refl Lmin)
  · exact decide_eq_true h
  · exact ⟨capacidadReparto K vs + 1, decide_eq_false (by omega)⟩
  · cases t <;> exact ⟨fun a => by cases a <;> decide, fun b => by cases b <;> decide⟩
  · refine (captados K _ fun v hv => ?_).1
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hv
    exact decide_eq_false fun hne => hne (h w hw)
  · simp only [le_tras_captura L K _ vs h]
    constructor
    · intro hd
      obtain ⟨v, hv, _, hLv⟩ := hd 0
      obtain ⟨w, hw, hne, hLw⟩ := hd v.1
      exact ⟨v, hv, w, hw, fun e => hne e.symm, hLv, hLw⟩
    · rintro ⟨v, hv, w, hw, hne, hLv, hLw⟩ d
      by_cases e : v.1 = d
      · exact ⟨w, hw, fun e' => hne (e.trans e'.symm), hLw⟩
      · exact ⟨v, hv, e, hLv⟩

end Estudio57
