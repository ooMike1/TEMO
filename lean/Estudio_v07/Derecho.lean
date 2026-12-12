import Estudio_v04
import Estudio_v05
import Estudio_v07.NoAgresion

namespace Estudio07

-- Fundamento de una competencia concreta respecto a un caso. La relación
-- transmite únicamente ese alcance. No se presupone que exista un título inicial.
inductive TituloFundado {P : Type} (base : P → Prop) (delega : P → P → Prop) : P → Prop
  | directo {p} : base p → TituloFundado base delega p
  | recibido {p q} : TituloFundado base delega p → delega p q → TituloFundado base delega q

theorem delegacion_necesita_base {P : Type} {base : P → Prop} {d : P → P → Prop}
    {q : P} (t : TituloFundado base d q) : ∃ p, base p := by
  induction t with
  | directo h => exact ⟨_, h⟩
  | recibido _ _ ih => exact ih

theorem cierre_minimo_del_titulo {P : Type} {base reconocido : P → Prop} {d : P → P → Prop}
    (admite : ∀ p, base p → reconocido p)
    (transfiere : ∀ p q, reconocido p → d p q → reconocido q)
    {q : P} (t : TituloFundado base d q) : reconocido q := by
  induction t with
  | directo h => exact admite _ h
  | recibido _ h ih => exact transfiere _ _ ih h

-- Ambas personas se remiten una a otra. Reconocer a todos satisface incluso la
-- ecuación de apoyo local; no hay una sola derivación con fundamento independiente.
theorem circulo_de_delegacion :
    (∀ q : Bool, True ↔ ∃ p : Bool, True ∧ p ≠ q) ∧
    (∀ q : Bool, ¬ TituloFundado (fun _ => False) (fun p q => p ≠ q) q) := by
  constructor
  · decide
  · intro q h
    exact (delegacion_necesita_base h).elim fun _ falso => falso

-- A ya ayudó a B. El pacto, si lo hay, es válido y su prestación sigue pendiente.
-- Sentir representa la vivencia de B. Se pregunta por una prestación concreta
-- que A podría reclamar a B; no se presupone permiso para imponerla.
theorem gratitud_y_alcance_del_pacto {Sentir Prestacion : Type}
    (reclamo : Sentir → Option Prestacion → Prestacion → Prop)
    (palabra : ∀ g p, reclamo g (some p) p)
    (limite : ∀ g pacto p, reclamo g pacto p → pacto = some p)
    (g : Sentir) (p : Prestacion) :
    (∀ pacto q, reclamo g pacto q ↔ pacto = some q) ∧
    ¬ ∃ criterio : Sentir → Prop, ∀ pacto, criterio g ↔ reclamo g pacto p := by
  constructor
  · intro pacto q
    exact ⟨limite g pacto q, fun h => h ▸ palabra g q⟩
  · rintro ⟨criterio, h⟩
    have siente := (h (some p)).mpr (palabra g p)
    have imposible := limite g none p ((h none).mp siente)
    cases imposible

-- Variante normativa rival. Aunque ambas reglas honran la palabra dada, sólo
-- una reconoce al benefactor una pretensión en ausencia de todo pacto.
theorem honrar_promesas_no_resuelve_el_don {P : Type} (p : P) :
    ∃ r s : Option P → P → Prop,
      (∀ q, r (some q) q ∧ s (some q) q) ∧ ¬ r none p ∧ s none p :=
  ⟨fun pacto q => pacto = some q, fun pacto q => pacto = some q ∨ pacto = none,
    fun _ => ⟨rfl, Or.inl rfl⟩, (by intro h; cases h), Or.inr rfl⟩

-- Un momento de la vida de dos personas. Ambas viven y quieren seguir viviendo.
-- Incluso si se concede protección a quien toma la palabra, las premisas
-- del diálogo dejan abierta la situación de quien no está hablando.
theorem vivir_y_argumentar_no_fijan_el_derecho :
    ∃ vive deseaVivir habla : Bool → Prop, ∃ sinReconocimiento duranteDialogo : Bool → Prop,
      (∀ p, vive p ∧ deseaVivir p) ∧ (∀ p, habla p → vive p) ∧
      habla true ∧ ¬ habla false ∧
      (∀ p, ¬ sinReconocimiento p) ∧
      (∀ p, habla p → duranteDialogo p) ∧ ¬ duranteDialogo false :=
  ⟨fun _ => True, fun _ => True, fun p => p = true, fun _ => False, fun p => p = true,
    fun _ => ⟨trivial, trivial⟩, fun _ _ => trivial, rfl, Bool.noConfusion,
    fun _ h => h, fun _ h => h, Bool.noConfusion⟩

-- Una vez aceptada la pretensión negativa, ¿qué prohibiciones fuerza ella sola?
-- «priva a p» describe el efecto de a en el ámbito escogido, por ejemplo una
-- acción intencional letal sobre un tercero pacífico sin su consentimiento.
theorem alcance_del_derecho_a_la_vida {A P : Type} (titular : P → Prop)
    (priva : A → P → Prop) (a : A) :
    (∀ prohibido : A → Prop,
      (∀ x p, titular p → priva x p → prohibido x) → prohibido a) ↔
      ∃ p, titular p ∧ priva a p := by
  constructor
  · intro h
    exact h (fun x => ∃ p, titular p ∧ priva x p) (fun _ p ht hp => ⟨p, ht, hp⟩)
  · rintro ⟨p, ht, hp⟩ prohibido respeta
    exact respeta a p ht hp

-- Se evalúa una intervención intencionadamente letal en un momento concreto.
-- «otro» significa un fundamento moral independiente aplicable a ese acto.
-- Exigir un fundamento es una premisa normativa. Sólo es condición necesaria.
abbrev RequiereFundamentoVital (x : Estudio.Intervention) (otro permiso : Prop) :=
  permiso → Estudio.DefensivePermission x ∨ otro

theorem cese_de_amenaza (x : Estudio.Intervention) (otro permiso : Prop)
    (cese : ¬ x.threat) :
    RequiereFundamentoVital x otro permiso ↔ (permiso → otro) := by
  constructor
  · intro regla hp
    exact (regla hp).resolve_left (Estudio.defense_without_threat_forbidden_by_rule x cese)
  · exact fun h hp => Or.inr (h hp)

-- Sólo cuentan alternativas factibles en ese momento, efectivas para proteger
-- a la misma víctima y de menor lesión. N5 ya exige necesidad y proporcionalidad.
theorem alternativa_eficaz_limita_defensa {A : Type} (x : Estudio.Intervention)
    (factible eficaz menosLesiva : A → Prop)
    (necesidad : x.necessary → ¬ ∃ a, factible a ∧ eficaz a ∧ menosLesiva a)
    (alternativa : ∃ a, factible a ∧ eficaz a ∧ menosLesiva a) :
    ¬ Estudio.DefensivePermission x :=
  fun defensa => necesidad defensa.2.1 alternativa

-- En los dos regímenes hay la misma condena firme por un delito grave y el
-- mismo título para juzgar. Sólo la norma rival atribuye a la institución
-- una base para la pena capital en virtud de esa condena.
theorem competencia_para_juzgar_sin_titulo_capital :
    let directa := fun p : Bool => p = false
    let delega := fun p q : Bool => p = false ∧ q = true
    ∃ condenaFirme : Prop, condenaFirme ∧ TituloFundado directa delega true ∧
      ¬ TituloFundado (fun _ : Bool => False) delega true ∧
      TituloFundado (fun p => directa p ∧ condenaFirme) delega true := by
  refine ⟨True, trivial, .recibido (.directo rfl) ⟨rfl, rfl⟩, ?_,
    .recibido (.directo ⟨rfl, trivial⟩) ⟨rfl, rfl⟩⟩
  exact fun titulo => (delegacion_necesita_base titulo).elim fun _ falso => falso

-- Dos doctrinas sobre la misma clase de actos y los mismos titulares. Ambas
-- se aplican por igual a cualquier destinatario. La excepción, si se acepta,
-- es permiso en el caso concreto; ninguna doctrina retira la titularidad.
def permisoVital (admiteExcepcion : Bool) (_titular : Bool) (x : Estudio.Intervention) : Prop :=
  admiteExcepcion = true ∧ Estudio.DefensivePermission x

theorem igualdad_no_decide_la_excepcion :
    (∀ doctrina p q x, permisoVital doctrina p x ↔ permisoVital doctrina q x) ∧
    (∀ x, Estudio.DefensivePermission x →
      ∀ p, ¬ permisoVital false p x ∧ permisoVital true p x) ∧
    (∃ x, Estudio.DefensivePermission x) ∧
    (∀ doctrina p x, ¬ x.threat → ¬ permisoVital doctrina p x) := by
  refine ⟨fun _ _ _ _ => Iff.rfl, ?_, ?_, ?_⟩
  · exact fun _ defensa _ => ⟨fun h => Bool.noConfusion h.1, rfl, defensa⟩
  · exact ⟨⟨True, True, True, True, True, True⟩, trivial, trivial, trivial,
      trivial, trivial, trivial⟩
  · exact fun _ _ _ cese h => cese h.2.1

-- Se mantienen el caso, el titular y el obligado. J varía exclusivamente
-- el juicio de aprobación, no los hechos (incluido un eventual consentimiento).
-- Cada c designa una pretensión concreta y el deber moral correlativo.
theorem pretension_independiente_da_deber {J C : Type} (actual : J)
    (derecho deber : C → J → Prop)
    (correlacion : ∀ c j, derecho c j → deber c j)
    (existe : ∃ c, derecho c actual ∧ ∀ j, derecho c actual → derecho c j) :
    ∃ c, ∀ j, deber c j := by
  obtain ⟨c, vigente, independiente⟩ := existe
  exact ⟨c, fun j => correlacion c j (independiente j vigente)⟩

-- Una costumbre preestatal puede vincular según la aprobación del grupo.
-- Cambiar sólo la promulgación no cambia nada; cambiar sólo la aprobación sí.
theorem preestatal_no_basta_para_objetividad :
    ∃ vale : Bool → Bool → Prop, vale false true ∧
      (∀ ley otra aprobacion, vale ley aprobacion ↔ vale otra aprobacion) ∧
      ¬ vale false false :=
  ⟨fun _ aprobacion => aprobacion = true, rfl, fun _ _ _ => Iff.rfl, Bool.noConfusion⟩

-- Dos cuestiones: abstenerse de una privación de vida (false) y prestar
-- un auxilio particular (true). En cada caso sólo se varía la aprobación.
theorem un_deber_no_fija_todos :
    ∃ debe : Bool → Bool → Prop, (∀ j, debe false j) ∧
      debe true true ∧ ¬ debe true false :=
  ⟨fun auxilio aprobacion => auxilio = false ∨ aprobacion = true,
    fun _ => Or.inl rfl, Or.inr rfl, fun h => h.elim Bool.noConfusion Bool.noConfusion⟩

-- Un mismo agente y circunstancias externas fijas. Si deliberaciones a su
-- alcance conducen a actos de distinto valor, el acto no estaba fijado con
-- independencia de toda decisión suya. No figura ninguna premisa de derecho.
theorem alternativa_licita_excluye_resultado_impuesto {D A : Type}
    (acto : D → A) (inmoral : A → Prop) {elegida alternativa : D}
    (falta : inmoral (acto elegida)) (licita : ¬ inmoral (acto alternativa)) :
    ¬ ∃ fijo, ∀ d, acto d = fijo := by
  rintro ⟨fijo, h⟩
  exact licita (((h elegida).trans (h alternativa).symm) ▸ falta)

-- Una promesa válida, pendiente y sin dispensa. Los dos primeros actos son
-- del promitente. El último es de un tercero que sustituye su deliberación
-- sin consentimiento. Impedir la ejecución sería otra intervención distinta.
inductive ActoDePromesa where
  | cumplir | incumplir | suplantarDeliberacion
  deriving DecidableEq

def ejecutarDecision (romper : Bool) : ActoDePromesa :=
  if romper then .incumplir else .cumplir

def prohibicionDelCaso (protege : Bool) (_aprobacion : Bool) : ActoDePromesa → Bool
  | .cumplir => false
  | .incumplir => true
  | .suplantarDeliberacion => protege

-- Se varía el deber del tercero. Ambas reglas tienen contenido moral
-- independiente de la aprobación. El agente conoce la clasificación exacta y
-- ejecuta su decisión de incumplir aun pudiendo cumplir. Agency.right designa
-- en este caso su pretensión dirigida contra la suplantación por el tercero.
theorem eleccion_inmoral_con_o_sin_derecho (protege : Bool) :
    let norma := prohibicionDelCaso protege
    let agente : Estudio05.Agency := ⟨True, ejecutarDecision true ≠ ejecutarDecision false,
      ejecutarDecision true = .incumplir, ∀ j, norma j .suplantarDeliberacion = true⟩
    Estudio05.Will agente ∧ agente.execution ∧ (agente.right ↔ protege = true) ∧
      ∃ juicio : ActoDePromesa → Bool,
        (∀ j a, juicio a = norma j a) ∧ juicio (ejecutarDecision true) = true ∧
        juicio (ejecutarDecision false) = false := by
  exact ⟨⟨trivial, (by decide : ejecutarDecision true ≠ ejecutarDecision false)⟩, rfl, ⟨fun h => h false, fun h _ => h⟩,
    prohibicionDelCaso protege false, fun _ _ => rfl, rfl, rfl⟩

-- 0 es quien ayuda hoy; n+1 precede a n. Ambos historiales conservan un
-- recurso recibido y la decisión posterior de compartirlo. La única ocasión
-- previa de trato directo con cada receptor fue la entrega por su antecesor.
-- En esa ocasión el receptor rechazó una injerencia. Se concede en ambos
-- mundos el mismo derecho a que se respete esa negativa.
theorem origen_y_auxilio_no_acreditan_respeto_previo :
    let origen := fun (anterior receptor : Nat) => anterior = receptor + 1
    let entrega := origen
    let impone := fun (coacciona : Bool) a r => entrega a r ∧ coacciona = true
    let tratoRespetuoso := fun coacciona a r => entrega a r ∧ ¬ impone coacciona a r
    let auxilia := fun (comparte : Bool) => (∃ a, entrega a 0) ∧ comparte = true
    (∀ r, ∃ a, origen a r ∧ r < a) ∧ auxilia true ∧ ¬ auxilia false ∧
      (∀ coacciona, (∃ a, tratoRespetuoso coacciona a 0) ↔ coacciona = false) := by
  refine ⟨fun r => ⟨r + 1, rfl, Nat.lt_succ_self r⟩,
    ⟨⟨1, rfl⟩, rfl⟩, fun h => Bool.noConfusion h.2, ?_⟩
  intro coacciona
  cases coacciona with
  | false => exact ⟨fun _ => rfl, fun _ => ⟨1, rfl, fun h => Bool.noConfusion h.2⟩⟩
  | true => exact ⟨fun ⟨_, entrega, libre⟩ => (libre ⟨entrega, rfl⟩).elim, Bool.noConfusion⟩

-- Una vía es un acto concreto de comunicar a un destinatario para un uso dado.
-- Se concede control sobre el acceso a una fuente privada. Se pregunta cuándo
-- ese título, por sí solo, excluye toda comunicación de un contenido concreto.
theorem alcance_del_control_de_una_fuente {Via : Type}
    (comunica usaFuente autoriza : Via → Prop) :
    (∀ permite : Via → Prop,
      (∀ v, permite v → usaFuente v → autoriza v) →
      ¬ ∃ v, permite v ∧ comunica v) ↔
    ∀ v, comunica v → usaFuente v ∧ ¬ autoriza v := by
  constructor
  · intro excluye v difunde
    have bloqueada : ¬ (usaFuente v → autoriza v) := by
      intro acceso
      exact excluye (fun w => usaFuente w → autoriza w)
        (fun _ permiso => permiso) ⟨v, acceso, difunde⟩
    classical
    by_cases usa : usaFuente v
    · exact ⟨usa, fun si => bloqueada (fun _ => si)⟩
    · exact False.elim (bloqueada (fun h => (usa h).elim))
  · rintro bloquea permite respeta ⟨v, permiso, difunde⟩
    obtain ⟨usa, negativa⟩ := bloquea v difunde
    exact negativa (respeta v permiso usa)

-- Dos participantes son fuente de una misma anotación conjunta. El segundo
-- decide independientemente del primero. Un veto de cada cual es compatible
-- con publicar por acuerdo, aun cuando ambos no puedan decidir por sí solos.
theorem origen_compartido_y_veto :
    (¬ ∃ resolver : (Bool → Bool) → Bool, ∀ voto p, resolver voto = voto p) ∧
    ∃ resolver : (Bool → Bool) → Bool,
      (∀ voto p, voto p = false → resolver voto = false) ∧
      resolver (fun _ => true) = true := by
  constructor
  · rintro ⟨resolver, decideCadaUno⟩
    exact Bool.noConfusion ((decideCadaUno id false).symm.trans (decideCadaUno id true))
  · refine ⟨fun voto => voto false && voto true, ?_, rfl⟩
    intro voto p negativa
    cases p <;> simp_all

-- Se fija un envío concreto (contenido, uso y destinatario). El título para
-- hacerlo en cada estado se especifica aparte de lo que observa el receptor.
theorem envio_seguro_con_la_informacion_disponible {S O : Type}
    (senal : S → O) (titulo : S → Prop) (actual : S) :
    (∃ envia : O → Prop, envia (senal actual) ∧ ∀ s, envia (senal s) → titulo s) ↔
    PNA.Certifica senal titulo actual := by
  constructor
  · rintro ⟨envia, previsto, respeta⟩ s misma
    exact respeta s (misma.symm ▸ previsto)
  · intro acredita
    exact ⟨fun o => o = senal actual, rfl, acredita⟩

-- Sin otros indicios ni título independiente, el silencio se observa igual
-- en dos estados. Una consulta contestada a tiempo revela si el envío está
-- autorizado. Mantener el proyecto añade el objetivo de enviarlo si procede.
theorem consultar_o_renunciar_al_envio (mantieneProyecto consulta : Bool) :
    let observa := fun autorizado : Bool => if consulta then some autorizado else none
    (∃ envia : Option Bool → Bool,
      (∀ autorizado, envia (observa autorizado) = true → autorizado = true) ∧
      (mantieneProyecto = true → envia (observa true) = true)) ↔
    (mantieneProyecto = true → consulta = true) := by
  dsimp only
  constructor
  · rintro ⟨envia, seguro, cumple⟩ proyecto
    cases consulta with
    | true => rfl
    | false => exact seguro false (cumple proyecto)
  · intro requiere
    cases consulta with
    | true => exact ⟨fun respuesta => respuesta.getD false, fun _ h => h, fun _ => rfl⟩
    | false => exact ⟨fun _ => false, fun _ absurdo => Bool.noConfusion absurdo,
        fun proyecto => requiere proyecto⟩

-- Antes de abrir el acceso, el titular distingue dos usos posibles: lectura
-- privada y reenvío. «abriria» recoge su decisión con información suficiente.
-- Sin anuncio ni otra señal, recibe el mismo mensaje en ambas situaciones.
theorem cuando_importa_anunciar_el_reenvio (abriria : Bool → Bool) (anuncia : Bool) :
    (∃ decidir : Option Bool → Bool, ∀ reenvio : Bool,
      decidir (if anuncia then some reenvio else none) = abriria reenvio) ↔
    anuncia = true ∨ abriria false = abriria true := by
  constructor
  · rintro ⟨decidir, fiel⟩
    cases anuncia with
    | true => exact Or.inl rfl
    | false => exact Or.inr ((fiel false).symm.trans (fiel true))
  · rintro (rfl | igual)
    · exact ⟨fun mensaje => abriria (mensaje.getD false), fun _ => rfl⟩
    · refine ⟨fun _ => abriria false, ?_⟩
      intro reenvio
      cases reenvio
      · rfl
      · exact igual

-- Una misma nota y un destinatario concreto. Si Ana espera, Bruno puede
-- revelar o reservar. Si Ana la comunica eficazmente, el destinatario la
-- conoce con independencia de lo que haga después Bruno.
def DesplazaReserva (yaConocia publicaAna : Bool) : Prop :=
  (∃ revelaBruno : Bool, (yaConocia || revelaBruno) = false) ∧
  ∀ revelaBruno : Bool, (yaConocia || publicaAna || revelaBruno) = true

theorem perdida_de_la_primera_divulgacion (yaConocia publicaAna : Bool) :
    DesplazaReserva yaConocia publicaAna ↔ yaConocia = false ∧ publicaAna = true := by
  cases yaConocia <;> cases publicaAna <;> unfold DesplazaReserva <;> decide

-- Todos los títulos se evalúan para ese contenido, uso y destinatario. La
-- regla normativa es una hipótesis sobre los permisos: si la decisión compete
-- a Bruno, desplazarla requiere consentimiento válido o un título independiente.
theorem alcance_de_la_proteccion_de_la_reserva (yaConocia publicaAna : Bool)
    (competeABruno expreso implicito independiente : Prop) :
    (∀ permiso : Prop, (permiso → competeABruno → DesplazaReserva yaConocia publicaAna →
      expreso ∨ implicito ∨ independiente) → ¬ permiso) ↔
    competeABruno ∧ yaConocia = false ∧ publicaAna = true ∧
      ¬ expreso ∧ ¬ implicito ∧ ¬ independiente := by
  rw [perdida_de_la_primera_divulgacion]
  constructor
  · intro excluye
    have imposible := excluye _ (fun h => h)
    classical
    by_cases compete : competeABruno
    · by_cases perdida : yaConocia = false ∧ publicaAna = true
      · have sinTitulo : ¬ (expreso ∨ implicito ∨ independiente) :=
          fun titulo => imposible (fun _ _ => titulo)
        exact ⟨compete, perdida.1, perdida.2, fun h => sinTitulo (Or.inl h),
          fun h => sinTitulo (Or.inr (Or.inl h)), fun h => sinTitulo (Or.inr (Or.inr h))⟩
      · exact (imposible (fun _ h => (perdida h).elim)).elim
    · exact (imposible (fun h _ => (compete h).elim)).elim
  · rintro ⟨compete, nuevo, publica, sinExpreso, sinImplicito, sinOtro⟩ permiso regla hp
    exact (regla hp compete ⟨nuevo, publica⟩).elim sinExpreso (Or.elim · sinImplicito sinOtro)

-- El mismo encargo observado permite leer en la reunión. El parámetro
-- distingue dos alcances reales de la autorización para el uso posterior.
inductive UsoDeNota where
  | lecturaEnReunion | publicacionEnRed

private def amparaEncargo (incluyeRed : Bool) : UsoDeNota → Bool
  | .lecturaEnReunion => true
  | .publicacionEnRed => incluyeRed

theorem lectura_autorizada_y_duda_sobre_publicacion :
    let indicio := fun h => amparaEncargo h .lecturaEnReunion
    let amparaRed := fun h => amparaEncargo h .publicacionEnRed = true
    (∀ h, indicio h = true) ∧ amparaRed true ∧ ¬ amparaRed false ∧
    ∀ h, ¬ PNA.Certifica indicio amparaRed h ∧ ¬ PNA.Certifica indicio (fun t => ¬ amparaRed t) h := by
  dsimp only
  refine ⟨fun _ => rfl, rfl, by decide, fun _ => ⟨?_, ?_⟩⟩
  · intro acredita
    exact Bool.noConfusion (acredita false rfl)
  · intro descarta
    exact descarta true rfl rfl

-- Las coordenadas indican si Bruno aún puede reservar la nota frente al
-- destinatario y si dispone de una plaza adicional que puede declinar.
-- La oferta no genera cargas. La publicación llega efectivamente al público.
-- La señal de oposición no puede llegar a tiempo en ninguno de los dos casos.
theorem efecto_sin_veto_no_basta_para_agresion :
    let antes := (true, false)
    let despues := fun (publica _oposicion : Bool) => if publica then (false, false) else (true, true)
    let bloquea := fun publica => antes.1 = true ∧ ∀ op, (despues publica op).1 = false
    let respeta := fun permite => Estudio06.NoAgresion (fun _ => False) bloquea
      (fun _ => False) (fun _ => False) permite
    (∀ publica op, despues publica op ≠ antes) ∧
    (∀ publica, despues publica false = despues publica true) ∧
    (∀ permite : Bool → Prop, respeta permite ↔ ¬ permite true) ∧
    ∃ permite : Bool → Prop, respeta permite ∧ permite false := by
  dsimp only
  refine ⟨by decide, fun _ => rfl, ?_, ?_⟩
  · intro permite
    constructor
    · intro p admitida
      exact p true admitida (Or.inr ⟨rfl, fun _ => rfl⟩) id
    · intro excluye publica admitida interfiere _
      cases publica with
      | false => exact interfiere.elim id (fun h => Bool.noConfusion (h.2 false))
      | true => exact excluye admitida
  · refine ⟨fun publica => publica = false, ?_, rfl⟩
    rintro _ rfl interfiere _
    exact interfiere.elim id (fun h => Bool.noConfusion (h.2 false))

-- Una sola vía de llegada al tercero: Bruno entrega la nota y Ana la remite.
-- La misma cadena física y el mismo valor estimado se dan bajo dos encargos
-- distintos: lectura privada o difusión autorizada. Se observan sólo las
-- consecuencias de intervenir sobre la entrega y el reenvío.
theorem origen_causal_y_valor_no_identifican_permiso (valor : Nat) :
    let llega := fun entrega reenvio : Bool => entrega && reenvio
    llega true true = true ∧ llega false true = false ∧ llega true false = false ∧
    ¬ ∃ inferir : (Bool → Bool → Bool) → Nat → Bool, ∀ permiteReenvio : Bool,
      inferir llega valor = permiteReenvio := by
  refine ⟨rfl, rfl, rfl, ?_⟩
  rintro ⟨inferir, exacta⟩
  exact Bool.noConfusion ((exacta false).symm.trans (exacta true))

-- Se ha comunicado a Bruno que el uso es privado. Ana ya tiene un plan de
-- reenvío. Si lo declara, Bruno decide sobre ese uso; si lo oculta, persiste
-- el entendimiento de lectura privada. No hay fuente ni permiso posteriores.
theorem reenvio_que_depende_de_ocultar_el_plan (abriria : Bool → Bool)
    (confiaParaLectura : abriria false = true) (reserva : abriria true = false) :
    ∀ declara reenvia : Bool,
      (abriria (declara && reenvia) && reenvia) = true ↔ declara = false ∧ reenvia = true := by
  intro declara reenvia
  cases declara <;> cases reenvia <;> simp [confiaParaLectura, reserva]

-- Al aceptar el acceso, la finalidad puede dejar la primera publicación
-- pendiente de la decisión de Bruno. Publicar antes fija el resultado en sí.
-- La lealtad es una premisa sobre permisos, separada del efecto de publicar.
def LealAlEncargo (pendiente : Bool) (ampliacion otroTitulo : Prop)
    (permite : Bool → Prop) : Prop :=
  ∀ publica, permite publica → pendiente = true →
    (∀ decision : Bool, (publica || decision) = decision) ∨ ampliacion ∨ otroTitulo

theorem limite_implicito_del_encargo (pendiente : Bool) (ampliacion otroTitulo : Prop) :
    (∀ permite, LealAlEncargo pendiente ampliacion otroTitulo permite → ¬ permite true) ↔
    pendiente = true ∧ ¬ ampliacion ∧ ¬ otroTitulo := by
  constructor
  · intro excluye
    -- El régimen más permisivo compatible con la premisa testimonia cada límite.
    let maximo := fun publica : Bool => pendiente = true →
      (∀ decision : Bool, (publica || decision) = decision) ∨ ampliacion ∨ otroTitulo
    have imposible := excluye maximo (fun _ permiso => permiso)
    cases pendiente with
    | false => exact (imposible (fun h => Bool.noConfusion h)).elim
    | true => exact ⟨rfl, fun h => imposible (fun _ => Or.inr (Or.inl h)),
        fun h => imposible (fun _ => Or.inr (Or.inr h))⟩
  · rintro ⟨reserva, sinAmpliacion, sinOtro⟩ permite lealtad publica
    rcases lealtad true publica reserva with conserva | amplia | titulo
    · exact Bool.noConfusion (conserva false)
    · exact sinAmpliacion amplia
    · exact sinOtro titulo

-- Dos encargos aceptados en privado, sin prohibición literal. true indica
-- consejo previo a la decisión de Bruno; false, difusión ya autorizada.
-- Se fija la misma trayectoria: sin plan de reenvío al recibir, publicación
-- posterior por esta vía. No se suponen otros títulos ni ampliaciones.
theorem publicacion_sobrevenida :
    let historia := fun _pendiente : Bool => (false, true)
    historia true = (false, true) ∧ historia false = historia true ∧
    DesplazaReserva false (historia true).2 ∧
    (∀ permite, LealAlEncargo true False False permite → ¬ permite (historia true).2) ∧
    (∃ permite, LealAlEncargo false False False permite ∧ permite (historia false).2) := by
  refine ⟨rfl, rfl, (perdida_de_la_primera_divulgacion false true).2 ⟨rfl, rfl⟩,
    (limite_implicito_del_encargo true False False).2 ⟨rfl, id, id⟩, ?_⟩
  exact ⟨fun _ => True, fun _ _ h => Bool.noConfusion h, trivial⟩

-- El tenor del encargo permite distinguir las dos finalidades. Se varía
-- por separado si Ana comprendió y retuvo esa diferencia al publicar.
theorem limite_reconocible_y_comprension :
    let prohibicionLiteral := fun _pendiente : Bool => false
    let contexto := fun pendiente : Bool => (prohibicionLiteral pendiente, pendiente)
    let retiene := fun (entiende pendiente : Bool) =>
      if entiende then some (contexto pendiente).2 else none
    let reserva := fun pendiente : Bool => pendiente = true
    (∀ s, ¬ PNA.Certifica prohibicionLiteral reserva s ∧
      ¬ PNA.Certifica prohibicionLiteral (fun t => ¬ reserva t) s) ∧
    PNA.Certifica contexto reserva true ∧
    (∀ entiende, PNA.Certifica (retiene entiende) reserva true ↔ entiende = true) := by
  dsimp only
  refine ⟨fun _ => ⟨?_, ?_⟩, fun _ h => congrArg Prod.snd h, ?_⟩
  · exact fun acredita => Bool.noConfusion (acredita false rfl)
  · exact fun descarta => descarta true rfl rfl
  · intro entiende
    cases entiende with
    | false => exact ⟨fun h => h false rfl, fun h => Bool.noConfusion h⟩
    | true => exact ⟨fun _ => rfl, fun _ _ h => Option.some.inj h⟩

-- Sin autorización previa para este nuevo uso. «cierre» es el último
-- instante en que Ana todavía puede condicionar la publicación a la respuesta.
-- Una pregunta sin contestación, o una contestación tardía, deja el dato vacío.
def respuestaAlCierre (pregunta : Option Nat) (demora cierre : Nat)
    (respuesta : Option Bool) : Option Bool :=
  match pregunta with
  | none => none
  | some t => if t + demora ≤ cierre then respuesta else none

-- Se exigen dos cosas: no publicar sin el sí y poder ejecutar el proyecto
-- cuando hay un sí. El segundo requisito expresa el plan de Ana, no un deber.
theorem consulta_eficaz_antes_del_cierre (pregunta : Option Nat) (demora cierre : Nat) :
    (∃ publicar : Option Bool → Bool, ∀ r,
      publicar (respuestaAlCierre pregunta demora cierre r) = true ↔ r = some true) ↔
    ∃ t, pregunta = some t ∧ t + demora ≤ cierre := by
  constructor
  · rintro ⟨publicar, fiel⟩
    have si := (fiel (some true)).mpr rfl
    have silencio := (fiel none).mp
    cases pregunta with
    | none => exact Option.noConfusion (silencio si)
    | some t =>
      by_cases llega : t + demora ≤ cierre
      · exact ⟨t, rfl, llega⟩
      · simp [respuestaAlCierre, llega] at si silencio
        rw [silencio] at si
        contradiction
  · rintro ⟨t, rfl, llega⟩
    refine ⟨fun r => r.getD false, ?_⟩
    intro r
    simp only [respuestaAlCierre, if_pos llega]
    cases r with
    | none => decide
    | some b => cases b <;> decide

theorem margen_al_decidir_publicar (decision demora cierre : Nat) :
    (∃ t, decision ≤ t ∧ ∃ publicar : Option Bool → Bool, ∀ r,
      publicar (respuestaAlCierre (some t) demora cierre r) = true ↔ r = some true) ↔
    decision + demora ≤ cierre := by
  constructor
  · rintro ⟨t, despues, plan⟩
    obtain ⟨s, igual, llega⟩ := (consulta_eficaz_antes_del_cierre (some t) demora cierre).mp plan
    cases igual
    exact Nat.le_trans (Nat.add_le_add_right despues demora) llega
  · intro margen
    exact ⟨decision, Nat.le_refl _, (consulta_eficaz_antes_del_cierre _ _ _).mpr ⟨_, rfl, margen⟩⟩

-- Avisar y proseguir en todo caso es una publicación fija. Retirar el plan
-- elimina el envío. El solo deber de no divulgar sin título admite retirarse.
theorem aviso_unilateral_y_retirada :
    let seguro := fun (publicar : Option Bool → Bool) => ∀ r, publicar r = true → r = some true
    (¬ seguro (fun _ => true)) ∧ seguro (fun _ => false) := by
  exact ⟨fun h => Option.noConfusion (h none rfl), fun _ h => Bool.noConfusion h⟩

end Estudio07
