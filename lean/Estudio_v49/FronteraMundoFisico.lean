import Estudio_v18.Saber
import Estudio_v40.JuezPropio
import Estudio_v40.Contrapesos

/-!
# Estudio v0.49 · Frontera con el mundo físico, problema del puente (oráculo) e irreversibilidad

Demuestra por qué un registro digital sin árbitro único no sustituye a la
justicia humana sobre hechos físicos ni acuerdos reales (Nakamoto 2008; v0.18,
v0.38, v0.40):
1. **Indistinguibilidad del mundo físico desde el registro digital (v0.18):**
   un intercambio cumplido libremente (`cumplidoLibre`) y una transferencia con
   firma válida obtenida por engaño, incumplimiento físico o amenaza
   (`enganoOCoaccion`) producen exactamente la misma observación interna en el
   registro digital (`obsRegistro = true`). Por tanto, el registro solo no
   decide si el acuerdo fue justo (N4) ni ninguna regla puramente interna
   separa ambos casos.
2. **Reaparición del árbitro humano en el borde físico (oráculo, v0.40):**
   conectar el código automático con hechos físicos reales exige un informador
   o mediador externo. Si ese informador queda impune (`regimenAsimetrico s`
   con `0 < g < s`), abusar le conviene estrictamente; y si dos oráculos
   carecen de transparencia o revocación (`(t && r) = false`), reaparece la
   colusión `(corrupto, corrupto)`.
3. **Intercambio exacto entre pago irreversible directo y depósito en garantía
   / mediación (Nakamoto 2008):**
   - Sin fraude ni robo de claves (`hayFraude = false`) con `0 < cMed`, el pago
     directo irreversible evita el coste de mediación (`0 < cMed`).
   - Ante fraude, robo de claves o incumplimiento físico (`hayFraude = true`)
     con `cMed < danoFraude`, la mediación o depósito en garantía (*escrow*)
     reduce estrictamente el daño frente a la ejecución irreversible ciega
     (`cMed < danoFraude`).
-/

namespace Estudio49

/-- Dos situaciones físicas posibles detrás de una misma firma criptográfica
    válida en el registro digital. -/
inductive MundoEntrega where
  | cumplidoLibre
  | enganoOCoaccion
  deriving DecidableEq, Repr

/-- El acuerdo respeta consentimiento libre y entrega real (N4). -/
def EsAcuerdoJusto : MundoEntrega → Prop
  | .cumplidoLibre   => True
  | .enganoOCoaccion => False

/-- Lo único observable dentro del registro digital es que la firma y el saldo
    son técnicamente válidos (`true`) en ambos casos. -/
def obsRegistro : MundoEntrega → Bool
  | _ => true

/-- Pérdida social de un intercambio según si hay fraude/robo/incumplimiento
    físico (`hayFraude`) y si se emplea mediación o depósito en garantía
    (`usaMediacion`, con coste `cMed`) frente a ejecución irreversible directa. -/
def perdidaIntercambio (danoFraude cMed : Nat) (hayFraude usaMediacion : Bool) : Nat :=
  if usaMediacion then cMed else (if hayFraude then danoFraude else 0)

/-- (1) Indistinguibilidad desde dentro de la cadena (v0.18): para todo mundo
        `w : MundoEntrega`, el registro digital no decide `EsAcuerdoJusto` ni
        su negación, deja ambas hipótesis sin refutar (`Estudio18.NoRefuta`), y
        ninguna regla determinista sobre el registro digital las separa.
    (2) El puente físico (oráculo) reproduce el problema del árbitro (v0.40):
        un informador impune (`0 < g < s`) tiene incentivo estricto a abusar y
        rompe `EsReciproco`; y dos oráculos sin transparencia o sin revocación
        admiten colusión `(corrupto, corrupto)`.
    (3) Compromiso real entre irreversibilidad y mediación (Nakamoto 2008):
        sin fraude (`false`) y `0 < cMed`, el pago directo ahorra `cMed`
        (`0 < cMed`); ante fraude o coacción (`true`) y `cMed < danoFraude`, la
        mediación reduce estrictamente la pérdida frente a lo irreversible. -/
theorem frontera_fisica_y_oraculo :
    (∀ w : MundoEntrega,
      ¬ Estudio18.Decide obsRegistro EsAcuerdoJusto w ∧
      ¬ Estudio18.Decide obsRegistro (fun v => ¬ EsAcuerdoJusto v) w ∧
      Estudio18.NoRefuta obsRegistro EsAcuerdoJusto w ∧
      Estudio18.NoRefuta obsRegistro (fun v => ¬ EsAcuerdoJusto v) w) ∧
    (∀ {R : Type} (regla : Bool → R),
      regla (obsRegistro .cumplidoLibre) = regla (obsRegistro .enganoOCoaccion)) ∧
    ((∀ g s : Nat, 0 < g → g < s →
        Estudio40.beneficioNetoDominaAbusar (Estudio40.regimenAsimetrico s) .arbitro g ∧
        ¬ Estudio40.EsReciproco (Estudio40.regimenAsimetrico s)) ∧
      (∀ t r : Bool, (t && r) = false →
        Estudio40.EsEquilibrioPago (Estudio40.pagoA t r) (Estudio40.pagoB t r)
          .corrupto .corrupto)) ∧
    ((∀ danoFraude cMed : Nat, 0 < cMed →
        perdidaIntercambio danoFraude cMed false false <
        perdidaIntercambio danoFraude cMed false true) ∧
      (∀ danoFraude cMed : Nat, cMed < danoFraude →
        perdidaIntercambio danoFraude cMed true true <
        perdidaIntercambio danoFraude cMed true false)) := by
  refine ⟨?_, ?_, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro w
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro hd
      exact hd .enganoOCoaccion (by cases w <;> rfl)
    · intro hd
      exact hd .cumplidoLibre (by cases w <;> rfl) trivial
    · exact ⟨.cumplidoLibre, by cases w <;> rfl, trivial⟩
    · exact ⟨.enganoOCoaccion, by cases w <;> rfl, fun h => h⟩
  · intro R regla
    rfl
  · intro g s hg hgs
    have hasim := Estudio40.nadie_juez_en_propia_causa.1 g s hg hgs
    exact ⟨hasim.2.1, hasim.2.2⟩
  · intro t r hfalse
    cases t <;> cases r
    · exact Estudio40.contrapesos_y_colusion.2.1.2.1
    · exact Estudio40.contrapesos_y_colusion.2.2.1.2
    · exact Estudio40.contrapesos_y_colusion.2.2.1.1
    · simp at hfalse
  · intro d c hc
    exact hc
  · intro d c hlt
    exact hlt

end Estudio49
