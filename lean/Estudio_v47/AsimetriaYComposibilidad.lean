import Estudio_v34.Poder

/-!
# Estudio v0.47 · Paradoja de la tolerancia: asimetría, composibilidad y supervivencia

Disuelve la aparente paradoja lógica de la tolerancia (Popper 1945, vol. 1,
cap. 7, nota 4; Forst 2026 [2007]) enlazándola directamente con la
realizabilidad conjunta entre personas (`Estudio34.Composible`) y con un modelo
dinámico general de supervivencia de una sociedad abierta:
1. **Disolución lógica por composibilidad (v0.34):** garantizar la libertad
   igual de ambas personas es realizable en conjunto (`Composible`, en el mundo
   `ambosLibres`). En cambio, proteger a la vez la libertad de la víctima y el
   acto de someter del agresor no es realizable en ningún mundo posible
   (`¬ Composible`).
2. **Asimetría de las dos «intolerancias» (Forst 2026):** frenar el
   sometimiento (`impedirSometer`, defensa N5) es compatible con que ambos
   conserven su libertad (`ambosLibres`), mientras impedir la libertad pacífica
   destruye ese mundo simétrico. La defensa de la regla simétrica no equivale
   estructuralmente a la intolerancia que intenta abolirla.
3. **Colapso en tiempo finito de la tolerancia ilimitada (Popper 1945):** para
   cualquier nivel inicial de libertad abierta `L` y cualquier erosión coactiva
   activa `c > 0`, una sociedad que no frena la coerción llega a `0` en cuanto
   `L ≤ t * c` (en particular, en `t = L`).
4. **Supervivencia bajo defensa acotada y trampa represiva simétrica:** una
   defensa proporcional que neutraliza la coerción (`c ≤ d`) sin recortar
   libertades pacíficas conserva `L` intacto en todo periodo `t`; en cambio,
   una «defensa» que recorta libertades pacíficas en `r > 0` por periodo
   destruye también la sociedad abierta en tiempo finito (`L ≤ t * r`) aunque
   no exista coerción externa (`c = 0`).
-/

namespace Estudio47

/-- Tres mundos posibles entre Ana (`true`) y Bruno (`false`):
    convivencia libre mutua, Ana somete a Bruno o Bruno somete a Ana. -/
inductive MundoTolerancia where
  | ambosLibres
  | anaSomete
  | brunoSomete
  deriving DecidableEq, Repr

/-- Dos actos relevantes para el límite de la tolerancia: ejercer la propia
    libertad sin dañar (`libre`) o someter/suprimir la libertad ajena
    (`someter`). -/
inductive ActoTol where
  | libre
  | someter
  deriving DecidableEq, Repr

/-- Qué actos se realizan efectivamente en cada mundo:
    - En `ambosLibres`, ambos gozan de libertad y nadie somete al otro.
    - En `anaSomete`, Ana ejerce sometimiento (conserva su acción) y Bruno
      pierde su libertad.
    - En `brunoSomete`, ocurre el caso simétrico. -/
def cumpleTol : MundoTolerancia → Bool → ActoTol → Prop
  | .ambosLibres, _,     .libre   => True
  | .ambosLibres, _,     .someter => False
  | .anaSomete,   true,  .libre   => True
  | .anaSomete,   true,  .someter => True
  | .anaSomete,   false, _        => False
  | .brunoSomete, false, .libre   => True
  | .brunoSomete, false, .someter => True
  | .brunoSomete, true,  _        => False

/-- Norma de libertad simétrica: garantiza la libertad de todas las personas. -/
def normaLibertadIgual : Bool → ActoTol → Prop
  | _, .libre   => True
  | _, .someter => False

/-- Pretensión de tolerancia ilimitada cuando Ana somete: intenta proteger a
    la vez la libertad de Bruno (`false, .libre`) y el sometimiento de Ana
    (`true, .someter`). -/
def normaToleranciaIlimitada : Bool → ActoTol → Prop
  | true,  .someter => True
  | false, .libre   => True
  | _,     _        => False

/-- Una restricción que impide únicamente `someter` (defensa N5) permite un
    mundo `m` si nadie realiza `someter` en `m`. -/
def respetaVetoSometer (m : MundoTolerancia) : Prop :=
  ∀ p : Bool, ¬ cumpleTol m p .someter

/-- Una restricción que impide la libertad pacífica de alguien (`p`) exige que
    `p` no realice `.libre` en `m`. -/
def suprimeLibertadDe (p : Bool) (m : MundoTolerancia) : Prop :=
  ¬ cumpleTol m p .libre

/-- Nivel de libertad abierta tras `t` rondas bajo tolerancia ilimitada ante
    una fuerza coactiva de erosión `c` por ronda (resta truncada en `0`). -/
def libertadIlimitada (L c t : Nat) : Nat :=
  L - t * c

/-- Nivel de libertad abierta tras `t` rondas bajo defensa acotada de capacidad
    `d` frente a coerción `c` (si `c ≤ d`, la coerción queda neutralizada sin
    recortar libertades pacíficas). -/
def libertadDefendida (L c d t : Nat) : Nat :=
  L - t * (c - d)

/-- Nivel de libertad abierta tras `t` rondas bajo una autoridad represiva que
    recorta `r` unidades de libertad pacífica por ronda incluso sin coerción
    externa. -/
def libertadRepresiva (L r t : Nat) : Nat :=
  L - t * r

/-- (1) Libertad igual es realizable en conjunto (`Estudio34.Composible`),
        mientras tolerar a la vez el sometimiento de Ana y la libertad de Bruno
        es lógicamente irrealizable (`¬ Composible`).
    (2) Asimetría entre las dos «intolerancias» (Forst 2026): vetar el
        sometimiento (`respetaVetoSometer`) es compatible con el mundo de
        libertad igual (`ambosLibres`), mientras suprimir la libertad pacífica
        de cualquier persona (`suprimeLibertadDe p`) es incompatible con
        `ambosLibres`.
    (3) Colapso en tiempo finito de la tolerancia ilimitada: para todo nivel
        inicial `L`, toda erosión coactiva `c > 0` y todo horizonte `t` con
        `L ≤ t * c` (en particular `t = L`), `libertadIlimitada L c t = 0`.
    (4) Defensa simétrica acotada frente a represión preventiva: si la defensa
        cubre la coerción (`c ≤ d`), la libertad abierta se mantiene intacta
        (`= L`) para todo `t`; pero si el propio vigilante recorta libertades
        pacíficas (`r > 0`), la libertad abierta cae igualmente a `0` en cuanto
        `L ≤ t * r`. -/
theorem asimetria_y_supervivencia_tolerancia :
    (Estudio34.Composible cumpleTol normaLibertadIgual ∧
      ¬ Estudio34.Composible cumpleTol normaToleranciaIlimitada) ∧
    (respetaVetoSometer .ambosLibres ∧
      (∀ p : Bool, cumpleTol .ambosLibres p .libre) ∧
      (∀ p : Bool, ¬ suprimeLibertadDe p .ambosLibres)) ∧
    (∀ L c t : Nat, 0 < c → L ≤ t * c →
      libertadIlimitada L c t = 0 ∧
      libertadIlimitada L c L = 0) ∧
    ((∀ L c d t : Nat, c ≤ d → libertadDefendida L c d t = L) ∧
      (∀ L r t : Nat, 0 < r → L ≤ t * r →
        libertadRepresiva L r t = 0 ∧
        libertadRepresiva L r L = 0)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ⟨⟨.ambosLibres, ?_⟩, ?_⟩
    · intro j x hx
      cases x
      · trivial
      · exact False.elim hx
    · rintro ⟨m, hm⟩
      have hAna : cumpleTol m true .someter := hm true .someter trivial
      have hBruno : cumpleTol m false .libre := hm false .libre trivial
      cases m
      · exact hAna
      · exact hBruno
      · exact hAna
  · refine ⟨?_, fun _ => trivial, fun _ h => h trivial⟩
    intro p hp
    exact hp
  · intro L c t hc hLtc
    have hLLc : L ≤ L * c := by
      calc L = L * 1 := (Nat.mul_one L).symm
        _ ≤ L * c := Nat.mul_le_mul_left L hc
    exact ⟨Nat.sub_eq_zero_of_le hLtc, Nat.sub_eq_zero_of_le hLLc⟩
  · refine ⟨?_, ?_⟩
    · intro L c d t hcd
      simp [libertadDefendida, Nat.sub_eq_zero_of_le hcd]
    · intro L r t hr hLtr
      have hLLr : L ≤ L * r := by
        calc L = L * 1 := (Nat.mul_one L).symm
          _ ≤ L * r := Nat.mul_le_mul_left L hr
      exact ⟨Nat.sub_eq_zero_of_le hLtr, Nat.sub_eq_zero_of_le hLLr⟩

end Estudio47
