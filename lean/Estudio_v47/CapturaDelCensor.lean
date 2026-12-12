import Estudio_v40.JuezPropio
import Estudio_v46.ComplejidadComoBarrera
import Estudio_v46.PresionSocialYLimites

/-!
# Estudio v0.47 · Captura del censor: quién etiqueta al «intolerante»

Aborda la trampa simétrica señalada por Forst (2026 [2007]) y Howard (2024,
recogiendo a Epstein 1992 y Schauer 1982): si se concede poder de veto para
«defender la tolerancia» con etiquetas vagas o sin control recíproco, ese poder
se convierte en herramienta para silenciar a críticos pacíficos y minorías.
Conecta directamente tres mecanismos ya demostrados en `Estudio_v40` y
`Estudio_v46`:
1. **Censor como juez en propia causa (enlace con v0.40):** si quien etiqueta
   «intolerantes» obtiene ventaja política `g > 0` al callar a un crítico
   pacífico y no responde ante un control independiente (`regimenAsimetrico s`
   con `0 < g < s`), abusar del veto domina estrictamente a respetar al
   crítico y rompe la reciprocidad; sólo bajo responsabilidad recíproca
   (`regimenReciproco s`) respetar el debate domina a censurar.
2. **Etiqueta vaga destruye la transparencia y reabre la colusión (enlace con
   v0.46 y v0.40):** si el criterio de veto tiene ambigüedad `V` frente a la
   capacidad ciudadana de verificación `K`, un criterio estrecho y verificable
   (`V ≤ K`) junto con revocación ciudadana mantiene `(honesto, honesto)` como
   único equilibrio y conserva la ventaja de la subsidiariedad; en cambio, una
   etiqueta vaga (`K < V`) apaga la transparencia efectiva (`false`) y reabre
   el equilibrio estable de colusión `(corrupto, corrupto)` pese a existir
   revocación formal.
3. **Efecto desaliento sobre el disidente pacífico (enlace con v0.46):** si una
   denuncia o etiqueta interesada sin prueba de coacción acarrea sanción `s`
   mayor que el valor `v` de expresar una crítica pacífica (`0 < v < s`), el
   sistema basado en etiqueta castiga al pacífico (`s > 0`) y vuelve
   estrictamente preferible callarse (`v < s`); en cambio, exigir prueba
   pública de coacción deja la sanción en `0` y hace preferible expresarse
   (`0 < v`).
-/

namespace Estudio47

/-- Beneficio neto (sin resta truncada) de hablar frente a callar para un
    crítico pacífico que valora en `v` expresar su crítica cuando corre riesgo
    de sanción `sancion`: hablar conviene estrictamente si `sancion < v`, y
    callar (efecto desaliento) conviene estrictamente si `v < sancion`. -/
def convieneHablar (v sancion : Nat) : Prop :=
  sancion < v

def convieneCallar (v sancion : Nat) : Prop :=
  v < sancion

/-- (1) Censor sin reciprocidad frente a control recíproco (v0.40): con
        ganancia política `0 < g < s`, un censor impune (`regimenAsimetrico s`)
        tiene incentivo estricto a abusar del veto y viola la reciprocidad; con
        responsabilidad recíproca (`regimenReciproco s`), respetar la norma
        domina tanto para ciudadanos como para árbitros.
    (2) Criterio estrecho verificable (`V ≤ K`) frente a etiqueta vaga (`K < V`)
        con revocación ciudadana (`true`): el criterio verificable preserva
        `(honesto, honesto)` como único equilibrio y la superioridad de la
        subsidiariedad; la etiqueta vaga apaga la transparencia efectiva y
        reabre el equilibrio de colusión `(corrupto, corrupto)` destruyendo esa
        superioridad.
    (3) Efecto desaliento sobre el disidente pacífico (`coactivo = false`,
        `etiquetado = true`): para todo `0 < v < s`, el veto por etiqueta sin
        prueba castiga al inocente (`s > 0`) e induce silencio (`convieneCallar`),
        mientras exigir prueba de coacción lo protege (`0`) y preserva la
        expresión (`convieneHablar`). -/
theorem captura_del_censor :
    (∀ g s : Nat, 0 < g → g < s →
      Estudio40.beneficioNetoDominaAbusar (Estudio40.regimenAsimetrico s) .arbitro g ∧
      ¬ Estudio40.EsReciproco (Estudio40.regimenAsimetrico s) ∧
      Estudio40.EsReciproco (Estudio40.regimenReciproco s) ∧
      ∀ rol : Estudio40.Rol,
        Estudio40.beneficioNetoDominaCumplir (Estudio40.regimenReciproco s) rol g) ∧
    (∀ V K : Nat, V ≤ K →
      Estudio46.transparenciaEfectiva V K = true ∧
      (∀ a b : Estudio40.Actitud,
        Estudio40.EsEquilibrioPago
          (Estudio40.pagoA (Estudio46.transparenciaEfectiva V K) true)
          (Estudio40.pagoB (Estudio46.transparenciaEfectiva V K) true) a b →
        a = .honesto ∧ b = .honesto) ∧
      Estudio33.supera
        (Estudio40.arquitecturaConControl (Estudio46.transparenciaEfectiva V K) true)
        Estudio37.centralUniforme) ∧
    (∀ V K : Nat, K < V →
      Estudio46.transparenciaEfectiva V K = false ∧
      Estudio40.EsEquilibrioPago
        (Estudio40.pagoA (Estudio46.transparenciaEfectiva V K) true)
        (Estudio40.pagoB (Estudio46.transparenciaEfectiva V K) true)
        .corrupto .corrupto ∧
      ¬ Estudio33.supera
        (Estudio40.arquitecturaConControl (Estudio46.transparenciaEfectiva V K) true)
        Estudio37.centralUniforme) ∧
    (∀ v s : Nat, 0 < v → v < s →
      Estudio46.sancionConPruebas false s = 0 ∧
      convieneHablar v (Estudio46.sancionConPruebas false s) ∧
      0 < Estudio46.sancionPorRumor true s ∧
      convieneCallar v (Estudio46.sancionPorRumor true s)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro g s hg hgs
    have hasim := Estudio40.nadie_juez_en_propia_causa.1 g s hg hgs
    have hrec := Estudio40.nadie_juez_en_propia_causa.2.1 g s hgs
    exact ⟨hasim.2.1, hasim.2.2, hrec.1, hrec.2⟩
  · intro V K hVK
    have hcl := Estudio46.complejidad_legal_opacidad_y_barrera.1 V K hVK
    exact ⟨hcl.1, hcl.2.1, hcl.2.2.1⟩
  · intro V K hKV
    exact Estudio46.complejidad_legal_opacidad_y_barrera.2.1 V K hKV
  · intro v s hv hvs
    refine ⟨rfl, hv, Nat.lt_trans hv hvs, hvs⟩

end Estudio47
