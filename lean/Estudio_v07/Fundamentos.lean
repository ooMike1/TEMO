import Std

namespace Estudio07

-- Un plan orientado a un fin puede describirse aunque no esté realizado.
structure Voluntad (Estado Accion Objetivo : Type) where
  objetivo : Objetivo
  orientar : Objetivo → Estado → Accion

structure Poblacion (V : Type) where
  existente : V → Prop
  organismoVivo : V → Prop
  consciente : V → Prop
  puedeSufrir : V → Prop
  puedeRazonar : V → Prop
  puedeAprender : V → Prop
  puedeDecidir : V → Prop
  vivienteExiste : ∀ v, organismoVivo v → existente v
  sufrirExigeConciencia : ∀ v, puedeSufrir v → consciente v

-- Sujeto vivo real al inicio del seguimiento. Un desenlace biológico tiene tipo restringido.
abbrev Viviente {V : Type} (p : Poblacion V) := {v : V // p.organismoVivo v}
structure Seguimiento {V : Type} (p : Poblacion V) where
  muerteBiologica : Viviente p → Nat → Prop

-- Dos descripciones orientadas a un fin; sólo una tiene realización en este modelo.
def agentesPosibles (v : Bool) : Voluntad Unit Bool Bool := ⟨v, fun fin _ => fin⟩
def poblacionMinima : Poblacion Bool where
  existente := fun v => v = true
  organismoVivo := fun _ => False
  consciente := fun _ => False
  puedeSufrir := fun _ => False
  puedeRazonar := fun _ => False
  puedeAprender := fun _ => False
  puedeDecidir := fun _ => False
  vivienteExiste := fun _ h => h.elim
  sufrirExigeConciencia := fun _ h => h

theorem orientar_sin_todas_las_facultades :
    (agentesPosibles false).orientar (agentesPosibles false).objetivo () = false ∧ ¬ poblacionMinima.existente false ∧
    poblacionMinima.existente true ∧ ¬ poblacionMinima.organismoVivo true ∧
    ¬ poblacionMinima.puedeDecidir true ∧ ¬ poblacionMinima.puedeAprender true ∧
    ¬ poblacionMinima.puedeRazonar true ∧ ¬ poblacionMinima.consciente true := by simp [agentesPosibles, poblacionMinima]

-- Restricciones de una ejecución material: recursos, tiempo y operaciones disponibles.
structure Recursos where
  disponibles : Nat
  plazo : Nat
  operaciones : Nat

abbrev Ejecutable (presupuesto coste : Recursos) :=
  coste.disponibles ≤ presupuesto.disponibles ∧ coste.plazo ≤ presupuesto.plazo ∧
  coste.operaciones ≤ presupuesto.operaciones

-- El límite informativo subsiste incluso dando tiempo ilimitado al predictor.
theorem prediccion_imposible {S O Y : Type} (senal : S → O) (resultado : S → Y)
    {s t : S} (indistintos : senal s = senal t) (distintos : resultado s ≠ resultado t) :
    ¬ ∃ predictor : O → Y, ∀ mundo, predictor (senal mundo) = resultado mundo := by
  rintro ⟨p, h⟩
  exact distintos ((h s).symm.trans ((congrArg p indistintos).trans (h t)))

-- Sufrir es un hecho indexado por sujeto, tiempo y mundo. Conocerlo depende del
-- observador. «Adverso para» designa aquí valencia vivida, no un deber de nadie.
structure Experiencia (V : Type) where
  sufre : V → Nat → Prop
  deseaAlivio : V → Nat → Prop
  adversoPara : V → Nat → Prop
  conoce : V → V → Nat → Prop
  conoceDeseo : V → V → Nat → Prop
  factivoDeseo : ∀ o p t, conoceDeseo o p t → deseaAlivio p t
  factivo : ∀ o p t, conoce o p t → sufre p t
  adversidad : ∀ p t, sufre p t → adversoPara p t

def vivenciaComun : Experiencia Bool where
  sufre := fun _ _ => True
  deseaAlivio := fun _ _ => False
  adversoPara := fun _ _ => True
  conoce := fun o p _ => o = p
  conoceDeseo := fun _ _ _ => False
  factivoDeseo := fun _ _ _ h => h
  factivo := fun _ _ _ _ => trivial
  adversidad := fun _ _ _ => trivial

theorem experiencia_sin_deseo_ni_acceso_ajeno :
    vivenciaComun.sufre true 0 ∧ vivenciaComun.adversoPara true 0 ∧
    vivenciaComun.conoce true true 0 ∧ ¬ vivenciaComun.conoce false true 0 ∧
    ¬ vivenciaComun.deseaAlivio true 0 := by simp [vivenciaComun]

-- El mismo agente conoce el sufrimiento y el deseo ajenos. El reparto de las
-- consecuencias normativas sigue libre si aún no hay puentes.
structure Valoracion where
  malMoral : Prop
  deberDeAliviar : Prop
  exigible : Prop

theorem escalones_independientes :
    let e : Experiencia Bool := { vivenciaComun with
      deseaAlivio := fun _ _ => True
      conoce := fun _ _ _ => True
      conoceDeseo := fun _ _ _ => True
      factivoDeseo := fun _ _ _ _ => trivial
      factivo := fun _ _ _ _ => trivial }
    e.conoce false true 0 ∧ e.conoceDeseo false true 0 ∧ e.deseaAlivio true 0 ∧ e.adversoPara true 0 ∧
    (∃ n : Valoracion, ¬ n.malMoral) ∧
    (∃ n : Valoracion, n.malMoral ∧ ¬ n.deberDeAliviar) ∧
    (∃ n : Valoracion, n.malMoral ∧ n.deberDeAliviar ∧ ¬ n.exigible) := by
  exact ⟨trivial, trivial, trivial, trivial, ⟨⟨False, False, False⟩, id⟩,
    ⟨⟨True, False, False⟩, trivial, id⟩, ⟨⟨True, True, False⟩, trivial, trivial, id⟩⟩

-- Imposibilidad semántica relativa: las premisas sólo ven el reducto d. No
-- abarca lenguajes donde las interpretaciones normativas estén ya restringidas.
theorem expansion_libre {D N : Type} (hechos : D → Prop) (conclusion : N → Prop)
    {d : D} (realizable : hechos d) :
    (∀ x : D, ∀ n : N, hechos x → conclusion n) ↔ ∀ n, conclusion n :=
  ⟨fun h n => h d n realizable, fun h _ n _ => h n⟩

-- Orden de fuerza de puentes por implicación, sobre las expansiones de un
-- mismo caso. Deja a salvo casos sin lesión y deberes con otros fundamentos.
theorem puente_local_minimo (dato deber puente : Prop)
    (suficiente : dato → puente → deber) : puente → (dato → deber) :=
  fun hp hd => suficiente hd hp

-- Un solo mundo. Los sucesos del dominio ocurren en él. La hipótesis de
-- significado sólo clasifica actos conscientes de sostener «no hay experiencias».
-- No afirma que haya ocurrido tal acto ni que su contenido sea verdadero.
theorem negacion_consciente_es_testigo {Suceso : Type} (niega vivencia : Suceso → Prop)
    (consciente : ∀ s, niega s → vivencia s) :
    ((∃ s, niega s) → ∃ s, vivencia s) ∧
    ¬ ((∃ s, niega s) ∧ ¬ ∃ s, vivencia s) := by
  have testigo : (∃ s, niega s) → ∃ s, vivencia s :=
    fun ⟨s, hn⟩ => ⟨s, consciente s hn⟩
  exact ⟨testigo, fun ⟨acto, ausencia⟩ => ausencia (testigo acto)⟩

-- Dos mundos descritos con la misma inscripción. Sólo en uno se vive la
-- negación. La implicación anterior se respeta en los dos mundos.
theorem inscripcion_no_fija_vivencia :
    ∃ (inscripcion : Bool → List Bool) (niega vivencia : Bool → Unit → Prop),
      inscripcion true = inscripcion false ∧ inscripcion false ≠ [] ∧
      (∀ m s, niega m s → vivencia m s) ∧
      (∃ s, niega true s) ∧ ¬ (∃ s, vivencia false s) :=
  ⟨fun _ => [true], fun m _ => m = true, fun m _ => m = true, rfl,
    List.noConfusion, fun _ _ h => h, ⟨(), rfl⟩, fun ⟨_, h⟩ => Bool.noConfusion h⟩

-- Un mismo sujeto, opciones factibles y un orden de intensidad con cero
-- para la ausencia de sufrimiento. Se concede incluso que elige un mínimo.
theorem minimo_sin_sufrimiento_iff {A : Type} (factible : A → Prop) (dolor : A → Nat)
    {elegida : A} (posible : factible elegida)
    (minimiza : ∀ a, factible a → dolor elegida ≤ dolor a) :
    dolor elegida = 0 ↔ ∃ a, factible a ∧ dolor a = 0 := by
  constructor
  · exact fun h => ⟨elegida, posible, h⟩
  · rintro ⟨a, ha, cero⟩
    exact Nat.eq_zero_of_le_zero (cero ▸ minimiza a ha)

-- Dos opciones siempre factibles. La misma norma favorece la acción que
-- mitiga el malestar en ambos mundos, cualquiera que sea la aprobación.
-- Los números sólo ordenan las vivencias de este sujeto.
theorem norma_y_preferencia_no_fijan_el_sufrimiento :
    let debida := fun (_aprobacion accion : Bool) => accion = true
    let dolor := fun (residuo : Nat) (mitiga : Bool) => if mitiga then residuo else residuo + 1
    (∀ j, debida j true ∧ ¬ debida j false) ∧
      (∀ r, dolor r true < dolor r false) ∧
      dolor 0 true = 0 ∧ (∀ a, 0 < dolor 1 a) :=
  ⟨fun _ => ⟨rfl, Bool.noConfusion⟩, Nat.lt_succ_self, rfl, by decide⟩

-- Dos actos concretos del testigo (avisar u omitir) y dos juicios de aprobación.
-- Cada juicio exige su opción. La tesis de segundo orden sobre esa tabla
-- conserva su verdad al cambiar de juicio, incluso para quien la enuncia.
theorem negacion_sin_contradiccion :
    ∃ deber : Bool → Bool → Prop,
      (∀ juicio, ∃ acto, deber acto juicio) ∧
      (¬ ∃ acto, ∀ juicio, deber acto juicio) := by
  refine ⟨fun acto juicio => acto = juicio, fun juicio => ⟨juicio, rfl⟩, ?_⟩
  rintro ⟨acto, h⟩
  exact Bool.noConfusion ((h false).symm.trans (h true))

-- Se sigue un único deber concreto a lo largo de revisiones de la aprobación.
-- El veredicto es binario. El uso filosófico exige mantener fijos los hechos
-- y justificar que hay una secuencia admisible hasta el perfil discrepante.
theorem desaparicion_exige_un_paso (vigente : Nat → Bool) (n : Nat)
    (inicio : vigente 0 = true) (fin : vigente n = false) :
    ∃ k, k < n ∧ vigente k = true ∧ vigente (k + 1) = false := by
  induction n with
  | zero => exact Bool.noConfusion (inicio.symm.trans fin)
  | succ n ih =>
    cases h : vigente n with
    | false =>
      obtain ⟨k, hk, antes, despues⟩ := ih h
      exact ⟨k, Nat.lt_trans hk (Nat.lt_succ_self n), antes, despues⟩
    | true => exact ⟨n, Nat.lt_succ_self n, h, fin⟩

-- Ambos mundos son accesibles; false designa el actual. Los dos nombres
-- de individuos son candidatos. Existir en un mundo requiere satisfacer
-- el predicado de ese modelo, por lo que su dominio local puede estar vacío.
theorem existencia_actual_no_fija_necesidad :
    let contingente := fun w x : Bool => w = false ∧ x = false
    let alterna := fun w x : Bool => x = w
    let fija := fun (_w x : Bool) => x = false
    (∀ x, (contingente false x ↔ alterna false x) ∧ (alterna false x ↔ fija false x)) ∧
      (∃ x, contingente false x) ∧ (¬ ∃ x, contingente true x) ∧
      (∀ w, ∃ x, alterna w x) ∧ (¬ ∃ x, ∀ w, alterna w x) ∧
      (∃ x, ∀ w, fija w x) := by
  decide

-- Dos situaciones accesibles para el mismo universo. false es la actual y
-- también nombra al testigo actual. En la otra puede haber un testigo distinto.
-- La experiencia moral es aquí factiva respecto de un criterio binario fijo.
theorem testigo_moral_y_existencia_del_universo (hayRelevo : Bool) :
    let universo := fun _mundo : Bool => True
    let existe := fun mundo sujeto : Bool => sujeto = mundo ∧ (mundo = false ∨ hayRelevo = true)
    let correcto := fun (_aprobacion acto : Bool) => acto = true
    let experimenta := fun mundo sujeto acto => existe mundo sujeto ∧ acto = true
    (∀ j, correcto j true ∧ ¬ correcto j false) ∧
    (∀ m s a, experimenta m s a → existe m s ∧ universo m ∧ ∀ j, correcto j a) ∧
    experimenta false false true ∧ universo true ∧ ¬ existe true false ∧
    ((∀ m, universo m → ∃ s, experimenta m s true) ↔ hayRelevo = true) := by
  cases hayRelevo <;> decide

-- «posible» significa que cabe una vivencia directa de la validez moral.
-- Todo certificado aceptado para esa proposición debe ser correcto. Aun si
-- la vivencia fuera imposible, dos reglas pueden coincidir en el juicio
-- actual y discrepar sobre la vigencia del deber al variar la aprobación.
theorem sin_prueba_de_vivencia_no_fija_objetividad {P : Type} {posible : Prop}
    (certifica : P → Prop) (correcto : ∀ p, certifica p → posible)
    (inaccesible : ¬ posible) :
    (¬ ∃ p, certifica p) ∧
      ∃ fija convencional : Bool → Bool → Prop,
        (∀ a, fija a true ↔ convencional a true) ∧
        (∀ j, fija true j ∧ ¬ fija false j) ∧
        (∀ j, ∃ a, convencional a j) ∧ (¬ ∃ a, ∀ j, convencional a j) := by
  refine ⟨fun ⟨p, h⟩ => inaccesible (correcto p h),
    fun a _ => a = true, fun a j => a = j, fun _ => Iff.rfl,
    fun _ => ⟨rfl, Bool.noConfusion⟩, fun j => ⟨j, rfl⟩, ?_⟩
  rintro ⟨a, h⟩
  exact Bool.noConfusion ((h false).symm.trans (h true))

-- Un testigo relata qué acción vivió como debida y un receptor recupera ese
-- contenido. La fidelidad vale para ambos mensajes posibles. En el juicio
-- actual, incluso concedemos que la acción comunicada es efectivamente debida.
theorem testimonio_comprendido_no_identifica_objetividad {Mensaje : Type}
    (relata : Bool → Mensaje) (interpreta : Mensaje → Bool)
    (fidelidad : ∀ a, interpreta (relata a) = a) (vivido : Bool) :
    let mensaje := relata vivido
    let debe := fun (fijo aprobacion accion : Bool) => accion = (if fijo then vivido else aprobacion)
    interpreta mensaje = vivido ∧ (∀ fijo, debe fijo vivido (interpreta mensaje)) ∧
      ¬ ∃ criterio : Mensaje → Prop, ∀ fijo,
        criterio mensaje ↔ ∃ accion, ∀ aprobacion, debe fijo aprobacion accion := by
  refine ⟨fidelidad vivido, ?_, ?_⟩
  · intro fijo
    cases fijo <;> exact fidelidad vivido
  · rintro ⟨criterio, distingue⟩
    have acepta := (distingue true).mpr ⟨vivido, fun _ => rfl⟩
    obtain ⟨accion, estable⟩ := (distingue false).mp acepta
    exact Bool.noConfusion ((estable false).symm.trans (estable true))

-- Un mismo juicio acerca del mismo aviso. El código de la persona indica si
-- su criterio exige avisar. Entender tiene una prueba pública: distinguir
-- obligación y negación de obligación y anticipar el veredicto de ambas partes.
-- true designa la afirmación y false su negación, no la prohibición de avisar.
theorem comprension_mutua_con_validez_subjetiva :
    let vale := fun (criterio afirma : Bool) => criterio = afirma
    let interpreta := fun (_oyente criterio afirma : Bool) => criterio == afirma
    (∀ oyente criterio afirma, interpreta oyente criterio afirma = true ↔ vale criterio afirma) ∧
      (∀ oyente criterio afirma, interpreta oyente criterio (!afirma) = !(interpreta oyente criterio afirma)) ∧
      vale true true ∧ ¬ vale false true ∧ (¬ ∃ afirma, ∀ criterio, vale criterio afirma) := by
  decide

end Estudio07
