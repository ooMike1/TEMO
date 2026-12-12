import Estudio_v08.Metodo
import Estudio_v07.Simetria
import Estudio_v07.Auxilio
import Estudio_v07.Derecho

namespace Estudio08.Instancias
open Estudio08

-- Teoremas de alcance exacto de v0.7 reobtenidos con el lema del régimen
-- extremo. Cada enunciado se toma del original con `type_of%`: Lean comprueba
-- que se demuestra exactamente lo mismo y no una variante.

-- Régimen mínimo de deberes o razones.

theorem anclas : type_of% @Estudio07.alcance_exacto_de_las_anclas := by
  intro C P perfil ancla c
  simpa only [and_imp] using alcance_por_regimen_minimo
    (fun r => Estudio.Invariant perfil r ∧ ∀ a, ancla a → r a)
    (fun x => ∃ a, ancla a ∧ perfil a = perfil x)
    ⟨fun _ _ igual => by simp only [igual], fun a ha => ⟨a, ha, rfl⟩⟩
    (fun _ ⟨inv, incluye⟩ x ⟨a, ha, igual⟩ => (inv a x igual).mp (incluye a ha)) c

theorem interes_propio : type_of% @Estudio07.limite_del_interes_propio := by
  intro V i j
  simpa only [and_imp] using alcance_por_regimen_extremo (fun r s => ∀ x y, r x y → s x y)
    (fun r : V → V → Prop => (∀ (π : Equiv.Perm V) x y, r (π x) (π y) ↔ r x y) ∧ ∀ x, r x x)
    Eq ⟨fun π _ _ => π.injective.eq_iff, fun _ => rfl⟩
    (fun _ ⟨_, propia⟩ x _ igual => by subst igual; exact propia x)
    (fun r => r i j) (fun _ _ h => h i j)

theorem gratitud : type_of% @Estudio07.atribucion_de_gratitud := by
  intro H P contribuyo
  exact alcance_por_regimen_extremo (fun r s => ∀ h p, r h p → s h p)
    (fun razon : H → P → Prop => ∀ h p, contribuyo h p → razon h p) contribuyo
    (fun _ _ hecho => hecho) (fun _ reconoce => reconoce)
    (fun razon => ∃ p, ∀ h, razon h p) (fun _ _ incl ⟨p, todos⟩ => ⟨p, fun h => incl h p (todos h)⟩)

theorem corresponder : type_of% @Estudio07.alcance_de_corresponder_a_desconocidos := by
  intro P recibido ocasion extiende p
  simpa only [and_imp] using alcance_por_regimen_minimo
    (fun razon => (∀ b, recibido b → razon b) ∧
      (extiende = true → (∃ b, recibido b) → ∀ x, ocasion x → razon x))
    (fun x => recibido x ∨ (extiende = true ∧ (∃ b, recibido b) ∧ ocasion x))
    ⟨fun _ hb => Or.inl hb, fun si beneficio _ oportunidad => Or.inr ⟨si, beneficio, oportunidad⟩⟩
    (fun _ ⟨directa, extension⟩ x hx => hx.elim (directa x)
      fun ⟨si, beneficio, oportunidad⟩ => extension si beneficio x oportunidad) p

theorem reproche : type_of% @Estudio07.fundamentos_del_reproche_por_la_jarra := by
  intro toma titulo respeto equivalencia pacto motivo
  have h := alcance_por_regimen_minimo
    (fun razon : Estudio07.MotivoDeReproche → Prop => (toma → titulo → razon .titulo) ∧
      (toma → respeto → equivalencia → razon .reciprocidad) ∧ (toma → pacto → razon .pacto))
    (fun m => toma ∧ match m with
      | .titulo => titulo
      | .reciprocidad => respeto ∧ equivalencia
      | .pacto => pacto)
    ⟨fun t h => ⟨t, h⟩, fun t r e => ⟨t, r, e⟩, fun t h => ⟨t, h⟩⟩
    (fun _ ⟨a, b, c⟩ m ⟨t, h⟩ => by
      cases m
      · exact a t h
      · exact b t h.1 h.2
      · exact c t h) motivo
  simp only [and_imp] at h
  cases motivo <;> exact h

theorem deber_reparador : type_of% @Estudio07.Auxilio.alcance_del_deber_reparador := by
  intro P responsable via pendiente extiende p
  simpa only [and_imp] using alcance_por_regimen_minimo
    (fun debe => (∀ x, pendiente → responsable x → debe x) ∧
      (extiende = true → ∀ x, pendiente → via x → debe x))
    (fun x => pendiente ∧ (responsable x ∨ (extiende = true ∧ via x)))
    ⟨fun _ hp hr => ⟨hp, Or.inl hr⟩, fun e _ hp hv => ⟨hp, Or.inr ⟨e, hv⟩⟩⟩
    (fun _ ⟨directo, porVia⟩ x ⟨hp, h⟩ => h.elim (directo x hp) fun ⟨e, hv⟩ => porVia e x hp hv) p

theorem especies : type_of% @Estudio07.Auxilio.alcance_de_la_solidaridad_entre_especies := by
  intro P E especie testigo sintiente caso
  exact (alcance_por_regimen_extremo (fun r s => ∀ v, r v → s v)
    (fun debe => ∀ v, caso v → sintiente v → especie v = especie testigo → debe v)
    (fun v => caso v ∧ sintiente v ∧ especie v = especie testigo)
    (fun _ c s e => ⟨c, s, e⟩) (fun _ h v ⟨c, s, e⟩ => h v c s e)
    (fun debe => ∀ v, caso v → sintiente v → debe v)
    (fun _ _ incl h v c s => incl v (h v c s))).trans
    ⟨fun h v c s => (h v c s).2.2, fun h v c s => ⟨c, s, h v c s⟩⟩

theorem perdon : type_of% @Estudio07.Auxilio.cuando_el_perdon_basta_para_inferir_virtud := by
  intro C perdona generoso
  exact (alcance_por_regimen_extremo (fun r s => ∀ c, r c → s c)
    (fun virtuoso => ∀ c, perdona c → generoso c → virtuoso c)
    (fun c => perdona c ∧ generoso c) (fun _ p g => ⟨p, g⟩) (fun _ h c ⟨p, g⟩ => h c p g)
    (fun virtuoso => ∀ c, perdona c → virtuoso c) (fun _ _ incl h c p => incl c (h c p))).trans
    ⟨fun h c p => (h c p).2, fun h c p => ⟨p, h c p⟩⟩

theorem razon_favorable : type_of% @Estudio07.Auxilio.alcance_de_una_razon_favorable := by
  intro A R permite realiza otrasRazones plan
  exact alcance_por_regimen_extremo (fun r s => ∀ a b, r a b → s a b)
    (fun supera => ∀ a b, realiza a = true → realiza b = false →
      otrasRazones a = otrasRazones b → supera a b)
    (fun a b => realiza a = true ∧ realiza b = false ∧ otrasRazones a = otrasRazones b)
    (fun _ _ x y z => ⟨x, y, z⟩) (fun _ h a b ⟨x, y, z⟩ => h a b x y z)
    (fun supera => ∃ a, permite a ∧ supera a plan)
    (fun _ _ incl ⟨a, pa, sa⟩ => ⟨a, pa, incl a plan sa⟩)

theorem vida : type_of% @Estudio07.alcance_del_derecho_a_la_vida := by
  intro A P titular priva a
  exact alcance_por_regimen_minimo (fun prohibido => ∀ x p, titular p → priva x p → prohibido x)
    (fun x => ∃ p, titular p ∧ priva x p) (fun x p t h => ⟨p, t, h⟩)
    (fun _ h x ⟨p, t, hp⟩ => h x p t hp) a

-- Régimen máximo de permisos: la inclusión se lee al revés.

theorem prevencion : type_of% @Estudio07.Auxilio.alcance_de_la_prevencion := by
  intro avisoEficaz a
  refine (alcance_por_regimen_extremo (fun r s => ∀ p, s p → r p)
    (fun permite => ∀ p, permite p → Estudio07.Auxilio.evitaExposicion avisoEficaz p = true)
    (fun p => Estudio07.Auxilio.evitaExposicion avisoEficaz p = true) (fun _ h => h) (fun _ h => h)
    (fun permite => ¬ permite a) (fun _ _ incl no s => no (incl a s))).trans ?_
  cases a <;> cases avisoEficaz <;> simp [Estudio07.Auxilio.evitaExposicion]

theorem fuente : type_of% @Estudio07.alcance_del_control_de_una_fuente := by
  intro Via comunica usaFuente autoriza
  refine (alcance_por_regimen_extremo (fun r s => ∀ v, s v → r v)
    (fun permite => ∀ v, permite v → usaFuente v → autoriza v)
    (fun v => usaFuente v → autoriza v) (fun _ h => h) (fun _ h v hv => h v hv)
    (fun r => ¬ ∃ v, r v ∧ comunica v) (fun _ _ incl q ⟨v, sv, cv⟩ => q ⟨v, incl v sv, cv⟩)).trans ?_
  simp only [not_exists, not_and]
  apply forall_congr'
  intro v
  by_cases hu : usaFuente v <;> by_cases ha : autoriza v <;> simp [hu, ha]

end Estudio08.Instancias
