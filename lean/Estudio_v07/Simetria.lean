import Mathlib.Logic.Equiv.Basic
import Estudio_v04

namespace Estudio07

-- Hechos de un caso, elegidos ANTES de suministrar el evaluador moral.
structure Rasgos where
  consentimiento : Bool
  vulnerabilidad : Nat
  necesidad : Nat
  deriving DecidableEq

structure Situacion (V : Type) where
  persona : V → Rasgos
  causa : V → V → Bool
  compromiso : V → V → Bool
  vinculo : V → V → Bool

structure Accion (V : Type) where
  agente : V
  paciente : V
  intencionDeAliviar : Bool
  dano : V → Nat

def renombrarS {V : Type} (π : Equiv.Perm V) (s : Situacion V) : Situacion V :=
  ⟨fun i => s.persona (π.symm i), fun i j => s.causa (π.symm i) (π.symm j),
   fun i j => s.compromiso (π.symm i) (π.symm j), fun i j => s.vinculo (π.symm i) (π.symm j)⟩

def renombrarA {V : Type} (π : Equiv.Perm V) (a : Accion V) : Accion V :=
  ⟨π a.agente, π a.paciente, a.intencionDeAliviar, fun i => a.dano (π.symm i)⟩

theorem renombrados_componen {V : Type} (π σ : Equiv.Perm V) (s : Situacion V) (a : Accion V) :
    renombrarS σ (renombrarS π s) = renombrarS (π.trans σ) s ∧
    renombrarA σ (renombrarA π a) = renombrarA (π.trans σ) a := ⟨rfl, rfl⟩

abbrev Anonima {V R : Type} (m : Situacion V → Accion V → R) :=
  ∀ π s a, m (renombrarS π s) (renombrarA π a) = m s a

structure Ficha where
  afectado : Rasgos
  causo : Bool
  seObligo : Bool
  relacion : Bool
  intencion : Bool
  danoAlPaciente : Nat
  deriving DecidableEq

def ficha {V : Type} (s : Situacion V) (a : Accion V) : Ficha :=
  ⟨s.persona a.paciente, s.causa a.agente a.paciente, s.compromiso a.agente a.paciente,
    s.vinculo a.agente a.paciente, a.intencionDeAliviar, a.dano a.paciente⟩

theorem evaluacion_por_ficha {V R : Type} (f : Ficha → R) :
    Anonima (fun (s : Situacion V) a => f (ficha s a)) := by
  intro π s a
  simp [ficha, renombrarS, renombrarA]

-- Si permutar tampoco altera la situación, las dos acciones son comparables
-- dentro del MISMO mundo. Un vínculo asimétrico puede impedir esa identificación.
theorem igualdad_en_el_mismo_mundo {V R : Type} {m : Situacion V → Accion V → R}
    (h : Anonima m) (π : Equiv.Perm V) (s : Situacion V) (a : Accion V)
    (automorfismo : renombrarS π s = s) : m s (renombrarA π a) = m s a := by
  simpa only [automorfismo] using h π s a

-- Caracterización en una órbita: basta una distinción de etiquetas para violar
-- la invariancia. La inexistencia de testigo implica igualdad decidible.
abbrev Arbitraria {V R : Type} (m : Situacion V → Accion V → R) :=
  ∃ π s a, m (renombrarS π s) (renombrarA π a) ≠ m s a

theorem anonimato_iff_sin_arbitrariedad {V R : Type} [DecidableEq R]
    (m : Situacion V → Accion V → R) : Anonima m ↔ ¬ Arbitraria m := by
  constructor
  · rintro h ⟨π, s, a, hn⟩
    exact hn (h π s a)
  · intro h π s a
    by_cases igual : m (renombrarS π s) (renombrarA π a) = m s a
    · exact igual
    · exact False.elim (h ⟨π, s, a, igual⟩)

def iguales : Situacion Bool :=
  ⟨fun _ => ⟨false, 1, 1⟩, fun _ _ => false, fun _ _ => false, fun _ _ => false⟩
def acto (p : Bool) (d : Nat) : Accion Bool := ⟨false, p, false, fun _ => d⟩
def privilegio (_ : Situacion Bool) (a : Accion Bool) := a.paciente
def premioNombre (p : Bool) : Nat := if p then 1 else 0

theorem nombre_arbitrario_y_optimo :
    Arbitraria privilegio ∧ ∀ p : Bool, premioNombre p ≤ premioNombre true := by
  constructor
  · exact ⟨Equiv.swap false true, iguales, acto false 0, by decide⟩
  · decide

-- Igualdad de roles es una relación invariante ante renombrados simultáneos,
-- aunque se privilegie sistemáticamente al decisor frente a otros pacientes.
theorem egoismo_anonimo {V : Type} :
    Anonima (fun (_ : Situacion V) (a : Accion V) => a.agente = a.paciente) := by
  intro π s a
  apply propext
  exact π.injective.eq_iff

abbrev celebraDano {V : Type} (_ : Situacion V) (a : Accion V) := ∀ i, 0 < a.dano i
theorem crueldad_anonima {V : Type} : Anonima (@celebraDano V) := by
  intro π s a
  apply propext
  constructor
  · intro h i
    simpa [renombrarA] using h (π i)
  · intro h i
    exact h (π.symm i)

theorem dano_general_preferido :
    celebraDano iguales (acto false 2) ∧ ¬ celebraDano iguales (acto false 0) := by decide

-- La clausura mínima de varios casos de referencia es exactamente la unión
-- de sus clases descriptivas. Una razón para otro caso necesita una nueva base
-- o una conexión adicional entre perfiles.
theorem alcance_exacto_de_las_anclas {C P : Type} (perfil : C → P) (ancla : C → Prop) (c : C) :
    (∀ r : C → Prop, Estudio.Invariant perfil r → (∀ a, ancla a → r a) → r c) ↔
      ∃ a, ancla a ∧ perfil a = perfil c := by
  constructor
  · intro h
    apply h (fun x => ∃ a, ancla a ∧ perfil a = perfil x)
    · intro x y he
      simp only [he]
    · exact fun a ha => ⟨a, ha, rfl⟩
  · rintro ⟨a, ha, he⟩ r inv incluye
    exact (inv a c he).mp (incluye a ha)

-- R i j significa que i tiene alguna razón para aliviar el sufrimiento de j.
-- Todos sufren en condiciones idénticas. Las únicas relaciones obligadas
-- por autoatribución y anonimato son exactamente las de la diagonal.
theorem limite_del_interes_propio {V : Type} (i j : V) :
    (∀ r : V → V → Prop,
      (∀ (π : Equiv.Perm V) x y, r (π x) (π y) ↔ r x y) →
      (∀ x, r x x) → r i j) ↔ i = j := by
  constructor
  · intro h
    exact h Eq (fun π _ _ => π.injective.eq_iff) (fun _ => rfl)
  · rintro rfl r _ propia
    exact propia i

-- Idealización extrema de acceso a la verdad y cierre inferencial. El agente
-- conoce incluso la arbitrariedad de su regla y puede maximizar el premio al nombre.
theorem lucidez_sin_imparcialidad :
    ∃ cree : Prop → Prop, (∀ p, cree p ↔ p) ∧
      (∀ p q : Prop, (p → q) → cree p → cree q) ∧
      cree (Arbitraria privilegio) ∧ (∀ p, premioNombre p ≤ premioNombre true) ∧
      ¬ Anonima privilegio := by
  obtain ⟨arbitraria, mejor⟩ := nombre_arbitrario_y_optimo
  exact ⟨id, fun _ => Iff.rfl, fun _ _ h => h, arbitraria, mejor,
    fun anonima => (anonimato_iff_sin_arbitrariedad privilegio).mp anonima arbitraria⟩

-- Cada persona ha elegido explícitamente el alcance de su propia nota.
-- true = publicarla, false = reservarla. En la lectura literal, quien actúa
-- aplica a la nota ajena el trato elegido para la suya. Cualquier pareja de
-- personas distintas puede intercambiar los papeles para el mismo uso.
theorem regla_de_oro_literal_y_reserva {P : Type} (elige : P → Bool) :
    (∀ a b, a ≠ b → elige a = true → elige b = true) ↔
    ∀ a b, elige a = elige b := by
  constructor
  · intro respeta a b
    by_cases iguales : a = b
    · exact congrArg elige iguales
    · cases ha : elige a <;> cases hb : elige b
      · rfl
      · exact (Bool.noConfusion (ha.symm.trans (respeta b a (Ne.symm iguales) hb)))
      · exact (Bool.noConfusion (hb.symm.trans (respeta a b iguales ha)))
      · rfl
  · intro uniforme a b _ publica
    exact (uniforme b a).trans publica

-- Historia compatible h y posible benefactor p. El principio, local y
-- normativo, concede una razón para la gratitud hacia quien sí contribuyó.
-- Se pregunta si los datos permiten atribuirla a una misma persona.
theorem atribucion_de_gratitud {H P : Type} (contribuyo : H → P → Prop) :
    (∀ razon : H → P → Prop, (∀ h p, contribuyo h p → razon h p) →
      ∃ p, ∀ h, razon h p) ↔ ∃ p, ∀ h, contribuyo h p := by
  constructor
  · intro garantiza
    exact garantiza contribuyo (fun _ _ hecho => hecho)
  · rintro ⟨p, consta⟩ razon reconoce
    exact ⟨p, fun h => reconoce h p (consta h)⟩

theorem benefactor_sin_identificar :
    let contribuyo := fun historia persona : Bool => persona = historia
    (∀ razon : Bool → Bool → Prop, (∀ h p, contribuyo h p → razon h p) →
      ∀ h, ∃ p, razon h p) ∧
    ¬ (∀ razon : Bool → Bool → Prop, (∀ h p, contribuyo h p → razon h p) →
      ∃ p, ∀ h, razon h p) := by
  refine ⟨fun razon reconoce h => ⟨h, reconoce h h rfl⟩, ?_⟩
  intro garantiza
  obtain ⟨p, atribuido⟩ := (atribucion_de_gratitud _).mp garantiza
  exact Bool.noConfusion ((atribuido false).symm.trans (atribuido true))

-- «recibido b» significa que b contribuyó a preservar mi autonomía.
-- Se ensaya una razón práctica para corresponder: hacia el benefactor o,
-- por una premisa adicional, hacia otra persona en una ocasión pertinente.
theorem alcance_de_corresponder_a_desconocidos {P : Type} (recibido ocasion : P → Prop)
    (extiende : Bool) (p : P) :
    (∀ razon : P → Prop, (∀ b, recibido b → razon b) →
      (extiende = true → (∃ b, recibido b) → ∀ x, ocasion x → razon x) → razon p) ↔
    recibido p ∨ (extiende = true ∧ (∃ b, recibido b) ∧ ocasion p) := by
  constructor
  · intro h
    exact h (fun x => recibido x ∨ (extiende = true ∧ (∃ b, recibido b) ∧ ocasion x))
      (fun _ hb => Or.inl hb) (fun si beneficio _ oportunidad => Or.inr ⟨si, beneficio, oportunidad⟩)
  · rintro (benefactor | ⟨si, beneficio, oportunidad⟩) razon directa extiendeRazon
    · exact directa p benefactor
    · exact extiendeRazon si beneficio p oportunidad

-- Un caso identifica quién debe actuar y de quién es la decisión. Los
-- «propios» son casos de partida donde se concede que me debían respeto.
-- El perfil omite identidades e historiales de favores cuando se juzgan
-- irrelevantes. La solidaridad constituye una premisa opcional distinta.
inductive DeberAnteOtraPersona where
  | respetar | auxiliar

theorem respeto_reciproco_y_auxilio {C F : Type} (perfil : C → F)
    (propio viaSolidaria : C → Prop) (extiende : Bool) (c : C) (acto : DeberAnteOtraPersona) :
    (∀ debe : DeberAnteOtraPersona → C → Prop,
      Estudio.Invariant perfil (debe .respetar) →
      (∀ x, propio x → debe .respetar x) →
      (extiende = true → ∀ x, viaSolidaria x → debe .auxiliar x) → debe acto c) ↔
    match acto with
    | .respetar => ∃ x, propio x ∧ perfil x = perfil c
    | .auxiliar => extiende = true ∧ viaSolidaria c := by
  cases acto with
  | respetar =>
    apply Iff.trans _ (alcance_exacto_de_las_anclas perfil propio c)
    constructor
    · intro h r inv base
      let d : DeberAnteOtraPersona → C → Prop
        | .respetar => r
        | .auxiliar => fun _ => True
      exact h d inv base (fun _ _ _ => trivial)
    · intro h debe inv base _
      exact h (debe .respetar) inv base
  | auxiliar =>
    constructor
    · intro h
      let minimo : DeberAnteOtraPersona → C → Prop
        | .respetar => fun _ => True
        | .auxiliar => fun x => extiende = true ∧ viaSolidaria x
      exact h minimo (fun _ _ _ => Iff.rfl) (fun _ _ => trivial)
        (fun activa _ via => ⟨activa, via⟩)
    · rintro ⟨activa, via⟩ debe _ _ solidaridad
      exact solidaridad activa c via

-- Una sala sin emergencia. true significa salir. Los cuatro datos son
-- hechos del mecanismo: traslado impuesto, salida bloqueada, medios propios
-- y apoyo disponible si la persona elige salir. La ayuda no fuerza la salida.
def salidaEfectiva (traslado bloqueo medios apoyo eligeSalir : Bool) : Bool :=
  traslado || (eligeSalir && !bloqueo && (medios || apoyo))

theorem condiciones_para_salir_o_quedarse (traslado bloqueo medios apoyo : Bool) :
    (∀ elige, salidaEfectiva traslado bloqueo medios apoyo elige = elige) ↔
    traslado = false ∧ bloqueo = false ∧ (medios = false → apoyo = true) := by
  cases traslado <;> cases bloqueo <;> cases medios <;> cases apoyo <;> decide

-- Con libre paso y sin traslados impuestos, se comparan dos políticas:
-- ayudar sólo a quien ya contribuyó y garantizar apoyo a quien lo necesita.
-- «contribuyo» registra una conducta pasada, no una emoción de gratitud.
theorem limite_del_auxilio_por_favores {P : Type} (medios contribuyo : P → Bool) :
    ((∀ p elige, salidaEfectiva false false (medios p) (contribuyo p) elige = elige) ↔
      ∀ p, medios p = false → contribuyo p = true) ∧
    (∀ p elige, salidaEfectiva false false (medios p) (!(medios p)) elige = elige) := by
  constructor
  · constructor
    · intro libre p
      exact ((condiciones_para_salir_o_quedarse _ _ _ _).mp (libre p)).2.2
    · intro cubre p
      exact (condiciones_para_salir_o_quedarse _ _ _ _).mpr ⟨rfl, rfl, cubre p⟩
  · intro p
    exact (condiciones_para_salir_o_quedarse _ _ _ _).mpr ⟨rfl, rfl, fun h => by rw [h]; rfl⟩

-- «juicio» es la regla que Ana sostiene, no un título de propiedad probado.
-- Primero reclama por su jarra. Después, Bruno ocupa el papel del preparador.
-- El perfil recoge por hipótesis todas las circunstancias pertinentes a la
-- razón invocada, como el acceso a otra agua y el alcance de la exclusión.
theorem alcance_de_la_razon_invocada_por_ana {C F : Type} (perfil : C → F)
    (primero despues : C) :
    (∀ juicio : C → Prop, Estudio.Invariant perfil juicio → juicio primero → juicio despues) ↔
      perfil primero = perfil despues := by
  constructor
  · intro transfiere
    exact transfiere (fun c => perfil primero = perfil c)
      (fun _ _ iguales => ⟨fun h => h.trans iguales, fun h => h.trans iguales.symm⟩) rfl
  · intro iguales juicio invariante primera
    exact (invariante primero despues iguales).mp primera

-- Se distinguen tres razones que Bruno podría invocar tras la segunda escena.
-- «toma» indica que Ana se llevó su porción sin permiso, «respeto» que Bruno
-- antes se abstuvo pudiendo tomar la de Ana. «pacto» es un acuerdo válido
-- aplicable a esta porción. La existencia del título se investiga por separado.
inductive MotivoDeReproche where
  | titulo | reciprocidad | pacto

theorem fundamentos_del_reproche_por_la_jarra
    (toma titulo respeto equivalencia pacto : Prop) (motivo : MotivoDeReproche) :
    (∀ razon : MotivoDeReproche → Prop,
      (toma → titulo → razon .titulo) →
      (toma → respeto → equivalencia → razon .reciprocidad) →
      (toma → pacto → razon .pacto) → razon motivo) ↔
    toma ∧ (match motivo with
      | .titulo => titulo
      | .reciprocidad => respeto ∧ equivalencia
      | .pacto => pacto) := by
  let minima : MotivoDeReproche → Prop
    | .titulo => toma ∧ titulo
    | .reciprocidad => toma ∧ respeto ∧ equivalencia
    | .pacto => toma ∧ pacto
  constructor
  · intro h
    have resultado := h minima (fun t d => ⟨t, d⟩) (fun t r e => ⟨t, r, e⟩)
      (fun t p => ⟨t, p⟩)
    cases motivo <;> exact resultado
  · rintro ⟨t, base⟩ razon derecho reciprocidad acuerdo
    cases motivo with
    | titulo => exact derecho t base
    | reciprocidad => exact reciprocidad t base.1 base.2
    | pacto => exact acuerdo t base

end Estudio07
