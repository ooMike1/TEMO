import Estudio_v04
import Estudio_v05

namespace Estudio06

-- «supera a c» expresa un juicio concluyente sobre a frente a c.
abbrev Cobertura {A : Type} (f mala : A → Prop) (supera : A → A → Prop) :=
  ∀ c, f c → mala c → ∃ a, f a ∧ supera a c

-- Caracterización relativa a un menú y una relación dados, para TODA elección.
theorem cobertura_exacta {A : Type} (f mala : A → Prop) (supera : A → A → Prop)
    (resolver : ∀ c, (∃ a, f a ∧ supera a c) ∨ ¬ (∃ a, f a ∧ supera a c)) :
    Cobertura f mala supera ↔
      ∀ c, f c → Estudio05.PracticalCoherence f supera c → ¬ mala c := by
  constructor
  · intro cub c fc coherente
    exact Estudio05.moral_choice_conditional coherente (cub c fc)
  · intro seguro c fc mc
    rcases resolver c with testigo | ninguno
    · exact testigo
    · exact False.elim (seguro c fc (fun a fa mejor => ninguno ⟨a, fa, mejor⟩) mc)

-- Una objeción dirigida identifica a un afectado. Su validez es una entrada normativa.
abbrev RetiraQuejas {A I : Type} (q : A → I → Prop) (a c : A) :=
  (∀ i, q a i → q c i) ∧ ∃ i, q c i ∧ ¬ q a i

theorem integridad_por_reparacion {A I : Type} {f mala : A → Prop}
    {q : A → I → Prop} {supera : A → A → Prop} {c : A}
    (coherente : Estudio05.PracticalCoherence f supera c)
    (reparable : mala c → ∃ a, f a ∧ RetiraQuejas q a c)
    (prioridad : ∀ a, f a → RetiraQuejas q a c → supera a c) : ¬ mala c := by
  apply Estudio05.moral_choice_conditional coherente
  intro mc
  obtain ⟨a, fa, retira⟩ := reparable mc
  exact ⟨a, fa, prioridad a fa retira⟩

abbrev material (a : Bool) := (Estudio05.tradeoff a).experience
abbrev queja (_i a : Bool) := a = true
abbrev conoceMala (a : Bool) := a = true
abbrev juicioMaterial (a c : Bool) := material c < material a

-- Clasificación conocida exacta, quejas invariantes entre pacientes, preferencia
-- estricta por la ganancia y elección óptima para ese fin. La alternativa existe.
theorem informado_prefiere_ganancia :
    (∀ a i, conoceMala a ↔ queja i a) ∧
    (∀ a i j, queja i a ↔ queja j a) ∧
    RetiraQuejas (fun a i => queja i a) false true ∧
    (∀ a : Bool, material a ≤ material true) ∧ juicioMaterial true false ∧
    Estudio05.PracticalCoherence (fun _ => True) juicioMaterial true ∧
    conoceMala true := by
  unfold Estudio05.PracticalCoherence
  decide

-- Conocer exactamente la relación de dominancia evita atribuir conocimiento
-- de todas las comparaciones, incluso de las falsas, al agente del intercambio.
theorem dominancia_con_conocimiento_exacto :
    Estudio05.RespectsDominance (fun _ : Bool => True) Estudio05.tradeoff
      (fun a c => Estudio05.Better (Estudio05.tradeoff a) (Estudio05.tradeoff c)) true := by
  intro a fa superior _
  exact Estudio05.dominance_allows_moral_tradeoff a fa superior trivial

-- Pesos de un solo decisor en una representación cardinal ESTIPULADA.
-- Se conservan exactamente los dos perfiles de v0.5. En caso de empate,
-- la coherencia que sólo excluye inferioridad estricta permite ambas acciones.
def puntuacion (wm wi : Nat) (a : Bool) :=
  wm * material a + wi * (Estudio05.tradeoff a).integrity

theorem umbral_integridad (wm wi : Nat) :
    (puntuacion wm wi true < puntuacion wm wi false ↔ wm < wi) ∧
    (puntuacion wm wi true = puntuacion wm wi false ↔ wm = wi) := by
  change (wm * 3 + wi * 0 < wm * 1 + wi * 2 ↔ wm < wi) ∧
    (wm * 3 + wi * 0 = wm * 1 + wi * 2 ↔ wm = wi)
  constructor <;> constructor <;> intro h <;> omega

-- Derecho negativo frente a un obligado concreto. La comparación sólo transfiere
-- una protección si el perfil justificativo es igual y existe un caso protegido.
theorem extiende_proteccion {Caso Perfil : Type} {p : Caso → Perfil}
    {protegido : Caso → Prop} {base otro : Caso} (sim : Estudio.Invariant p protegido)
    (igual : p base = p otro) (ancla : protegido base) : protegido otro :=
  (sim base otro igual).mp ancla

theorem autonomia_sin_ancla :
    (∀ i : Bool, Estudio05.Will Estudio05.constrained ∧
      ¬ (fun _ : Bool => False) i) ∧
    Estudio.Invariant (fun _ : Bool => ()) (fun _ => False) := by
  constructor
  · intro i
    exact ⟨Estudio05.will_without_execution_or_right.1, fun h => h⟩
  · intro _ _ _
    exact Iff.rfl

-- Los estados accesibles son deliberaciones posibles del MISMO agente.
-- Las dos escalas ordinales se comparan por separado, siempre dentro de cada persona.
abbrev PuedePreferirRenuncia {D A : Type} (accesible : D → Prop) (factible : A → Prop)
    (propio ajeno : A → Nat) (prefiere : D → A → A → Prop) :=
  ∃ d a b, accesible d ∧ factible a ∧ factible b ∧ propio a < propio b ∧
    ajeno b < ajeno a ∧ prefiere d a b

-- Si la preferencia sólo admite mejoras de bienestar propio, la capacidad queda
-- excluida en cualquier menú, aun cuando el agente conozca los efectos ajenos.
theorem interes_exclusivo_excluye_renuncia {D A : Type} {acc : D → Prop} {f : A → Prop}
    {propio ajeno : A → Nat} {pref : D → A → A → Prop}
    (soloPropio : ∀ d a b, acc d → pref d a b → propio b ≤ propio a) :
    ¬ PuedePreferirRenuncia acc f propio ajeno pref := by
  rintro ⟨d, a, b, hd, _, _, coste, _, hab⟩
  exact (Nat.not_lt_of_ge (soloPropio d a b hd hab)) coste

-- true = ayudar; false = seguir de largo. Ambas acciones son legítimas y posibles
-- en este menú ilustrativo. Las deliberaciones difieren en el fin que se prioriza.
def bienestarTestigo (ayuda : Bool) : Nat := if ayuda then 1 else 2
def bienestarPaciente (ayuda : Bool) : Nat := if ayuda then 1 else 0
abbrev prefiereSegunFin (priorizaPaciente a b : Bool) :=
  if priorizaPaciente then bienestarPaciente b < bienestarPaciente a
  else bienestarTestigo b < bienestarTestigo a

theorem capacidad_sin_preferencia_constante :
    PuedePreferirRenuncia (fun _ => True) (fun _ => True)
      bienestarTestigo bienestarPaciente prefiereSegunFin ∧
    prefiereSegunFin false false true ∧
    (∀ d : Bool, Estudio05.PracticalCoherence (fun _ => True) (prefiereSegunFin d) d) := by
  unfold Estudio05.PracticalCoherence
  decide

theorem coherencia_sin_capacidad_de_renuncia :
    Estudio05.PracticalCoherence (fun _ => True) (prefiereSegunFin false) false ∧
    ¬ PuedePreferirRenuncia (fun d => d = false) (fun _ => True)
      bienestarTestigo bienestarPaciente prefiereSegunFin := by
  unfold Estudio05.PracticalCoherence
  decide

-- La relación expresa el juicio de todas las razones en el momento de elegir.
-- La conclusión se refiere sólo a la integridad práctica de esa elección.
theorem elegir_contra_juicio_vigente {A : Type} {factible : A → Prop}
    {juicio : A → A → Prop} {debida elegida : A}
    (puede : factible debida) (vigente : juicio debida elegida) :
    ¬ Estudio05.PracticalCoherence factible juicio elegida :=
  fun coherente => coherente debida puede vigente

-- true = dar aviso; false = seguir de largo. El juicio inicial favorecía avisar.
-- Si se retira, el modelo deja las opciones empatadas. Omitir es siempre factible.
theorem omitir_aviso_segun_el_juicio_actual (puede mantiene : Bool) :
    Estudio05.PracticalCoherence
      (fun a : Bool => a = false ∨ puede = true)
      (fun a b => a = true ∧ b = false ∧ mantiene = true) false ↔
      ¬ (puede = true ∧ mantiene = true) := by
  cases puede <;> cases mantiene <;> unfold Estudio05.PracticalCoherence <;> decide

-- Bajo la premisa moral de que sólo avisar es correcto, alguien que juzga
-- preferible omitir y omite puede ser coherente con su propio juicio erróneo.
theorem coherencia_con_juicio_equivocado :
    Estudio05.PracticalCoherence (fun _ : Bool => True)
      (fun a b => a = false ∧ b = true) false ∧
    ¬ (fun accion : Bool => accion = true) false := by
  unfold Estudio05.PracticalCoherence
  decide

end Estudio06
