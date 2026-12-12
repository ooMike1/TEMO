/-!
# Estudio v0.40 · Nadie es juez en su propia causa y reciprocidad de la responsabilidad

Si un árbitro decide sobre sus propios abusos (Locke 1689), o si los ciudadanos
responden por abusar mientras la autoridad queda impune (responsabilidad
asimétrica), abusar resulta estrictamente ventajoso para quien manda y se rompe
la igualdad ante la norma (Rundle 2026). Bajo responsabilidad recíproca, la
autoridad está sujeta a la misma regla que exige a los demás y responde ante un
control independiente, alineando el cumplimiento para ambos por igual.
-/

namespace Estudio40

/-- Rol dentro de una norma común: ciudadano o árbitro encargado de aplicarla. -/
inductive Rol where
  | ciudadano
  | arbitro
  deriving DecidableEq, Repr

/-- Decisión ante la norma: cumplir o abusar obteniendo ganancia ilícita `g`. -/
inductive Decision where
  | cumplir
  | abusar
  deriving DecidableEq, Repr

/-- Un régimen de responsabilidad asigna la sanción/reparación efectiva según el
    rol y la decisión (con sanción de referencia `s` cuando hay abuso). -/
abbrev RegimenResponsabilidad := Rol → Decision → Nat

/-- Regla simétrica (reciprocidad formal): ciudadanos y árbitros reciben el
    mismo trato ante la misma conducta. -/
def EsReciproco (r : RegimenResponsabilidad) : Prop :=
  ∀ d : Decision, r .ciudadano d = r .arbitro d

/-- 1. Juez en propia causa / asimétrico: el ciudadano paga `s` si abusa, pero
    el árbitro se juzga a sí mismo y queda en `0`. -/
def regimenAsimetrico (s : Nat) : RegimenResponsabilidad
  | .ciudadano, .abusar  => s
  | .ciudadano, .cumplir => 0
  | .arbitro,   _        => 0

/-- 2. Responsabilidad recíproca: ambos pagan `0` al cumplir y `s` al abusar
    ante un juez independiente. -/
def regimenReciproco (s : Nat) : RegimenResponsabilidad
  | _, .abusar  => s
  | _, .cumplir => 0

/-- Beneficio bruto menos sanción expresado como comparación sin resta truncada:
    con beneficio base `b` y ganancia ilícita `g`, abusar conviene estrictamente
    sobre cumplir si y sólo si `b + s < b + g` (es decir, `s < g`), mientras
    cumplir conviene estrictamente si `b + g < b + s` (es decir, `g < s`). -/
def beneficioNetoDominaCumplir (r : RegimenResponsabilidad) (rol : Rol) (g : Nat) : Prop :=
  g + r rol .cumplir < r rol .abusar

def beneficioNetoDominaAbusar (r : RegimenResponsabilidad) (rol : Rol) (g : Nat) : Prop :=
  r rol .abusar < g + r rol .cumplir

/-- (1) En el régimen asimétrico (árbitro juez en propia causa), con `0 < g < s`,
    el ciudadano tiene incentivo a cumplir, pero el árbitro tiene incentivo
    estricto a abusar y el régimen viola la reciprocidad ante la norma.
    (2) Bajo responsabilidad recíproca con `g < s`, se respeta la igualdad ante
    la norma (`EsReciproco`) y tanto el ciudadano como el árbitro tienen
    incentivo estricto a cumplir.
    (3) Ningún régimen recíproco puede mantener impune al árbitro (`r arbitro abusar = 0`)
    sin dejar impune también al ciudadano. -/
theorem nadie_juez_en_propia_causa :
    (∀ g s : Nat, 0 < g → g < s →
      beneficioNetoDominaCumplir (regimenAsimetrico s) .ciudadano g ∧
      beneficioNetoDominaAbusar (regimenAsimetrico s) .arbitro g ∧
      ¬ EsReciproco (regimenAsimetrico s)) ∧
    (∀ g s : Nat, g < s →
      EsReciproco (regimenReciproco s) ∧
      ∀ rol : Rol, beneficioNetoDominaCumplir (regimenReciproco s) rol g) ∧
    (∀ r : RegimenResponsabilidad,
      EsReciproco r → r .arbitro .abusar = 0 → r .ciudadano .abusar = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · intro g s hg hgs
    refine ⟨?_, ?_, ?_⟩
    · exact hgs
    · exact hg
    · intro hrec
      have heq := hrec .abusar
      dsimp [regimenAsimetrico] at heq
      have hpos : 0 < s := Nat.lt_trans hg hgs
      rw [heq] at hpos
      exact Nat.lt_irrefl 0 hpos
  · intro g s hgs
    refine ⟨fun d => by cases d <;> rfl, ?_⟩
    intro rol
    exact hgs
  · intro r hrec h0
    rw [hrec .abusar]
    exact h0

end Estudio40
