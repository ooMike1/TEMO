import Estudio_v08.Metodo
import Estudio_v07.NoAgresion

namespace Estudio08

-- Actuar en el instante t llega a tiempo si t + demora ≤ cierre, la misma
-- condición que la consulta eficaz de v0.7. A tiempo, el conflicto es el menor;
-- tarde, el mayor. Sólo se usa que el tardío es mayor, sin una escala común.
def conflicto (menor mayor demora cierre t : Nat) : Nat :=
  if t + demora ≤ cierre then menor else mayor

-- Esperar agrava el conflicto exactamente cuando ahora aún se llega a tiempo y
-- después ya no.
theorem esperar_agrava {menor mayor demora cierre ahora despues : Nat} (crece : menor < mayor) :
    conflicto menor mayor demora cierre ahora < conflicto menor mayor demora cierre despues ↔
      ahora + demora ≤ cierre ∧ cierre < despues + demora := by
  unfold conflicto
  split <;> split <;> omega

-- Una pérdida da, en cada caso, lo que se pierde si se actúa ya (true) o si se
-- espera (false). Un caso puede ser un estado del mundo o un par de estado y
-- persona. Esperar agrava en un caso si en él se pierde más esperando.
abbrev Agrava {X : Type} (perdida : X → Bool → Nat) (x : X) : Prop :=
  perdida x true < perdida x false

-- El plazo de dos niveles. El cierre depende de un estado del mundo que quien
-- decide puede no conocer del todo.
def plazo {S : Type} (menor mayor demora ahora despues : Nat) (cierre : S → Nat) (y : S) :
    Bool → Nat
  | true => conflicto menor mayor demora (cierre y) ahora
  | false => conflicto menor mayor demora (cierre y) despues

-- La tesis como premisa: si lo que se observa garantiza que esperar agrava, y
-- actuar ya es legítimo y de coste razonable, hay deber de actuar ya.
def PrevisionObliga {S O : Type} (senal : S → O) (perdida : S → Bool → Nat)
    (legitimo razonable debe : S → Prop) : Prop :=
  ∀ x, Estudio07.PNA.Certifica senal (Agrava perdida) x → legitimo x → razonable x → debe x

-- Alcance exacto, para cualquier pérdida: el deber de actuar pronto se sigue en
-- todos los regímenes que aceptan la tesis exactamente cuando esperar agrava en
-- cada estado compatible con lo observado, y el medio es legítimo y de coste
-- razonable. En el plazo de dos niveles, `esperar_agrava` dice cuándo agrava.
theorem cuando_prever_obliga_a_actuar_pronto {S O : Type} (senal : S → O)
    (perdida : S → Bool → Nat) (legitimo razonable : S → Prop) (s : S) :
    (∀ debe, PrevisionObliga senal perdida legitimo razonable debe → debe s) ↔
    (∀ y, senal y = senal s → Agrava perdida y) ∧ legitimo s ∧ razonable s :=
  alcance_por_regimen_minimo (PrevisionObliga senal perdida legitimo razonable)
    (fun x => Estudio07.PNA.Certifica senal (Agrava perdida) x ∧ legitimo x ∧ razonable x)
    (fun _ c l r => ⟨c, l, r⟩) (fun _ h x ⟨c, l, r⟩ => h x c l r) s

-- Prever un conflicto mayor no obliga si actuar ya no lo evita: el plazo se
-- cerró en el instante 0 y actuar en 1 llega tarde. El conflicto mayor es seguro.
theorem prever_sin_que_sirva :
    ¬ ∀ debe, PrevisionObliga (fun _ : Unit => ()) (plazo 0 1 1 1 2 fun _ => 0)
      (fun _ => True) (fun _ => True) debe → debe () :=
  fun h => h (fun _ => False) fun _ c _ _ => absurd (c () rfl) (by decide)

-- Actuar ya serviría, pero nada observable distingue un plazo que cierra en 2 de
-- otro que cierra en 5. Esperar a 3 agrava el conflicto sólo en el primero, y la
-- tesis no obliga a actuar ya.
def plazoIncierto : Bool → Bool → Nat := plazo 0 1 1 1 3 fun corto => if corto then 2 else 5

theorem servir_sin_poder_prever :
    Agrava plazoIncierto true ∧
      ¬ ∀ debe, PrevisionObliga (fun _ => ()) plazoIncierto (fun _ => True) (fun _ => True) debe →
        debe true :=
  ⟨by decide, fun h => h (fun _ => False) fun _ c _ _ => absurd (c false rfl) (by decide)⟩

-- Bruno sabe que Ana cercará en cuanto acabe hoy (cierre 1). El estado es si
-- espera a mañana para decidir; hoy calla en los dos, como en el cercado de
-- Silencio.lean. Objetar ahora (0) llega a tiempo y esperar a mañana (2) llega
-- tarde, así que la tesis le obliga a objetar hoy. Falta a su deber, pero su
-- silencio no acredita que acepte, porque es compatible con esperar a mañana.
def plazoCercado : Bool → Bool → Nat := plazo 0 1 1 0 2 fun _ => 1

theorem deber_de_hablar_no_es_acuerdo (manana : Bool) :
    (∀ debe, PrevisionObliga id plazoCercado (fun _ => True) (fun _ => True) debe → debe manana) ∧
    ¬ Estudio07.PNA.Certifica (fun _ : Bool => (true, true, false)) (fun m => (!m) = true) manana :=
  ⟨fun _ h => h manana (fun t _ => by cases t <;> decide) trivial trivial,
   fun c => Bool.noConfusion (c true rfl)⟩

end Estudio08
