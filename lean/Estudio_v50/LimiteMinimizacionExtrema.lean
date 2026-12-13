import Estudio_v22.Estanque
import Estudio_v34.Poder
import Estudio_v43.Interdependencia

/-!
# Estudio v0.50 · Límites de la minimización extrema de la huella ecológica

Somete a contramodelos la versión extrema de la hipótesis («vivir contamina y
es deber moral minimizar al máximo la huella o hacerla siempre lo más negativa
posible»), enlazando con `Estudio_v43`, `Estudio_v34` y `Estudio_v22`:
1. **Choque entre minimizar huella a toda costa y el mínimo vital:** si vivir
   con bienestar básico `v > 0` exige una huella inevitable `hVital > 0`, un
   criterio que sólo minimiza huella (`prefiereMenorHuellaPura`) prefiere
   `noVivir` (`0`) frente a `vivirBasico` (`hVital`) incluso cuando el entorno
   absorbe esa huella sin colapsar (`hVital ≤ cap`), sacrificando el bienestar
   vital `v > 0`. En cambio, acotar por sostenibilidad (`hVital ≤ cap`) aprueba
   el mínimo vital sin colapso.
2. **Imposibilidad del deber universal de saldo negativo en un entorno limpio
   (v0.34):** si el entorno parte limpio (`stockInicial = 0`), la huella vital
   es positiva (`0 < hMin`) y sólo puede limpiarse lo que existe (`limpieza ≤
   stockInicial`), ningún mundo posible deja `stockFinal < stockInicial`. Bajo
   «deber implica poder» (`Estudio34.DeberImplicaPoder`), no puede existir un
   deber universal de dejar siempre menos contaminación que al llegar.
3. **Exigencia sin tope (v0.22):** obligar a hacer la huella «lo más negativa
   posible» reproduce el problema de la suma sin umbral en la granada
   (`Estudio22.el_estanque_y_la_granada`), borrando el límite entre deber
   exigible y generosidad libre (Heyd 2024).
-/

namespace Estudio50

/-- Opción vital caracterizada por su bienestar básico y su huella ecológica. -/
structure OpcionVital where
  bienestar : Nat
  huella    : Nat
  deriving DecidableEq, Repr

/-- Vivir cubriendo necesidades básicas (bienestar `v`, huella inevitable `hVital`). -/
def vivirBasico (v hVital : Nat) : OpcionVital :=
  { bienestar := v, huella := hVital }

/-- Ausencia de vida o renuncia total al sustento básico (`bienestar = 0`, `huella = 0`). -/
def noVivir : OpcionVital :=
  { bienestar := 0, huella := 0 }

/-- Criterio extremo monométrico: prefiere estrictamente una opción sobre otra
    sólo por tener menor huella, sin mirar bienestar ni umbral de absorción. -/
def prefiereMenorHuellaPura (a b : OpcionVital) : Bool :=
  decide (a.huella < b.huella)

/-- Stock final de contaminación tras vivir con huella `hMin` y realizar una
    limpieza físicamente acotada `limpieza`. -/
def stockFinal (stockInicial hMin limpieza : Nat) : Nat :=
  stockInicial + hMin - limpieza

/-- En un entorno limpio (`stockInicial = 0`) con huella vital inevitable
    `hMin > 0`, un mundo posible con limpieza `limpieza ≤ 0` cumple el deber
    «dejar menos contaminación que antes» sólo si `stockFinal 0 hMin limpieza < 0`. -/
def cumpleDejarMasLimpio (hMin : Nat) (limpieza : { l : Nat // l ≤ 0 }) (_ : Unit) (_ : Bool) : Prop :=
  stockFinal 0 hMin limpieza.1 < 0

/-- (1) Fallo de la minimización extrema: para todo bienestar vital `v > 0`,
        huella vital `hVital > 0` y capacidad de absorción `cap` con
        `hVital ≤ cap`, el entorno absorbe `vivirBasico` sin colapsar
        (`Estudio43.colapsa cap hVital = false`), pero `prefiereMenorHuellaPura`
        antepone `noVivir` a `vivirBasico` pese a destruir todo el bienestar
        (`noVivir.bienestar < (vivirBasico v hVital).bienestar`).
    (2) Imposibilidad en entorno limpio (v0.34): para toda huella vital
        `hMin > 0`, no existe ningún mundo posible con `limpieza ≤ 0` que deje
        el entorno más limpio que `0` (`¬ Estudio34.Puede`), de modo que bajo
        `Estudio34.DeberImplicaPoder` ninguna norma puede exigirlo como deber.
    (3) Exigencia sin umbral (v0.22): en `Estudio22`, la regla de maximizar la
        suma sin escalón de coste obliga incluso al sacrificio vital en la
        granada (`¬ DebidaSuma (ayuda 100 300) (0, 0)`), borrando el espacio
        supererogatorio. -/
theorem limites_minimizacion_extrema :
    (∀ v hVital cap : Nat, 0 < v → 0 < hVital → hVital ≤ cap →
      Estudio43.colapsa cap hVital = false ∧
      prefiereMenorHuellaPura noVivir (vivirBasico v hVital) = true ∧
      noVivir.bienestar < (vivirBasico v hVital).bienestar) ∧
    (∀ hMin : Nat, 0 < hMin →
      ¬ Estudio34.Puede (cumpleDejarMasLimpio hMin) () true ∧
      ∀ debe : Unit → Bool → Prop,
        Estudio34.DeberImplicaPoder (cumpleDejarMasLimpio hMin) debe →
        ¬ debe () true) ∧
    (Estudio22.clase3 300 = Estudio22.clase3 100 ∧
      ¬ Estudio22.DebidaSuma (Estudio22.ayuda 100 300) (0, 0)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro v hVital cap hv hh hcap
    refine ⟨?_, ?_, hv⟩
    · simp [Estudio43.colapsa]
      omega
    · simp [prefiereMenorHuellaPura, noVivir, vivirBasico, hh]
  · intro hMin hh
    have hnoPuede : ¬ Estudio34.Puede (cumpleDejarMasLimpio hMin) () true := by
      rintro ⟨⟨l, hl⟩, hlt⟩
      simp only [cumpleDejarMasLimpio, stockFinal] at hlt
      omega
    refine ⟨hnoPuede, ?_⟩
    intro debe hdip
    exact Estudio34.jerarquia_del_poder.2.2.1 (cumpleDejarMasLimpio hMin) debe () true hdip hnoPuede
  · exact Estudio22.el_estanque_y_la_granada.2.2.2.1

end Estudio50
