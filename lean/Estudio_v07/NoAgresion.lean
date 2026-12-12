import Estudio_v06.Justicia

namespace Estudio07.PNA

-- La señal representa toda la información admitida. El criterio puede ser
-- cualquier predicado sobre el estado. Su elección se hace fuera de la definición.
def Certifica {S O : Type} (senal : S → O) (criterio : S → Prop) (s : S) : Prop :=
  ∀ t, senal t = senal s → criterio t

theorem inaccesibilidad_exacta {S O : Type} (senal : S → O) (mejora : S → Prop) :
    (∀ s, ¬ Certifica senal mejora s) ↔
    ∀ s, ∃ t, senal t = senal s ∧ ¬ mejora t := by
  classical
  constructor
  · intro h s
    apply Classical.byContradiction
    intro ausente
    apply h s
    intro t ht
    apply Classical.byContradiction
    intro falla
    exact ausente ⟨t, ht, falla⟩
  · intro h s certificado
    obtain ⟨t, ht, falla⟩ := h s
    exact falla (certificado t ht)

-- Cuantificar sobre los permisos evita que el colapso se deba por accidente
-- a que una autoridad particular haya decidido prohibir todas las acciones.
theorem alcance_de_la_excepcion {A : Type} (invade bloquea consiente titulo certificado : A → Prop) :
    (∀ permite : A → Prop,
      Estudio06.NoAgresion invade bloquea consiente (fun a => titulo a ∨ certificado a) permite →
      Estudio06.NoAgresion invade bloquea consiente titulo permite) ↔
    ∀ a, (invade a ∨ bloquea a) → ¬ consiente a → certificado a → titulo a := by
  constructor
  · intro h a intervencion sinConsentimiento prueba
    exact h certificado (fun _ hx _ _ => Or.inr hx) a prueba intervencion sinConsentimiento
  · intro h permite regla a permiso intervencion sinConsentimiento
    exact (regla a permiso intervencion sinConsentimiento).elim id (h a intervencion sinConsentimiento)

-- Dos personas, dos estados indistinguibles y un horizonte fijo. La referencia
-- conserva (2,2). La intervención sustituye la asignación pese al rechazo de B.
private def reparto (s : Bool) : Nat × Nat := (if s then 5 else 4, 1)
private def suma (a b : Nat) := a + b

theorem mejora_certificable_con_perdedor :
    (∀ a b, suma a b = suma b a) ∧ reparto false ≠ reparto true ∧
    ∀ s : Bool, Certifica (fun _ : Bool => ()) (fun t =>
      let (a, b) := reparto t
      suma 2 2 < suma a b ∧ 2 < a ∧ b < 2 ∧ a + 4*b < 2 + 4*2) s := by
  refine ⟨Nat.add_comm, by decide, ?_⟩
  intro _ t _
  cases t <;> decide

-- Cuando la información no permite ordenar las opciones en ningún sentido,
-- dos reglas de permiso distintas siguen siendo compatibles con la misma señal.
theorem duda_bilateral {s : Bool} :
    ¬ Certifica (fun _ : Bool => ()) (fun t => t = true) s ∧
    ¬ Certifica (fun _ : Bool => ()) (fun t => t = false) s := by
  constructor
  · intro h
    exact Bool.noConfusion (h false rfl)
  · intro h
    exact Bool.noConfusion (h true rfl)

-- La persona puede formular un sí o un no. La otra parte elige p.
-- El resultado es la decisión registrada o ejecutada, no el juicio interior.
theorem veto_efectivo {P : Type} (resultado : P → Bool → Bool) :
    (∀ p, resultado p false = false) ↔ ¬ ∃ p, resultado p false = true := by
  constructor
  · intro respeta h
    obtain ⟨p, hp⟩ := h
    rw [respeta p] at hp
    contradiction
  · intro h p
    cases hp : resultado p false with
    | false => rfl
    | true => exact (h ⟨p, hp⟩).elim

-- Dos facultades se describen por estrategias distintas, elegidas por cada
-- parte. Para garantizar un resultado, la estrategia ha de servir contra toda
-- elección ajena. La agencia garantizada es más exigente que la simple influencia.
def ControlPropio {X Y : Type} (resultado : X → Y → Bool) : Prop :=
  ∀ fin, ∃ x, ∀ y, resultado x y = fin

def ImposicionUnilateral {X Y : Type} (resultado : X → Y → Bool) : Prop :=
  ∃ fin y, ∀ x, resultado x y = fin

theorem control_excluye_imposicion {X Y : Type} (resultado : X → Y → Bool)
    (control : ControlPropio resultado) : ¬ ImposicionUnilateral resultado := by
  rintro ⟨fin, y, fija⟩
  obtain ⟨x, garantiza⟩ := control (!fin)
  have imposible := (fija x).symm.trans (garantiza y)
  cases fin <;> contradiction

-- Si el acuerdo entre las dos señales decide el resultado, cada parte influye.
-- Ninguna puede garantizar por sí sola ni el sí ni el no.
theorem ausencia_de_imposicion_sin_control :
    let acuerdo := fun x y : Bool => x == y
    ¬ ImposicionUnilateral acuerdo ∧ ¬ ControlPropio acuerdo := by
  dsimp only
  constructor
  · rintro ⟨fin, y, fija⟩
    have iguales := (fija y).trans (fija (!y)).symm
    cases y <;> contradiction
  · intro control
    obtain ⟨x, fija⟩ := control true
    have h := fija (!x)
    cases x <;> contradiction

-- La persona distingue dos hechos y acierta en ambos aun cuando se le imponga
-- el resultado. Una institución que siempre dice «no» tampoco permite elegir.
theorem juicio_y_ejecucion_separables :
    ∃ (juicio : Bool → Bool) (ejecutar : Bool → Bool → Bool),
      (∀ s, juicio s = s) ∧ juicio false ≠ juicio true ∧
      (∀ s, ejecutar true (juicio s) = true) ∧
      ejecutar false false = false ∧ ejecutar false true ≠ true := by
  exact ⟨id, fun impuesto _ => impuesto, fun _ => rfl, by decide,
    fun _ => rfl, rfl, by decide⟩

-- Agencia instrumental elemental con una dimensión sin cota uniforme.
theorem fines_sin_cota :
    ∃ plan : Nat → Nat, (∀ fin, plan fin = fin) ∧ ∀ cota, ∃ fin, cota < plan fin :=
  ⟨id, fun _ => rfl, fun cota => ⟨cota + 1, Nat.lt_succ_self cota⟩⟩

-- Los dos participantes comparten una regla que asigna la última palabra.
-- Su única entrada es quién asumiría el compromiso personal. Se exige que
-- renombrar a las personas también renombre a quien decide.
theorem atribuciones_simetricas (decisor : Bool → Bool) :
    (∀ b, decisor (!b) = !(decisor b)) ↔
    (∀ b, decisor b = b) ∨ (∀ b, decisor b = !b) := by
  constructor
  · intro simetria
    have otro : decisor true = !(decisor false) := simetria false
    cases base : decisor false with
    | false =>
      left
      rw [base] at otro
      intro b
      cases b
      · exact base
      · exact otro
    | true =>
      right
      rw [base] at otro
      intro b
      cases b
      · exact base
      · exact otro
  · rintro (propia | ajena) b
    · rw [propia (!b), propia b]
    · rw [ajena (!b), ajena b]

end Estudio07.PNA
