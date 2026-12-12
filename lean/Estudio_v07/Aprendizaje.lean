import Mathlib.Data.Finset.Card
import Estudio_v07.Fundamentos
import Estudio_v06.Prudencia
import Estudio_v07.NoAgresion

namespace Estudio07

-- El par registra respaldos a permitir y prohibir un acto en un contexto.
-- Una memoria implícita R puede ser un estado interno sin sintaxis de reglas.
structure Dictamen where
  permite : Bool
  prohibe : Bool
  deriving DecidableEq

structure Intuicion (C R K : Type) where
  memoria : R
  indicio : C → K
  interpretar : R → K → Dictamen

def juicio {C R K} (i : Intuicion C R K) (c : C) := i.interpretar i.memoria (i.indicio c)

-- La política puede seguir o desoír un mismo juicio. El desenlace depende del
-- mundo de ejecución y de la acción efectivamente tomada.
def desenlace {C R K A Y : Type} (i : Intuicion C R K) (politica : Dictamen → A)
    (efecto : C → A → Y) (c : C) := efecto c (politica (juicio i c))

def memoriaEjemplo (revision : Bool) : Intuicion Bool Bool Bool :=
  ⟨revision, id, fun r c => ⟨c, c && !r⟩⟩

theorem conflicto_laguna_y_decision :
    juicio (memoriaEjemplo false) true = ⟨true, true⟩ ∧
    juicio (memoriaEjemplo false) false = ⟨false, false⟩ ∧
    juicio (memoriaEjemplo true) true = ⟨true, false⟩ ∧
    desenlace (memoriaEjemplo true) Dictamen.permite (fun _ a => a) true ≠
    desenlace (memoriaEjemplo true) (fun _ => false) (fun _ a => a) true := by decide

-- Canales tipados por el dato transmitido. No se impone fidelidad ni eficacia.
structure Formacion (G P R E Cultura : Type) where
  predisponer : G → P
  iniciar : P → R
  aprender : R → E → R
  transmitir : R → Cultura
  incorporar : R → Cultura → R
  razonar : R → R

-- Para señales fuera del dominio observado basta una salida por defecto.
-- Un representante es necesario para la construcción clásica sólo si hay casos.
theorem compresion_exacta {C K Y : Type} (senal : C → K) (referencia : C → Y) (defecto : Y) :
    (∃ tabla : K → Y, ∀ c, tabla (senal c) = referencia c) ↔
    ∀ c d, senal c = senal d → referencia c = referencia d := by
  constructor
  · rintro ⟨tabla, h⟩ c d hc
    exact (h c).symm.trans ((congrArg tabla hc).trans (h d))
  · classical
    intro uniforme
    let tabla (k : K) := if h : ∃ c, senal c = k then referencia h.choose else defecto
    refine ⟨tabla, fun c => ?_⟩
    have h : ∃ d, senal d = senal c := ⟨c, rfl⟩
    simpa [tabla, h] using uniforme h.choose c h.choose_spec

-- Dos hipótesis deterministas sobre el juicio, fijadas antes de observar:
-- seguir el indicio o seguir el rasgo relevante según una referencia externa.
-- Un ensayo distingue ambas cuando el lector puede identificar la hipótesis
-- a partir de su único veredicto, sea cual sea la que lo haya producido.
theorem contraste_de_dos_explicaciones {C : Type} (indicio referencia : C → Bool)
    (ensayable : C → Prop) :
    (∃ c, ensayable c ∧ ∃ lector : Bool → Bool,
      lector (indicio c) = false ∧ lector (referencia c) = true) ↔
    ∃ c, ensayable c ∧ indicio c ≠ referencia c := by
  constructor
  · rintro ⟨c, disponible, lector, hi, hr⟩
    refine ⟨c, disponible, fun iguales => ?_⟩
    rw [iguales, hr] at hi
    contradiction
  · rintro ⟨c, disponible, distintos⟩
    refine ⟨c, disponible, fun respuesta => respuesta == referencia c, ?_, ?_⟩
    · simp [distintos]
    · simp

-- En ambas escenas se ve el mismo gesto. Abrir la puerta realiza el fin de
-- la persona exactamente en la escena en que quiere entrar. La respuesta
-- usa un código binario fijo. Se pregunta qué información debe conservar.
theorem preguntar_distingue_las_dos_escenas :
    let impresion := fun _ : Bool => true
    (impresion true = true ∧ impresion false ≠ false) ∧
    (¬ ∃ leer : Bool → Bool, ∀ quiere : Bool, leer (impresion quiere) = quiere) ∧
    (∀ respuesta : Bool → Bool,
      (∃ leer : Bool → Bool, ∀ quiere, leer (respuesta quiere) = quiere) ↔
      respuesta false ≠ respuesta true) := by
  refine ⟨⟨rfl, by decide⟩, ?_, ?_⟩
  · rintro ⟨leer, exacta⟩
    exact Bool.noConfusion ((exacta false).symm.trans (exacta true))
  · intro respuesta
    constructor
    · rintro ⟨leer, exacta⟩ iguales
      exact Bool.noConfusion ((exacta false).symm.trans ((congrArg leer iguales).trans (exacta true)))
    · intro distintos
      refine ⟨fun r => r == respuesta true, ?_⟩
      intro quiere
      cases quiere <;> simp [distintos]

-- Duda relativa a una cuestión, con dos posibilidades efectivas en la misma
-- clase informativa. Para interpretarla como duda sabida, el agente debe tener
-- acceso a esa clase y reconocer qué respuestas atribuye a sus posibilidades.
def CuestionAbierta {S O : Type} (senal : S → O) (criterio : S → Bool) (s : S) : Prop :=
  ∃ a b, senal a = senal s ∧ senal b = senal s ∧ criterio a ≠ criterio b

theorem duda_reconocible {S O : Type} (senal : S → O) (criterio : S → Bool) (s : S) :
    CuestionAbierta senal criterio s ↔ PNA.Certifica senal (CuestionAbierta senal criterio) s := by
  constructor
  · rintro ⟨a, b, ha, hb, difieren⟩ t ht
    exact ⟨a, b, ha.trans ht.symm, hb.trans ht.symm, difieren⟩
  · exact fun h => h s rfl

-- Una revisión respeta la evidencia concluyente si adopta todo veredicto que
-- valga en cada escenario aún compatible. Ante evidencia mixta se dejan libres
-- otras formas de comparar las opciones o de graduar la confianza.
theorem cuando_es_necesario_rectificar {S O : Type} (senal : S → O)
    (criterio : S → Bool) (s : S) (intuicion : Bool) :
    (∀ revisado : Bool, (∀ v, PNA.Certifica senal (fun t => criterio t = v) s →
      revisado = v) → revisado ≠ intuicion) ↔
    PNA.Certifica senal (fun t => criterio t = !intuicion) s := by
  constructor
  · intro obliga t compatible
    have distinto := obliga (criterio t) (fun _ prueba => prueba t compatible)
    cases intuicion <;> cases h : criterio t <;> simp_all
  · intro prueba revisado respeta
    rw [respeta (!intuicion) prueba]
    cases intuicion <;> decide

-- Antes no se distinguía ningún estado. Ahora se conoce el primer componente,
-- pero la respuesta pertinente está en el segundo y sigue abierta en cada caso.
theorem dato_nuevo_sin_resolver_la_duda :
    let antes := fun _ : Bool × Bool => ()
    let ahora := fun s : Bool × Bool => s.1
    antes (false, false) = antes (true, false) ∧ ahora (false, false) ≠ ahora (true, false) ∧
    ∀ s, CuestionAbierta ahora Prod.snd s := by
  refine ⟨rfl, by decide, ?_⟩
  intro s
  exact ⟨(s.1, false), (s.1, true), rfl, rfl, (by decide : false ≠ true)⟩

-- El estado incluye lo ya ejecutado. Cada continuación tiene opciones
-- disponibles y efectos que pueden depender del estado. La reserva sólo
-- completa la política en señales que no se llegan a observar.
theorem continuacion_segun_lo_observado {S O A Y : Type} (senal : S → O)
    (disponible : S → A → Prop) (efecto : S → A → Y) (meta : S → Y) (reserva : A) :
    (∃ plan : O → A, ∀ s, disponible s (plan (senal s)) ∧ efecto s (plan (senal s)) = meta s) ↔
    ∀ s, ∃ a, ∀ t, senal t = senal s → disponible t a ∧ efecto t a = meta t := by
  constructor
  · rintro ⟨plan, cumple⟩ s
    exact ⟨plan (senal s), fun t ht => ht ▸ cumple t⟩
  · classical
    intro compatible
    let sirve := fun o a => ∀ t, senal t = o → disponible t a ∧ efecto t a = meta t
    let plan := fun o => if h : ∃ a, sirve o a then h.choose else reserva
    refine ⟨plan, ?_⟩
    intro s
    have h : ∃ a, sirve (senal s) a := compatible s
    simpa only [plan, dif_pos h] using h.choose_spec s rfl

-- Al preparar una copia, consultar al titular puede revelar si quiere mostrar
-- la anotación. «Visible» registra si alguna vez quedó expuesta al destinatario.
-- Corregir el borrador es posible hasta que se muestra. La respuesta es fiel.
theorem rectificacion_antes_de_mostrar (consulta yaVisible : Bool) :
    let senal := fun quiere : Bool => if consulta then some quiere else none
    (∃ incluir : Option Bool → Bool, ∀ quiere : Bool,
      (yaVisible || incluir (senal quiere)) = quiere) ↔ consulta = true ∧ yaVisible = false := by
  dsimp only
  constructor
  · rintro ⟨incluir, cumple⟩
    have negativa := cumple false
    have positiva := cumple true
    cases consulta <;> cases yaVisible <;> simp_all
  · rintro ⟨rfl, rfl⟩
    exact ⟨fun aviso => aviso.getD true, fun _ => rfl⟩

-- Borrador privado ya autorizado: dos preparaciones editables, con o sin nota.
-- La pérdida 0/1 sólo mide el desajuste respecto de la preferencia del momento.
-- Al entregar se añade una condición independiente: mostrar exige autorización.
private def desajusteCopia (quiere incluye : Bool) : Nat := if quiere = incluye then 0 else 1

theorem prudencia_al_preparar_y_al_entregar :
    (∀ borrador : Bool, Estudio06.Prudente Estudio06.disponible Estudio06.disponible
      (fun _ => True) desajusteCopia borrador) ∧
    (∀ respuesta entrega : Bool,
      Estudio06.Prudente Estudio06.disponible (fun incluye => incluye = true → respuesta = true)
        (fun quiere => quiere = respuesta) desajusteCopia entrega ↔ entrega = respuesta) := by
  unfold Estudio06.Prudente Estudio05.Admissible Estudio06.disponible desajusteCopia
  decide

-- Dos historias que pueden llegar a la misma entrega. La pregunta retrospectiva
-- es si la intuición sobre la voluntad inicial acertó en su propio momento.
theorem cuando_la_respuesta_final_identifica_el_acierto {H : Type}
    (antes ahora : H → Bool) (intuicion : Bool) :
    (∃ leer : Bool → Bool, ∀ h, leer (ahora h) = (antes h == intuicion)) ↔
    ∀ h k, ahora h = ahora k → antes h = antes k := by
  rw [compresion_exacta ahora (fun h => antes h == intuicion) false]
  constructor
  · intro uniforme h k iguales
    have coincide := uniforme h k iguales
    cases intuicion <;> cases a : antes h <;> cases b : antes k <;> simp_all
  · intro uniforme h k iguales
    rw [uniforme h k iguales]

-- La persona puede haber querido incluir la nota o haberla rechazado desde
-- el inicio. En ambos casos ahora dice «no» y se entrega sin la nota.
theorem dos_historias_de_una_rectificacion :
    let actual := fun _ : Bool => false
    (∀ inicial : Bool, actual inicial ≠ true) ∧
    ¬ ∃ leer : Bool → Bool, ∀ inicial : Bool, leer (actual inicial) = (inicial == true) := by
  refine ⟨fun _ => (by decide : false ≠ true), ?_⟩
  rintro ⟨leer, exacta⟩
  exact Bool.noConfusion ((exacta false).symm.trans (exacta true))

-- Mínimo exacto de errores para un solo indicio compartido por expedientes
-- de resultados opuestos. Son recuentos en la muestra, sin supuesto de justicia.
def fallos (requierenSi requierenNo : Nat) (respondeSi : Bool) :=
  if respondeSi then requierenNo else requierenSi

theorem error_minimo_por_indicio (si no : Nat) :
    (∀ b, min si no ≤ fallos si no b) ∧
    ∃ b, fallos si no b = min si no := by
  constructor
  · intro b
    cases b
    · exact min_le_left _ _
    · exact min_le_right _ _
  · by_cases h : si ≤ no
    · exact ⟨false, (min_eq_left h).symm⟩
    · exact ⟨true, (min_eq_right (Nat.le_of_not_ge h)).symm⟩

-- Error relativo a una referencia fija. Cada observación acertada corrige un
-- error pendiente sin introducir otro; el estado sin errores es absorbente.
theorem convergencia_acotada {C : Type} [DecidableEq C] (errores : Nat → Finset C)
    (reposo : ∀ t, errores t = ∅ → errores (t+1) = ∅)
    (revision : ∀ t, errores t ≠ ∅ →
      ∃ c ∈ errores t, errores (t+1) = (errores t).erase c) :
    ∀ t, (errores 0).card ≤ t → errores t = ∅ := by
  have cota (t : Nat) : (errores t).card ≤ (errores 0).card - t := by
    induction t with
    | zero => simp
    | succ t ih =>
      by_cases h : errores t = ∅
      · simp [reposo t h]
      · obtain ⟨c, hc, paso⟩ := revision t h
        have menor := Finset.card_erase_lt_of_mem hc
        rw [paso]
        omega
  intro t ht
  apply Finset.card_eq_zero.mp
  have := cota t
  omega

-- La historia puede fijar una creencia ajena a la elección actual y errónea.
-- La mera presencia de un antecedente tampoco fuerza esa independencia.
def heredar (ancestral _eleccion : Bool) := ancestral
def revisar (ancestral decision : Bool) := ancestral != decision

theorem historia_y_error :
    (∀ eleccion : Bool, heredar false eleccion ≠ true) ∧
    (∀ a b : Bool, heredar false a = heredar false b) ∧
    revisar false false ≠ revisar false true := by decide

-- Dos casos idénticos salvo etiqueta. Reparar un error puede crear asimetría.
def erroresDos (a b : Bool) : Nat := a.toNat + b.toNat

theorem correccion_parcial_rompe_simetria :
    erroresDos false true < erroresDos true true ∧
    (fun _ : Bool => true) true = (fun _ : Bool => true) false ∧
    (fun i : Bool => i) true ≠ (fun i : Bool => i) false := by decide

-- Una actualización sin contraste conserva el desacuerdo inicial indefinidamente.
theorem desacuerdo_persistente :
    ∃ a b : Nat → Bool, (∀ t, a (t+1) = a t ∧ b (t+1) = b t) ∧ ∀ t, a t ≠ b t :=
  ⟨fun _ => false, fun _ => true, fun _ => ⟨rfl, rfl⟩, fun _ => Bool.noConfusion⟩

-- Modelo de selección discreta. G tiene dos variantes, ambas heredables;
-- la más fecunda induce el único veredicto erróneo ante el caso de prueba.
def descendientes (g : Bool) (n : Nat) := if g then 2*n else n
def frecuenciaDeError (nSin nCon : Nat) (juicio : Bool → Bool) (ref : Bool) :=
  (if juicio false = ref then 0 else nSin) + (if juicio true = ref then 0 else nCon)

theorem seleccion_contra_referencia (n : Nat) (hn : 0 < n) :
    2 * frecuenciaDeError (descendientes false n) (descendientes true n) id false >
    descendientes false n + descendientes true n := by
  simp [descendientes, frecuenciaDeError]
  omega

-- Mismas ocasiones posteriores con y sin exposición al ejemplo. Cada conjunto
-- contiene las que dan lugar a una buena acción según una referencia fija.
-- La acción del modelo queda fuera de ambos recuentos.
theorem balance_del_ejemplo {I : Type} [DecidableEq I] (sin con : Finset I) :
    sin.card < con.card ↔ (sin \ con).card < (con \ sin).card := by
  have antes := Finset.card_sdiff_add_card_inter sin con
  have despues := Finset.card_sdiff_add_card_inter con sin
  rw [Finset.inter_comm con sin] at despues
  rw [← antes, ← despues]
  exact Nat.add_lt_add_iff_right

-- El modelo intervino ante una ayuda aceptada. En la ocasión posterior la
-- referencia distingue aceptación y rechazo. El testigo puede copiar el gesto,
-- ignorarlo o haber decidido ya actuar así.
theorem imitar_ayuda_segun_el_contexto :
    let adecuada := fun (acepta interviene : Bool) => interviene = acepta
    let decide := fun (observa imita yaIba : Bool) => yaIba || (observa && imita)
    adecuada true true ∧
      (∀ acepta imita yaIba,
        (¬ adecuada acepta (decide false imita yaIba) ∧ adecuada acepta (decide true imita yaIba))
          ↔ acepta = true ∧ imita = true ∧ yaIba = false) ∧
      (adecuada false (decide false true false) ∧ ¬ adecuada false (decide true true false)) := by
  decide

-- Ocasiones comparables valoradas con el mismo criterio binario. Incluso
-- conocer todo el pasado hasta hoy deja abiertas dos continuaciones opuestas.
theorem acto_bueno_admite_dos_continuaciones (registro : Nat → Bool) (hoy : Nat)
    (acto : registro hoy = true) :
    ∃ sigue recae : Nat → Bool,
      (∀ t, t ≤ hoy → sigue t = registro t ∧ recae t = registro t) ∧
      (∀ t, hoy ≤ t → sigue t = true) ∧ (∀ t, hoy < t → recae t = false) := by
  refine ⟨fun t => if t ≤ hoy then registro t else true,
    fun t => if t ≤ hoy then registro t else false, ?_, ?_, ?_⟩
  · intro t h
    exact ⟨if_pos h, if_pos h⟩
  · intro t h
    by_cases pasado : t ≤ hoy
    · exact (if_pos pasado).trans ((congrArg registro (Nat.le_antisymm pasado h)).trans acto)
    · exact if_neg pasado
  · exact fun _ h => if_neg (Nat.not_le_of_lt h)

-- Se conserva la tabla de consecuencias de v0.6. Los pesos cuentan escenarios
-- equiprobables. Comparar sumas equivale a comparar pérdidas esperadas si su
-- suma es positiva. La señal revela el estado antes de una decisión reversible.
def cargaPrevista (ordinarios excepciones : Nat) (plan : Bool → Bool) : Nat :=
  ordinarios * Estudio06.perdida false (plan false) + excepciones * Estudio06.perdida true (plan true)

theorem valor_de_descubrir_la_excepcion (ordinarios excepciones : Nat) :
    let actua := cargaPrevista ordinarios excepciones (fun _ => true)
    let omite := cargaPrevista ordinarios excepciones (fun _ => false)
    let informado := cargaPrevista ordinarios excepciones Bool.not
    (actua ≤ omite ↔ 3 * excepciones ≤ 5 * ordinarios) ∧
      min actua omite = informado + min (5 * ordinarios) (3 * excepciones) ∧
      Estudio06.perdida true false < Estudio06.perdida true true := by
  change (ordinarios * 0 + excepciones * 4 ≤ ordinarios * 5 + excepciones * 1 ↔ _) ∧
    min (ordinarios * 0 + excepciones * 4) (ordinarios * 5 + excepciones * 1) =
      ordinarios * 0 + excepciones * 1 + _ ∧ 1 < 4
  simp only [Nat.mul_zero, Nat.zero_add, Nat.mul_one, Nat.mul_comm ordinarios,
    Nat.mul_comm excepciones]
  omega

-- Cada rama recoge la pérdida de cada una de dos opciones bajo una señal.
-- Los valores ya incorporan el peso de la rama. Se conservan las opciones,
-- la población de escenarios y la valoración de sus consecuencias.
theorem suma_menor_por_alguna_rama {S : Type} (f g : S → Nat)
    (orden : ∀ s, f s ≤ g s) (ramas : List S) :
    (ramas.map f).sum ≤ (ramas.map g).sum ∧
      ((ramas.map f).sum < (ramas.map g).sum ↔ ∃ s ∈ ramas, f s < g s) := by
  induction ramas with
  | nil => simp
  | cons s resto ih =>
    obtain ⟨leResto, ltResto⟩ := ih
    have leRama := orden s
    have paso : f s + (resto.map f).sum < g s + (resto.map g).sum ↔
        f s < g s ∨ (resto.map f).sum < (resto.map g).sum := by omega
    constructor
    · exact Nat.add_le_add leRama leResto
    · simp [paso, ltResto]

theorem cuando_importa_conocer_la_senal (ramas : List (Nat × Nat)) :
    (ramas.map (fun r => min r.1 r.2)).sum <
        min (ramas.map Prod.fst).sum (ramas.map Prod.snd).sum ↔
      (∃ r ∈ ramas, r.1 < r.2) ∧ (∃ r ∈ ramas, r.2 < r.1) := by
  have frentePrimera := (suma_menor_por_alguna_rama
    (fun r : Nat × Nat => min r.1 r.2) Prod.fst (fun _ => min_le_left _ _) ramas).2
  have frenteSegunda := (suma_menor_por_alguna_rama
    (fun r : Nat × Nat => min r.1 r.2) Prod.snd (fun _ => min_le_right _ _) ramas).2
  simp only [lt_min_iff, frentePrimera, frenteSegunda, min_lt_iff, lt_self_iff_false,
    false_or, or_false, and_comm]

-- Avisar evita pérdida por necesidad desatendida; un aviso redundante causa
-- una molestia. Cada pérdida se multiplica por la frecuencia de su estado.
-- La conducta observada por sí sola puede ocultar qué factor cambió.
def favoreceAvisar (necesidad cubierta pesoAlivio pesoMolestia : Nat) : Prop :=
  cubierta * pesoMolestia < necesidad * pesoAlivio

theorem invertir_eleccion_no_identifica_la_razon :
    (∀ n c a m, favoreceAvisar n c a m ↔ favoreceAvisar a m n c) ∧
      (¬ favoreceAvisar 1 2 1 1 ∧ favoreceAvisar 2 1 1 1) ∧
      (¬ favoreceAvisar 1 1 1 2 ∧ favoreceAvisar 1 1 2 1) := by
  refine ⟨fun n c a m => ?_, ?_⟩
  · simp only [favoreceAvisar, Nat.mul_comm c m, Nat.mul_comm n a]
  · unfold favoreceAvisar
    decide

end Estudio07
