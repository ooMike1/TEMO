import Estudio_v18.Saber

/- Estudio v0.18 · La propia conciencia y la ajena. `cree w`: en w, el sujeto cree que siente.
   `siente w`: en w, siente. `otro w`: en w, siente otro ser. Lo que el sujeto ve incluye lo que
   cree de sí mismo, de modo que dos mundos que ve igual coinciden en ello. -/
namespace Estudio18

variable {W O : Type}

-- La simetría dice que todo mundo tiene otro que se ve igual y en que el otro ser siente justo si
-- en el primero no siente. Quien cree que siente lo sabe exactamente cuando ningún mundo que se
-- ve igual lo hace creer sin sentir, y lo sabe siempre si creer exige sentir. Con la simetría,
-- lo que se ve no decide si el otro siente; todo criterio que sólo mire lo que se ve falla en
-- algún mundo que se ve igual, y ningún puente que vaya de lo que se ve a que siente vale en todos
-- los mundos.
theorem la_asimetria_de_la_conciencia (obs : W → O) (cree siente otro : W → Prop)
    (accesible : ∀ v w, obs v = obs w → (cree v ↔ cree w))
    (simetria : ∀ w, ∃ v, obs v = obs w ∧ (otro v ↔ ¬ otro w)) (w : W) (h : cree w) :
    (Decide obs siente w ↔ ¬ ∃ v, obs v = obs w ∧ cree v ∧ ¬ siente v) ∧
    ((∀ v, cree v → siente v) → Decide obs siente w) ∧
    ¬ Decide obs otro w ∧ ¬ Decide obs (fun v => ¬ otro v) w ∧
    (∀ k : O → Prop, ∃ v, obs v = obs w ∧ ¬ (k (obs v) ↔ otro v)) ∧
    ∀ S : O → Prop, S (obs w) → ¬ ∀ v, S (obs v) → otro v := by
  obtain ⟨u, hu, giro⟩ := simetria w
  refine ⟨⟨fun d ⟨v, hv, _, ns⟩ => ns (d v hv), fun n v hv =>
      Classical.byContradiction fun ns => n ⟨v, hv, (accesible v w hv).mpr h, ns⟩⟩,
    fun c v hv => c v ((accesible v w hv).mpr h), fun d => giro.mp (d u hu) (d w rfl),
    fun d => d u hu (giro.mpr (d w rfl)), fun k => ?_,
    fun S s b => giro.mp (b u (by rw [hu]; exact s)) (b w s)⟩
  by_cases e : (k (obs w) ↔ otro w)
  · refine ⟨u, hu, fun f => ?_⟩
    rw [hu] at f
    have g := e.symm.trans (f.trans giro)
    exact (fun n : ¬ otro w => n (g.mpr n)) fun o => g.mp o o
  · exact ⟨w, rfl, e⟩

-- Contramodelo: un ser cree que siente en los dos mundos, siente sólo en el primero y ve lo mismo
-- en ambos. Sin la premisa de que creer exige sentir, aunque sienta no lo sabe: ante sí mismo
-- está como ante otro.
theorem creer_sin_sentir : ∃ (obs : Bool → Unit) (cree siente : Bool → Prop),
    (∀ v w, obs v = obs w → (cree v ↔ cree w)) ∧
    (∀ w, ∃ v, obs v = obs w ∧ (siente v ↔ ¬ siente w)) ∧
    cree true ∧ siente true ∧ ¬ Decide obs siente true :=
  ⟨fun _ => (), fun _ => True, fun v => v = true, fun _ _ _ => Iff.rfl,
    fun w => ⟨!w, rfl, by cases w <;> decide⟩, trivial, rfl,
    fun d => Bool.noConfusion (d false rfl)⟩

end Estudio18
