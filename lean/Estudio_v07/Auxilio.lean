import Estudio_v06.Razon
import Estudio_v06.Justicia

namespace Estudio07.Auxilio

-- Planes completos para un testigo. Cubrir incluye procurar ayuda efectiva
-- o contar con auxilio ajeno ya asegurado. Una mera esperanza no basta.
structure Escena (Plan Persona : Type) where
  necesidadGraveConocida : Persona → Prop
  cubre : Plan → Persona → Prop
  factible : Plan → Prop
  medioLegitimo : Plan → Prop
  costeYRiesgoBajos : Plan → Prop
  sinDeberPrevalenteDesatendido : Plan → Prop

abbrev Via {A P} (e : Escena A P) (a : A) :=
  e.factible a ∧ e.medioLegitimo a ∧ e.costeYRiesgoBajos a ∧ e.sinDeberPrevalenteDesatendido a

abbrev Pendiente {A P} (e : Escena A P) (a : A) (p : P) :=
  e.necesidadGraveConocida p ∧ ¬ e.cubre a p

-- Premisa normativa propuesta. Se reutiliza la comparación entre conjuntos
-- de v0.6 aplicándola a necesidades pendientes. El permiso es independiente.
abbrev Principio {A P} (e : Escena A P) (permite : A → Prop) :=
  ∀ a b, Via e b → Estudio06.RetiraQuejas (Pendiente e) b a → ¬ permite a

-- Cualquier plan permitido debe cubrir alguna necesidad grave conocida si
-- hay una vía cualificada que cubre una. No elige por anticipado a la víctima.
theorem debe_cubrir_alguna {A P} {e : Escena A P} {permite : A → Prop}
    (principio : Principio e permite) {b : A} (via : Via e b) {p : P}
    (grave : e.necesidadGraveConocida p) (auxilio : e.cubre b p) {a : A}
    (permitido : permite a) : ∃ i, e.necesidadGraveConocida i ∧ e.cubre a i := by
  apply Classical.byContradiction
  intro ninguna
  have pendiente (i : P) (hi : e.necesidadGraveConocida i) : Pendiente e a i :=
    ⟨hi, fun h => ninguna ⟨i, hi, h⟩⟩
  exact principio a b via ⟨fun i h => pendiente i h.1,
    p, pendiente p grave, fun h => h.2 auxilio⟩ permitido

-- Un aviso eficaz y una sola víctima. Se varían por separado los cuatro
-- requisitos de la vía, la gravedad conocida y la cobertura ya asegurada.
def aviso (grave cubierta posible legitimo asequible compatible : Bool) : Escena Bool Unit where
  necesidadGraveConocida := fun _ => grave = true
  cubre := fun daAviso _ => (cubierta || daAviso) = true
  factible := fun a => a = false ∨ posible = true
  medioLegitimo := fun a => a = false ∨ legitimo = true
  costeYRiesgoBajos := fun a => a = false ∨ asequible = true
  sinDeberPrevalenteDesatendido := fun a => a = false ∨ compatible = true

-- Se fija únicamente qué planes permite esta regla. Otros deberes pueden
-- restringirlos más. Exhaustivo en los seis rasgos y en los cuatro regímenes.
theorem cuando_es_obligatorio_avisar :
    ∀ grave cubierta posible legitimo asequible compatible omite avisa : Bool,
    Principio (aviso grave cubierta posible legitimo asequible compatible)
      (fun a => (if a then avisa else omite) = true) ↔
    ((grave && !cubierta && posible && legitimo && asequible && compatible) = true →
      omite = false) := by
  intro grave cubierta posible legitimo asequible compatible omite avisa
  simp [Principio, Via, Estudio06.RetiraQuejas, Pendiente, aviso, Bool.forall_bool]
  cases grave <;> cases cubierta <;> simp_all

-- Dos víctimas y una plaza. none = omitir, some p = rescatar a p.
def unaPlaza : Escena (Option Bool) Bool :=
  ⟨fun _ => True, fun a p => a = some p, fun _ => True, fun _ => True,
    fun _ => True, fun _ => True⟩

theorem rescates_incompatibles :
    (∀ p, ∃ a, Via unaPlaza a ∧ unaPlaza.cubre a p) ∧
    (¬ ∃ a, ∀ p, unaPlaza.cubre a p) ∧
    (∀ (permite : Option Bool → Prop), Principio unaPlaza permite ↔ ¬ permite none) := by
  refine ⟨fun p => ⟨some p, ⟨trivial, trivial, trivial, trivial⟩, rfl⟩, ?_, ?_⟩
  · rintro ⟨a, h⟩
    have eq : some false = some true := (h false).symm.trans (h true)
    contradiction
  · intro permite
    constructor
    · intro principio
      apply principio none (some true) ⟨trivial, trivial, trivial, trivial⟩
      exact ⟨fun _ _ => ⟨trivial, by simp [unaPlaza]⟩,
        true, ⟨trivial, by simp [unaPlaza]⟩, fun h => h.2 rfl⟩
    · intro noOmite a b _ mejora
      cases a with
      | none => exact noOmite
      | some p =>
        exfalso
        have conserva : b = some p := by
          apply Decidable.byContradiction
          intro pierde
          exact (mejora.1 p ⟨trivial, pierde⟩).2 rfl
        subst b
        obtain ⟨i, hi, pierde⟩ := mejora.2
        exact pierde hi

-- Número de escenarios favorables (sobre cuatro equiprobables) para el grupo.
-- En el segundo contexto se estipula que avisar moviliza recursos del grupo.
def supervivencia (moviliza daAviso : Bool) : Nat :=
  if moviliza && daAviso then 4 else 3

theorem supervivencia_y_deber :
    (supervivencia false false = supervivencia false true ∧
      ∀ permite : Bool → Prop, Principio (aviso true false true true true true) permite →
        ¬ permite false) ∧
    (supervivencia true false < supervivencia true true ∧
      Principio (aviso true false true false true true) (fun a => a = false)) := by
  refine ⟨⟨rfl, ?_⟩, by decide, ?_⟩
  · intro permite principio
    apply principio false true ⟨Or.inr rfl, Or.inr rfl, Or.inr rfl, Or.inr rfl⟩
    simp [Estudio06.RetiraQuejas, Pendiente, aviso]
  · simp [Principio, Via, Estudio06.RetiraQuejas, Pendiente, aviso, Bool.forall_bool]

-- Mismos hechos y libertad material de omitir. Admitir ambas elecciones
-- vulnera la premisa de auxilio. Admitir sólo el aviso es compatible con
-- esa premisa y con un régimen que carece de título para sancionar la omisión.
theorem omision_factible_y_sin_sancion :
    let e := aviso true false true true true true
    e.factible false ∧ ¬ Principio e (fun _ => True) ∧
    Principio e (fun a => a = true) ∧
    (∀ sancion : Prop, Estudio06.SancionConTitulo False sancion → ¬ sancion) := by
  refine ⟨Or.inl rfl, ?_, ?_, fun _ sinTitulo => sinTitulo⟩
  · intro principio
    exact supervivencia_y_deber.1.2 _ principio trivial
  · simp [Principio, Via, Estudio06.RetiraQuejas, Pendiente, aviso, Bool.forall_bool]

-- Régimen permisivo para el testigo sin compromiso especial: ambas opciones
-- factibles quedan permitidas. Se compara por separado la necesidad atendida.
theorem auxilio_preferible_entre_opciones_permitidas (cubierta : Bool) :
    let e := aviso true cubierta true true true true
    let permite := e.factible
    permite false ∧ permite true ∧
      (Estudio06.RetiraQuejas (Pendiente e) true false ↔ cubierta = false) ∧
      (Principio e permite ↔ cubierta = true) := by
  cases cubierta <;>
    simp [Principio, Via, Estudio06.RetiraQuejas, Pendiente, aviso, Bool.forall_bool]

-- Un daño injusto fijo y una prestación reparadora concreta para la víctima.
-- «responsable» designa al autor imputable sujeto al principio de reparación.
-- «via» recoge conocimiento, eficacia, legitimidad y ausencia de perjuicio
-- relevante o deber prevalente. «pendiente» exige que la prestación siga
-- siendo necesaria. El deber del tercero se ensaya como premisa separada.
theorem alcance_del_deber_reparador {P : Type} (responsable via : P → Prop)
    (pendiente : Prop) (extiende : Bool) (p : P) :
    (∀ debe : P → Prop,
      (∀ x, pendiente → responsable x → debe x) →
      (extiende = true → ∀ x, pendiente → via x → debe x) → debe p) ↔
    pendiente ∧ (responsable p ∨ (extiende = true ∧ via p)) := by
  constructor
  · intro h
    exact h (fun x => pendiente ∧ (responsable x ∨ (extiende = true ∧ via x)))
      (fun _ hp hr => ⟨hp, Or.inl hr⟩) (fun he _ hp hv => ⟨hp, Or.inr ⟨he, hv⟩⟩)
  · rintro ⟨hp, hr | ⟨he, hv⟩⟩ debe autor solidaridad
    · exact autor p hp hr
    · exact solidaridad he p hp hv

-- Unidades restituidas a la misma víctima por el mismo daño. El menú contiene
-- cantidades efectivamente alcanzables. El umbral puede ser una reparación parcial.
abbrev Alcanza (menu : Nat → Prop) (umbral : Nat) :=
  ∃ k, menu k ∧ umbral ≤ k

theorem nueva_via_de_reparacion (menu : Nat → Prop) (nueva umbral : Nat)
    (antes : ¬ Alcanza menu umbral) :
    Alcanza (fun k => menu k ∨ k = nueva) umbral ↔ umbral ≤ nueva := by
  constructor
  · rintro ⟨k, hk | rfl, llega⟩
    · exact (antes ⟨k, hk, llega⟩).elim
    · exact llega
  · exact fun h => ⟨nueva, Or.inr rfl, h⟩

-- Sólo varía cuánto se restituye, desde cero hasta el saldo debido.
-- «paso» es la premisa moral: en este caso una unidad adicional es mejor
-- bajo cualquier aprobación. La transitividad es una premisa comparativa.
theorem alcance_de_la_valoracion_reparadora {J : Type} (actual : J)
    (saldo menor mayor : Nat) (tope : mayor ≤ saldo) :
    (∀ mejor : J → Nat → Nat → Prop,
      (∀ j n, n < saldo → mejor j (n + 1) n) →
      (∀ j x y z, mejor j x y → mejor j y z → mejor j x z) →
      ∀ j, mejor j mayor menor) ↔ menor < mayor := by
  constructor
  · intro h
    exact h (fun _ x y => y < x) (fun _ n _ => Nat.lt_succ_self n)
      (fun _ _ _ _ h₁ h₂ => Nat.lt_trans h₂ h₁) actual
  · intro orden mejor paso trans j
    induction mayor with
    | zero => exact (Nat.not_lt_zero menor orden).elim
    | succ n ih =>
      have ultimo := paso j n tope
      rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ orden) with h | anterior
      · exact h ▸ ultimo
      · exact trans j (n + 1) n menor ultimo (ih (Nat.le_of_succ_le tope) anterior)

-- Mismos hechos y permisos, dos valoraciones independientes de la aprobación.
-- Una asigna mayor valor a devolver la unidad y la otra a conservarla.
theorem reparacion_sin_premisa_de_valor :
    let factible := fun k : Nat => k ≤ 1
    ∃ permite : Nat → Prop, ∃ valor : Bool → Bool → Nat → Nat,
      (∀ k, permite k → factible k) ∧ permite 0 ∧ permite 1 ∧
      Alcanza factible 1 ∧ (¬ ∀ k, permite k → 1 ≤ k) ∧
      (∀ juicio, valor true juicio 0 < valor true juicio 1 ∧
        valor false juicio 1 < valor false juicio 0) := by
  refine ⟨fun k => k ≤ 1, fun repara _ k => if repara then k else 1 - k,
    fun _ h => h, by decide, by decide, ⟨1, by decide, by decide⟩, ?_, ?_⟩
  · exact fun h => (by decide : ¬ 1 ≤ 0) (h 0 (by decide))
  · intro _
    exact ⟨Nat.zero_lt_one, Nat.zero_lt_one⟩

-- Un testigo sin compromiso previo. Ambas decisiones son factibles. El
-- testigo anticipa sus efectos y acierta al juzgar mejor el aviso. Fijamos
-- su decisión efectiva de omitir y variamos sólo la regla de permiso.
theorem omision_informada_con_y_sin_deber :
    let e := aviso true false true true true true
    let preve := fun a : Bool => a
    let juzgaMejor := fun a b : Bool => a && !b
    let permite := fun (exigeAviso a : Bool) => exigeAviso = false ∨ a = true
    let elegida := false
    (∀ a, Via e a ∧ (preve a = true ↔ e.cubre a ())) ∧
      (∀ a b, juzgaMejor a b = true ↔ e.cubre a () ∧ ¬ e.cubre b ()) ∧
      juzgaMejor true elegida = true ∧ ¬ e.cubre elegida () ∧
      (∀ exige, permite exige true ∧ (permite exige elegida ↔ exige = false)) := by
  dsimp [Via, aviso]
  decide

-- Aun con previsión exacta, exigir toda reparación factible por separado
-- dejaría sin plan permitido al testigo que sólo puede atender a una víctima.
theorem toda_reparacion_factible_puede_ser_incompatible :
    let preve := fun (a : Option Bool) p => a = some p
    (∀ a p, preve a p ↔ unaPlaza.cubre a p) ∧
      ∀ permite : Option Bool → Prop, (∃ a, permite a) →
        ∃ a p, permite a ∧ ¬ preve a p ∧ preve (some p) p ∧ Via unaPlaza (some p) := by
  refine ⟨fun _ _ => Iff.rfl, ?_⟩
  rintro permite ⟨a, ha⟩
  obtain ⟨p, omitida⟩ : ∃ p : Bool, a ≠ some p := by
    cases a with
    | none => exact ⟨false, by decide⟩
    | some q => exact ⟨!q, by cases q <;> decide⟩
  exact ⟨a, p, ha, omitida, rfl, trivial, trivial, trivial, trivial⟩

-- Un testigo sintiente fijo. «caso v» recoge una injusticia pendiente y un
-- aviso conocido, eficaz, legítimo, sin perjuicio relevante y que sólo él
-- puede dar a tiempo. «debe v» es deberle ese aviso a v.
-- Se ensaya qué consigue una regla limitada a víctimas de su especie.
theorem alcance_de_la_solidaridad_entre_especies {P E : Type} (especie : P → E)
    (testigo : P) (sintiente caso : P → Prop) :
    (∀ debe : P → Prop,
      (∀ v, caso v → sintiente v → especie v = especie testigo → debe v) →
      ∀ v, caso v → sintiente v → debe v) ↔
    ∀ v, caso v → sintiente v → especie v = especie testigo := by
  constructor
  · intro extiende
    exact extiende (fun v => especie v = especie testigo) (fun _ _ _ h => h)
  · intro misma debe principio v hc hs
    exact principio v hc hs (misma v hc hs)

-- Un agente ha dejado un obstáculo en un paso compartido. Aún no hay lesión.
-- Retirarlo evita la exposición. Avisar sólo la evita si llega a tiempo y
-- la persona puede esquivarlo. Los tres planes son materialmente factibles.
inductive PlanPreventivo where
  | omitir | avisar | retirar
  deriving DecidableEq

def evitaExposicion (avisoEficaz : Bool) : PlanPreventivo → Bool
  | .omitir => false
  | .avisar => avisoEficaz
  | .retirar => true

-- Premisa normativa local: en las condiciones del caso, un plan permitido
-- debe neutralizar el riesgo propio, conocido, relevante y evitable. No se
-- impone un medio concreto ni se presume que informar siempre sea suficiente.
theorem alcance_de_la_prevencion (avisoEficaz : Bool) (a : PlanPreventivo) :
    (∀ permite : PlanPreventivo → Prop,
      (∀ p, permite p → evitaExposicion avisoEficaz p = true) → ¬ permite a) ↔
      a = .omitir ∨ (a = .avisar ∧ avisoEficaz = false) := by
  constructor
  · intro h
    have excluido := h (fun p => evitaExposicion avisoEficaz p = true)
      (fun _ hp => hp)
    cases a <;> cases avisoEficaz <;> simp_all [evitaExposicion]
  · rintro (rfl | ⟨rfl, rfl⟩) permite regla hp <;> exact Bool.noConfusion (regla _ hp)

-- Se concede fuerza comparativa al bien sólo a igualdad de las demás razones.
-- El permiso se fija aparte. Se examina si esa sola premisa garantiza que
-- alguna alternativa permitida supera al plan considerado.
theorem alcance_de_una_razon_favorable {A R : Type} (permite : A → Prop)
    (realiza : A → Bool) (otrasRazones : A → R) (plan : A) :
    (∀ supera : A → A → Prop,
      (∀ a b, realiza a = true → realiza b = false →
        otrasRazones a = otrasRazones b → supera a b) →
      ∃ a, permite a ∧ supera a plan) ↔
    ∃ a, permite a ∧ realiza a = true ∧ realiza plan = false ∧
      otrasRazones a = otrasRazones plan := by
  constructor
  · intro garantiza
    exact garantiza (fun a b => realiza a = true ∧ realiza b = false ∧
      otrasRazones a = otrasRazones b) (fun _ _ ha hb iguales => ⟨ha, hb, iguales⟩)
  · rintro ⟨a, permiso, cumple, omite, iguales⟩ supera prioridad
    exact ⟨a, permiso, prioridad a plan cumple omite iguales⟩

-- Un solo agravio personal ya ocurrido. «respuesta» es la decisión libre
-- de la víctima. El contexto puede incluir disculpas, restitución y el
-- parecer de terceros. Se ensayan por separado la eficacia del sí y el
-- respeto al no. Una comunicación autorizada puede transmitir la decisión.
theorem decision_personal_de_perdonar {C : Type} (actual : C)
    (reconoce : C → Bool → Prop)
    (eficacia : ∀ c, reconoce c true) (reserva : ∀ c, ¬ reconoce c false) :
    (∀ c respuesta, reconoce c respuesta ↔ respuesta = true) ∧
      ¬ ∃ porContexto : C → Prop, ∀ c respuesta, reconoce c respuesta ↔ porContexto c := by
  constructor
  · intro c respuesta
    cases respuesta <;> simp [eficacia, reserva]
  · rintro ⟨criterio, coincide⟩
    exact reserva actual ((coincide actual false).2 ((coincide actual true).1 (eficacia actual)))

-- Dos respuestas posteriores a la misma omisión: conceder o reservar el
-- perdón. En un régimen ambas se permiten; en otro sólo se permite concederlo.
-- La regla previa del aviso permanece fija y admite al menos un plan.
theorem deber_de_aviso_no_fija_deber_de_perdonar :
    let e := aviso true false true true true true
    ∃ permiteAntes : Bool → Prop, Principio e permiteAntes ∧ permiteAntes true ∧
      ∀ exigePerdon : Bool, ∃ permiteDespues : Bool → Prop,
        ¬ permiteAntes false ∧ permiteDespues true ∧
        (permiteDespues false ↔ exigePerdon = false) := by
  refine ⟨fun a => a = true, omision_factible_y_sin_sancion.2.2.1, rfl, ?_⟩
  exact fun exige => ⟨fun r => r = true ∨ exige = false, Bool.noConfusion,
    Or.inl rfl, ⟨fun h => h.resolve_left Bool.noConfusion, Or.inr⟩⟩

-- Cada caso es una respuesta libre. Se ensaya como única premisa de mérito
-- que el perdón generoso es virtuoso. Otros motivos pueden tener mérito.
theorem cuando_el_perdon_basta_para_inferir_virtud {C : Type}
    (perdona generoso : C → Prop) :
    (∀ virtuoso : C → Prop, (∀ c, perdona c → generoso c → virtuoso c) →
      ∀ c, perdona c → virtuoso c) ↔ ∀ c, perdona c → generoso c := by
  constructor
  · intro h
    exact h generoso (fun _ _ hg => hg)
  · intro todos virtuoso regla c hp
    exact regla c hp (todos c hp)

-- Modelo hipotético de preferencia estricta, en una escala de Ana. «retorno»
-- es la ventaja que ella espera de avisar frente a callar, venga de quien
-- venga. «porBruno» es el peso que da al efecto sobre él; «otro» recoge
-- motivos restantes, como evitar un remordimiento. No son méritos objetivos.
def prefiereAvisar (coste porBruno otro retorno : Int) : Prop :=
  coste < porBruno + otro + retorno

theorem cuando_el_retorno_inclina_la_eleccion (coste porBruno otro retorno : Int) :
    (prefiereAvisar coste porBruno otro retorno ∧ ¬ prefiereAvisar coste porBruno otro 0) ↔
      porBruno + otro ≤ coste ∧ coste < porBruno + otro + retorno := by
  unfold prefiereAvisar
  omega

-- Dos perfiles reaccionan igual ante *cualquier* expectativa, incluso cero.
-- Uno atribuye peso a Bruno; el otro obtiene el mismo peso de otro motivo.
theorem la_respuesta_al_retorno_no_identifica_el_motivo (coste peso : Int)
    (positivo : 0 < peso) (suficiente : coste < peso) :
    peso ≠ 0 ∧ prefiereAvisar coste peso 0 0 ∧ prefiereAvisar coste 0 peso 0 ∧
      ∀ retorno, prefiereAvisar coste peso 0 retorno ↔ prefiereAvisar coste 0 peso retorno := by
  simp [prefiereAvisar, suficiente, Int.ne_of_gt positivo]

-- Ana juzga que Bruno merece el aviso y mantiene ese juicio sin retorno.
-- Se fija también toda su pauta de preferencia. Dos regímenes permiten el
-- aviso y sólo discrepan sobre el silencio. Se comprueba cuál satisface el
-- principio de auxilio en el caso del aviso único y eficaz.
theorem juicio_sin_retorno_y_deber_de_aviso :
    let e := aviso true false true true true true
    ∃ mereceSegunAna : Int → Prop,
      (∀ retorno, mereceSegunAna retorno) ∧
      (∀ retorno, prefiereAvisar 1 1 0 retorno ↔ 0 < retorno) ∧
      ∀ exige : Bool, ∃ permite : Bool → Prop,
        permite true ∧ (permite false ↔ exige = false) ∧
        (Principio e permite ↔ exige = true) := by
  refine ⟨fun _ => True, fun _ => trivial, ?_, ?_⟩
  · intro retorno
    unfold prefiereAvisar
    omega
  · intro exige
    cases exige with
    | false =>
      exact ⟨fun _ => True, trivial, Iff.intro (fun _ => rfl) (fun _ => trivial),
        ⟨fun h => (omision_factible_y_sin_sancion.2.1 h).elim, Bool.noConfusion⟩⟩
    | true =>
      exact ⟨fun a => a = true, rfl, ⟨Bool.noConfusion, Bool.noConfusion⟩,
        ⟨fun _ => rfl, fun _ => omision_factible_y_sin_sancion.2.2.1⟩⟩

end Estudio07.Auxilio
