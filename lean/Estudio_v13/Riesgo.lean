import Estudio_v11.Clase

/- Estudio v0.13 · ¿Quién paga la compensación? El juicio antes del daño.
   Una población grande y fija. Va a ocurrir una desgracia: según la política que se adopte,
   una persona al azar morirá o m personas al azar sufrirán cada una un daño menor. La política
   A salva a las m y deja morir a la una; la B salva a la una. Antes de saber qué le tocará,
   cada persona compara su riesgo de morir con A y su riesgo de sufrir el daño menor con B.
   `pob`: las actitudes ante el riesgo presentes en la población. `prefiereA a m`: quien tiene
   la actitud a prefiere A cuando son m. -/
namespace Estudio13

open Estudio11

variable {D P : Type}

-- Quien prefiere A con m también la prefiere con más: con B crece su riesgo del daño menor y
-- con A su riesgo de morir no cambia.
abbrev Creciente (prefiereA : P → Nat → Prop) : Prop :=
  ∀ a m m', m ≤ m' → prefiereA a m → prefiereA a m'

-- Pareto antes del daño: si todas las actitudes presentes prefieren A, la carga de B es peor.
abbrev ParetoExAnte (pob : List P) (prefiereA : P → Nat → Prop) (e d : D)
    (peor : Nat × D → Nat × D → Prop) : Prop :=
  ∀ m, (∀ a ∈ pob, prefiereA a m) → peor (m, e) (1, d)

-- Con un número finito de actitudes, si cada una prefiere A con algún número, todas la
-- prefieren con uno común.
theorem unanimidad_finita (pob : List P) (prefiereA : P → Nat → Prop) (c : Creciente prefiereA)
    (h : ∀ a ∈ pob, ∃ m, prefiereA a m) : ∃ M, ∀ a ∈ pob, prefiereA a M := by
  induction pob with
  | nil => exact ⟨0, fun _ h => nomatch h⟩
  | cons a pob ih =>
    obtain ⟨m, hm⟩ := h a (List.mem_cons.mpr (.inl rfl))
    obtain ⟨M, hM⟩ := ih fun b hb => h b (List.mem_cons.mpr (.inr hb))
    refine ⟨max m M, fun b hb => ?_⟩
    rcases List.mem_cons.mp hb with rfl | hb
    · exact c _ _ _ (Nat.le_max_left _ _) hm
    · exact c _ _ _ (Nat.le_max_right _ _) (hM b hb)

-- Alcance exacto. Con clases separadas, hay un régimen con número, gravedad, transitividad,
-- relevancia de clase y Pareto antes del daño exactamente cuando alguna actitud presente no
-- prefiere nunca A.
theorem pareto_ex_ante_y_clase (grave : D → D → Prop) (alta : D → Prop)
    (tg : ∀ a b c, grave a b → grave b c → grave a c) (s : Separadas grave alta)
    (d e : D) (hd : alta d) (he : ¬ alta e) (pob : List P) (prefiereA : P → Nat → Prop)
    (c : Creciente prefiereA) :
    (∃ peor : Nat × D → Nat × D → Prop, Transitiva peor ∧ Numero peor ∧ Gravedad grave peor ∧
      RelevanciaDeClase alta peor ∧ ParetoExAnte pob prefiereA e d peor) ↔
      ∃ a ∈ pob, ∀ m, ¬ prefiereA a m := by
  constructor
  · rintro ⟨peor, -, -, -, r, p⟩
    refine Classical.byContradiction fun h => ?_
    obtain ⟨M, hM⟩ := unanimidad_finita pob prefiereA c fun a ha =>
      Classical.byContradiction fun hn => h ⟨a, ha, fun m hm => hn ⟨m, hm⟩⟩
    exact r d e (M + 1) (Nat.succ_pos _) hd he
      (p (M + 1) fun a ha => c _ _ _ (Nat.le_succ _) (hM a ha))
  · rintro ⟨a, ha, hn⟩
    obtain ⟨peor, t, n, g, r⟩ := (alcance_de_la_clase grave alta tg).2 s
    exact ⟨peor, t, n, g, r, fun m h => absurd (h a ha) (hn m)⟩

-- Actitud con umbral T: prefiere A cuando son más de T. Sin umbral (`none`): nunca la prefiere.
abbrev porUmbral (u : Option Nat) (m : Nat) : Prop := ∃ T, u = some T ∧ T < m

-- El mayor umbral presente.
def mayorUmbral (pob : List (Option Nat)) : Nat := pob.foldr (fun u r => max (u.getD 0) r) 0

-- Con umbrales, todas las actitudes prefieren A exactamente cuando nadie carece de umbral y
-- el número supera el mayor umbral: la persona más reacia fija el número.
theorem la_mas_reacia_fija_el_numero (pob : List (Option Nat)) (m : Nat) (hm : 0 < m) :
    (∀ u ∈ pob, porUmbral u m) ↔ none ∉ pob ∧ mayorUmbral pob < m := by
  induction pob with
  | nil => exact ⟨fun _ => ⟨(nomatch ·), hm⟩, fun _ _ h => nomatch h⟩
  | cons u pob ih =>
    rw [List.forall_mem_cons, ih]
    simp only [mayorUmbral, List.foldr_cons, List.mem_cons] at ih ⊢
    cases u <;> simp [porUmbral, Nat.max_lt, and_left_comm]

end Estudio13
