import TEMO_v33.Autoridad
import TEMO_v34.NoForzar
import TEMO_v34.Poder

-- TEMO v0.36 · Límites del amor: anti-paternalismo (N3), «deber implica poder» (Kant) y no
-- deducción desde la lógica.
-- (1) Dos personas que aman a Carla pueden discrepar sobre qué le conviene: si amar diera derecho
-- a imponer «por su bien», la moral se contradiría (v0.33) y, con la premisa puente de la v0.34,
-- ninguna puede forzarla. (2) Bajo «deber implica poder» (Kant AA IV, 399), no puede mandarse un
-- sentimiento involuntario, pero sí actuar con cuidado (amor práctico). (3) La lógica sola admite
-- negar que el amor sea un valor o un deber.

namespace TEMO36

/-- Acto de cuidado frente a otro: sentimiento involuntario (`sentir`) frente a beneficencia
voluntaria (`actuar`), y sus contrarios. -/
inductive ActoAmor
  | sentir | noSentir | actuar | noActuar

def ActoAmor.contrario : ActoAmor → ActoAmor
  | .sentir   => .noSentir
  | .noSentir => .sentir
  | .actuar   => .noActuar
  | .noActuar => .actuar

/-- Un agente puede elegir actuar con cuidado (`true`) o no hacerlo (`false`), pero no puede
producir a voluntad el sentimiento de afecto (`sentir` nunca se cumple). -/
def cumpleAfecto (m : Bool) (_ : Unit) : ActoAmor → Prop
  | .sentir   => False
  | .noSentir => True
  | .actuar   => m = true
  | .noActuar => m = false

/-- Dos personas que aman a Carla creen cosas opuestas sobre qué es mejor para ella (como el mal
menor de la v0.33, o el pan) y pretenden imponérselo «por su propio bien». -/
def tituloPaternalista (i j : TEMO33.Persona) (x : Bool) : Prop :=
  (i = .ana ∧ j = .carla ∧ x = true) ∨ (i = .bruno ∧ j = .carla ∧ x = false)

/-- (1) Anti-paternalismo: si dos personas que aman a Carla discrepan sobre qué es mejor para ella,
el amor no puede dar autoridad por sí solo en una moral coherente; con la regla sin oposición y la
premisa puente de la v0.34, Carla no debe obedecer y ninguna tiene permiso de forzarla «por su
bien». (2) Amor patológico frente a amor práctico (Kant AA IV, 399): bajo «deber implica poder»,
nadie puede tener el deber de sentir afecto cuando el sentimiento no está en su poder, pero sí
puede existir una moral composible que mande actuar con cuidado. (3) No deducción lógica: una moral
sin ningún deber de amor ni cuidado (la moral vacía) sigue siendo coherente y composible, así que
el amor entra como propuesta explícita. -/
theorem limites_del_amor :
    (TEMO33.Enfrentados tituloPaternalista (!·) ∧
      ¬ ∃ debe, TEMO33.DaAutoridad tituloPaternalista debe ∧ TEMO33.Coherente debe (!·)) ∧
    (∀ (obedece : TEMO33.Persona → Bool → Prop)
        (debeNoForzar : TEMO33.Persona → TEMO33.Persona → Bool → Prop),
      (∀ j a, obedece j a → ∃ p, TEMO34.SoloSinOposicion tituloPaternalista (!·) p j a) →
      TEMO34.NoForzarSinDeber obedece debeNoForzar →
      ¬ obedece .carla true ∧ ¬ obedece .carla false ∧
      debeNoForzar .ana .carla true ∧ debeNoForzar .bruno .carla false) ∧
    ((∀ debe, TEMO34.DeberImplicaPoder cumpleAfecto debe → ¬ debe () .sentir) ∧
      ∃ debe, TEMO34.Composible cumpleAfecto debe ∧
        TEMO33.Coherente debe ActoAmor.contrario ∧ debe () .actuar) ∧
    (TEMO33.Coherente (@TEMO34.moralVacia Unit ActoAmor) ActoAmor.contrario ∧
      TEMO34.Composible cumpleAfecto (@TEMO34.moralVacia Unit ActoAmor) ∧
      ¬ (@TEMO34.moralVacia Unit ActoAmor) () .actuar) := by
  have hEnf : TEMO33.Enfrentados tituloPaternalista (!·) :=
    ⟨.ana, .bruno, .carla, true, .inl ⟨rfl, rfl, rfl⟩, .inr ⟨rfl, rfl, rfl⟩⟩
  refine ⟨⟨hEnf, fun ⟨d, da, coh⟩ => TEMO33.titulos_enfrentados.1 tituloPaternalista d (!·) da hEnf coh⟩,
    fun obedece debeNoForzar solo puente => ?_,
    ⟨fun debe dip => TEMO34.jerarquia_del_poder.2.2.1 cumpleAfecto debe () .sentir dip
        (fun ⟨_, h⟩ => h),
      ⟨fun _ a => a = .actuar,
        ⟨⟨true, fun _ a ha => by subst ha; rfl⟩,
         fun _ a ha h => (by subst ha; exact nomatch h), rfl⟩⟩⟩,
    ⟨fun _ _ h => (nomatch h), ⟨true, fun _ _ h => (nomatch h)⟩, fun h => (nomatch h)⟩⟩
  have h4 := TEMO34.no_obedecer_no_prohibe_forzar.2.2.1 tituloPaternalista (!·) obedece debeNoForzar
    (fun x => by cases x <;> rfl) solo puente .ana .bruno .carla true
    (.inl ⟨rfl, rfl, rfl⟩) (.inr ⟨rfl, rfl, rfl⟩)
  exact ⟨h4.1, h4.2.1, h4.2.2.1 .ana, h4.2.2.2 .bruno⟩

end TEMO36
