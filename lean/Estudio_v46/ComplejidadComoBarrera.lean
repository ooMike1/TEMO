import Estudio_v40.Contrapesos
import Estudio_v40.Reciprocidad

/-!
# Estudio v0.46 · Complejidad legal como opacidad y barrera oculta de entrada

Demuestra dos efectos estructurales del exceso de leyes que conectan
directamente el Estado de derecho (Fuller 1969 vía Rundle 2026) con el control
del árbitro (v0.40) y la libre competencia (v0.45):
1. **Muerte de la transparencia efectiva (enlace con v0.40):** si un cuerpo
   legal tiene complejidad `L` y la ciudadanía corriente tiene capacidad finita
   de comprensión y auditoría `K`, la transparencia efectiva sólo rige mientras
   `L ≤ K`. Cuando la hiperregulación supera `K` (`K < L`), aunque las leyes
   estén publicadas formalmente, la transparencia efectiva cae a `false`,
   reaparece el equilibrio de colusión `(corrupto, corrupto)` incluso con
   revocación formal y la subsidiariedad pierde su superioridad sobre ambos
   extremos.
2. **Barrera oculta por coste fijo de cumplimiento (enlace con v0.45):** cuando
   cumplir un entramado legal complejo exige un gasto fijo administrativo o
   jurídico `fComplejo` que supera el margen bruto del pequeño competidor
   (`mPeq < fComplejo`) pero no el del grande (`fComplejo ≤ mGra`), la
   complejidad legal expulsa al pequeño y deja solo al incumbente sin necesidad
   de que ninguna norma conceda un monopolio expreso. Un marco claro con
   `fSimple ≤ mPeq` mantiene abierta la entrada a ambos.
3. **Techo burocrático (enlace con v0.40):** apilar demasiadas capas de control
   acaba costando estrictamente más que el daño original evitado.
-/

namespace Estudio46

/-- Transparencia efectiva de un marco legal de complejidad `L` ante una
    ciudadanía con capacidad finita de auditoría `K`: se cumple si y sólo si
    `L ≤ K`. -/
def transparenciaEfectiva (L K : Nat) : Bool :=
  decide (L ≤ K)

/-- Viabilidad de un actor con margen operativo bruto `m` ante un coste fijo de
    cumplimiento normativo `f`. -/
def viableBajoNorma (m f : Nat) : Bool :=
  decide (f ≤ m)

/-- (1) Marco claro (`L ≤ K`) con revocación ciudadana (`true`): preserva la
        transparencia efectiva, deja `(honesto, honesto)` como único equilibrio
        sin colusión (`Estudio40`) y mantiene la superioridad de la
        subsidiariedad frente a ambos extremos.
    (2) Hipercomplejidad legal (`K < L`): apaga la transparencia efectiva
        (`false`), reabre el equilibrio estable de colusión `(corrupto, corrupto)`
        pese a existir revocación formal y hace perder la superioridad de la
        subsidiariedad.
    (3) Barrera monopolística oculta: con `fSimple ≤ mPeq < fComplejo ≤ mGra`,
        las normas simples permiten competir a pequeños y grandes, mientras la
        complejidad expulsa al pequeño (`false`) y conserva al grande (`true`).
    (4) Exceso de capas burocráticas (v0.40): para todo daño `d` y coste `c > 0`,
        apilar `d + 1` capas cuesta estrictamente más que el daño original. -/
theorem complejidad_legal_opacidad_y_barrera :
    (∀ L K : Nat, L ≤ K →
      transparenciaEfectiva L K = true ∧
      (∀ a b : Estudio40.Actitud,
        Estudio40.EsEquilibrioPago
          (Estudio40.pagoA (transparenciaEfectiva L K) true)
          (Estudio40.pagoB (transparenciaEfectiva L K) true) a b →
        a = .honesto ∧ b = .honesto) ∧
      Estudio33.supera
        (Estudio40.arquitecturaConControl (transparenciaEfectiva L K) true)
        Estudio37.centralUniforme ∧
      Estudio33.supera
        (Estudio40.arquitecturaConControl (transparenciaEfectiva L K) true)
        Estudio37.descentralSinSuelo) ∧
    (∀ L K : Nat, K < L →
      transparenciaEfectiva L K = false ∧
      Estudio40.EsEquilibrioPago
        (Estudio40.pagoA (transparenciaEfectiva L K) true)
        (Estudio40.pagoB (transparenciaEfectiva L K) true)
        .corrupto .corrupto ∧
      ¬ Estudio33.supera
        (Estudio40.arquitecturaConControl (transparenciaEfectiva L K) true)
        Estudio37.centralUniforme) ∧
    (∀ fSimple fComplejo mPeq mGra : Nat,
      fSimple ≤ mPeq → mPeq < fComplejo → fComplejo ≤ mGra →
      viableBajoNorma mPeq fSimple = true ∧
      viableBajoNorma mGra fSimple = true ∧
      viableBajoNorma mPeq fComplejo = false ∧
      viableBajoNorma mGra fComplejo = true) ∧
    (∀ d c : Nat, 0 < c →
      Estudio40.perdidaSocial d c 0 < Estudio40.perdidaSocial d c (d + 1)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro L K hLK
    have ht : transparenciaEfectiva L K = true := by
      simp [transparenciaEfectiva, hLK]
    refine ⟨ht, ?_, ?_, ?_⟩
    · rw [ht]
      exact Estudio40.contrapesos_y_colusion.2.2.2.2
    · rw [ht]
      exact Estudio40.reciprocidad_en_subsidiariedad.1.1
    · rw [ht]
      exact Estudio40.reciprocidad_en_subsidiariedad.1.2
  · intro L K hKL
    have ht : transparenciaEfectiva L K = false := by
      simp [transparenciaEfectiva]
      omega
    refine ⟨ht, ?_, ?_⟩
    · rw [ht]
      exact Estudio40.contrapesos_y_colusion.2.2.1.2
    · rw [ht]
      exact (Estudio40.reciprocidad_en_subsidiariedad.2.1 false true rfl).1
  · intro fS fC mP mG hSmP hmPfC hfCmG
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp [viableBajoNorma, hSmP]
    · simp [viableBajoNorma]; omega
    · simp [viableBajoNorma]; omega
    · simp [viableBajoNorma, hfCmG]
  · exact Estudio40.reciprocidad_en_subsidiariedad.2.2.2

end Estudio46
