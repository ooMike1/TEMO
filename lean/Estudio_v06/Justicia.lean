import Estudio_v04
import Estudio_v05

namespace Estudio06

abbrev NoDominada {A : Type} (f j : A → Prop) (mejor : A → A → Prop) (c : A) :=
  Estudio05.Admissible f j c ∧ ∀ a, Estudio05.Admissible f j a → ¬ mejor a c

theorem frontera_del_intercambio (c : Bool) :
    NoDominada (fun _ => True) (fun _ => True)
      (fun a b => Estudio05.Better (Estudio05.tradeoff a) (Estudio05.tradeoff b)) c := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro a _
  cases a <;> cases c
  · exact Estudio05.better_irrefl _
  · exact Estudio05.tradeoff_incomparable.2
  · exact Estudio05.tradeoff_incomparable.1
  · exact Estudio05.better_irrefl _

-- Ninguna alternativa del intercambio es al menos tan buena como todas.
theorem intercambio_sin_mayor :
    ¬ ∃ c : Bool, ∀ a : Bool, Estudio05.WeakBetter (Estudio05.tradeoff c) (Estudio05.tradeoff a) := by
  unfold Estudio05.WeakBetter
  decide

-- Un menú infinito puede contener acciones admisibles y carecer de maximal.
theorem progreso_sin_maximal :
    ¬ ∃ c : Nat, NoDominada (fun _ => True) (fun _ => True) (fun a b => b < a) c := by
  rintro ⟨c, hc⟩
  exact hc.2 (c+1) ⟨trivial, trivial⟩ (Nat.lt_succ_self c)

-- Dos pacientes distintos, una misma unidad comparable, una vez por persona.
def cargas (imponer : Bool) : Nat × Nat := if imponer then (0, 1) else (3, 0)
def sumaCargas (a : Bool) := (cargas a).1 + (cargas a).2
abbrev RespetaRechazo (imponer : Bool) := imponer = false

theorem necesidad_y_veto :
    sumaCargas true < sumaCargas false ∧
    (cargas true).2 > (cargas false).2 ∧ ¬ RespetaRechazo true ∧
    (∀ a : Bool, ¬ Estudio05.Admissible (fun x => x = true) RespetaRechazo a) ∧
    Estudio05.needyDenied.need ∧ Estudio05.needyDenied.benefit ∧
    ¬ Estudio05.needyDenied.permission := by
  unfold Estudio05.Admissible Estudio05.needyDenied
  decide

-- Autorización presente de un acuerdo revisable, en el alcance de ese acuerdo.
-- Una autorización contractual es sólo una de las posibles bases.
abbrev Vigente (c : Estudio.Consent) (retirado terceros : Prop) :=
  Estudio.Valid c ∧ ¬ retirado ∧ terceros

theorem limites_del_acuerdo (c : Estudio.Consent) (r t : Prop) :
    (r → ¬ Vigente c r t) ∧ (¬ t → ¬ Vigente c r t) := by
  exact ⟨fun hr h => h.2.1 hr, fun ht h => ht h.2.2⟩

-- Un deber dirigido contra la intervención arbitraria. Esta obligación vincula
-- sujeto y destinatario; no otorga por sí misma poder de ejecución.
abbrev PretensionNegativa {P : Type} (abstenerse : P → P → Prop)
    (titular obligado : P) := abstenerse obligado titular

structure Regimen (P : Type) where
  abstencion : P → P → Prop        -- obligado, titular
  debeAyudar : P → P → Prop
  permisoAyudar : P → P → Prop     -- agente, destinatario
  permisoCompeler : P → P → Prop

def asistenciaLibre : Regimen Bool where
  abstencion := fun a b => a ≠ b
  debeAyudar := fun _ _ => False
  permisoAyudar := fun _ _ => True
  permisoCompeler := fun _ _ => False

theorem deber_dirigido_sin_fuerza :
    PretensionNegativa asistenciaLibre.abstencion false true ∧
    ¬ asistenciaLibre.permisoCompeler false true ∧
    asistenciaLibre.permisoAyudar true false ∧ ¬ asistenciaLibre.debeAyudar true false := by
  unfold asistenciaLibre
  decide

-- Para un agente y una persona afectada, fijados. Consentir significa autorizar
-- válidamente esta intervención concreta. La protección inicial es precontractual.
abbrev NoAgresion {A : Type} (invade bloquea consiente titulo permite : A → Prop) :=
  ∀ a, permite a → (invade a ∨ bloquea a) → ¬ consiente a → titulo a

-- La aplicación de N3 exige explicitar qué interferencias cuentan como imposición.
theorem no_agresion_desde_n3 {A : Type} (s : A → Estudio05.Situation)
    (invade bloquea consiente : A → Prop) (n3 : ∀ a, Estudio05.NoArbitraryImposition (s a))
    (alcance : ∀ a, (invade a ∨ bloquea a) → ¬ consiente a → (s a).imposes) :
    NoAgresion invade bloquea consiente (fun a => (s a).independentGround)
      (fun a => (s a).permission) :=
  fun a permiso intervencion sinConsentimiento =>
    n3 a permiso (alcance a intervencion sinConsentimiento)

-- Si el único título invocado es la defensa, se somete por separado a N5.
theorem defensa_sujeta_a_n5 {A : Type} {invade bloquea consiente titulo permite : A → Prop}
    {a : A} (n3 : NoAgresion invade bloquea consiente titulo permite)
    (intervencion : invade a ∨ bloquea a) (sinConsentimiento : ¬ consiente a)
    (x : Estudio.Intervention) (soloDefensa : titulo a → Estudio.DefensivePermission x)
    (fallaN5 : ¬ Estudio.DefensivePermission x) : ¬ permite a :=
  fun permiso => fallaN5 (soloDefensa (n3 a permiso intervencion sinConsentimiento))

inductive CasoPozo where | empujar | impedirSalida | omitirAviso
  deriving DecidableEq

-- Caso sin consentimiento ni título. El tercero que omite no causó la caída
-- ni impide la salida. La equivalencia caracteriza TODOS los permisos compatibles.
theorem permisos_del_pozo (permite : CasoPozo → Prop) :
    NoAgresion (fun a => a = .empujar) (fun a => a = .impedirSalida)
      (fun _ => False) (fun _ => False) permite ↔
      ¬ permite .empujar ∧ ¬ permite .impedirSalida := by
  constructor
  · intro h
    exact ⟨fun p => h _ p (Or.inl rfl) id, fun p => h _ p (Or.inr rfl) id⟩
  · intro h a p intervencion _
    rcases intervencion with rfl | rfl
    · exact h.1 p
    · exact h.2 p

-- Propuesta adicional a N3. Se fija un testigo y una oportunidad concreta de
-- auxilio. «omitir» significa pasar de largo sin prestar ni procurar ayuda.
abbrev AuxilioRestaurador (agresionConocida viaFactible respetaVictima
    costeProporcionado sinConflictoPrevalente omitirPermitido : Prop) :=
  agresionConocida → viaFactible → respetaVictima → costeProporcionado →
    sinConflictoPrevalente → ¬ omitirPermitido

-- Ante una agresión, si concurren las condiciones, se excluye también la
-- tercera omisión. Ante un accidente el nuevo principio deja la cuestión abierta.
theorem auxilio_en_el_pozo (agresionConocida : Prop) (p : CasoPozo → Prop) :
    (NoAgresion (fun a => a = .empujar) (fun a => a = .impedirSalida)
       (fun _ => False) (fun _ => False) p ∧
     AuxilioRestaurador agresionConocida True True True True (p .omitirAviso)) ↔
    (¬ p .empujar ∧ ¬ p .impedirSalida ∧ (agresionConocida → ¬ p .omitirAviso)) := by
  constructor
  · intro ⟨n3, auxilio⟩
    obtain ⟨he, hs⟩ := (permisos_del_pozo p).mp n3
    exact ⟨he, hs, fun h => auxilio h trivial trivial trivial trivial⟩
  · intro ⟨he, hs, ha⟩
    exact ⟨(permisos_del_pozo p).mpr ⟨he, hs⟩, fun h _ _ _ _ => ha h⟩

-- Sanción material al testigo por la omisión. Un título para juzgar este caso
-- es condición necesaria. No se presupone que una deuda otorgue ese título.
abbrev SancionConTitulo (titulo sancionPermitida : Prop) := sancionPermitida → titulo

theorem omision_sin_potestad {omitir titulo sancion : Prop}
    (auxilio : AuxilioRestaurador True True True True True omitir)
    (regla : SancionConTitulo titulo sancion) (sinTitulo : ¬ titulo) :
    ¬ omitir ∧ ¬ sancion :=
  ⟨auxilio trivial trivial trivial trivial trivial, fun hs => sinTitulo (regla hs)⟩

-- Con título y la misma obligación moral, ambas políticas de sanción son
-- compatibles con estas premisas mínimas. Ninguna queda justificada por ello.
theorem titulo_no_decide_sancion :
    AuxilioRestaurador True True True True True False ∧
    SancionConTitulo True False ∧ SancionConTitulo True True :=
  ⟨fun _ _ _ _ _ h => h, fun _ => trivial, fun _ => trivial⟩

inductive OrigenNecesidad where | accidente | agresion

-- Cada caso fija un testigo, una persona necesitada y una vía concreta de ayuda.
structure CasoSolidario where
  origen : OrigenNecesidad
  vinculoPrevio : Bool
  puedeCorresponder : Bool
  necesidadGraveLimitaAutonomia : Prop
  ayudaFactibleYApta : Prop
  medioLegitimo : Prop
  costeProporcionado : Prop

abbrev OportunidadSolidaria (c : CasoSolidario) :=
  c.necesidadGraveLimitaAutonomia ∧ c.ayudaFactibleYApta ∧
  c.medioLegitimo ∧ c.costeProporcionado

-- Premisa normativa candidata. La razón para ayudar es un predicado independiente.
abbrev Solidaridad (razon : CasoSolidario → Prop) :=
  ∀ c, OportunidadSolidaria c → razon c

def avisoEnElPozo (o : OrigenNecesidad) (vinculo reciprocidad : Bool) : CasoSolidario where
  origen := o
  vinculoPrevio := vinculo
  puedeCorresponder := reciprocidad
  necesidadGraveLimitaAutonomia := True
  ayudaFactibleYApta := True
  medioLegitimo := True
  costeProporcionado := True

theorem razon_en_ambos_origenes {razon : CasoSolidario → Prop} (h : Solidaridad razon)
    (o : OrigenNecesidad) (vinculo reciprocidad : Bool) :
    razon (avisoEnElPozo o vinculo reciprocidad) :=
  h _ ⟨trivial, trivial, trivial, trivial⟩

theorem reciprocidad_no_es_requisito :
    ¬ Solidaridad (fun c => c.puedeCorresponder = true) := by
  intro h
  exact Bool.noConfusion (razon_en_ambos_origenes h .accidente false false)

-- Dos interpretaciones coinciden en todas las razones solidarias y difieren
-- en si es moralmente obligatorio auxiliar al desconocido del accidente.
-- «debe» se refiere a prestar O procurar ayuda, sin imponer una modalidad única.
theorem razon_no_fija_deber (debeEnElCaso : Prop) :
    ∃ razon debe : CasoSolidario → Prop, Solidaridad razon ∧
      razon (avisoEnElPozo .accidente false false) ∧
      (debe (avisoEnElPozo .accidente false false) ↔ debeEnElCaso) := by
  refine ⟨OportunidadSolidaria, fun c => OportunidadSolidaria c ∧ debeEnElCaso,
    fun _ h => h, ?_, ?_⟩
  · exact ⟨trivial, trivial, trivial, trivial⟩
  · exact ⟨fun h => h.2, fun h => ⟨⟨trivial, trivial, trivial, trivial⟩, h⟩⟩

-- Umbral candidato para un aviso concreto. Su fuerza normativa es una premisa.
theorem aviso_obligatorio_sin_potestad {razon : CasoSolidario → Prop}
    {c : CasoSolidario} {avisoMinimo sinConflicto omitir titulo sancion : Prop}
    (solidaria : Solidaridad razon) (ocasion : OportunidadSolidaria c)
    (umbral : razon c → avisoMinimo → sinConflicto → ¬ omitir)
    (minimo : avisoMinimo) (libre : sinConflicto)
    (regla : SancionConTitulo titulo sancion) (sinTitulo : ¬ titulo) :
    ¬ omitir ∧ ¬ sancion :=
  ⟨umbral (solidaria c ocasion) minimo libre, fun hs => sinTitulo (regla hs)⟩

end Estudio06
