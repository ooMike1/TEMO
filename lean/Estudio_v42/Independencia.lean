import Estudio_v42.Mundo
import Estudio_v35.Choque

/-!
# Estudio v0.42 · Pruebas de estrés e independencia de los siete pilares

Comprueba que la consistencia conjunta de `Mundo.lean` no es trivial ni
redundante: al activar o retirar cada uno de los siete pilares de forma
independiente (2⁷ = 128 configuraciones), retirar cualquier pilar provoca un
fallo formal concreto demostrado en su versión correspondiente (v0.34 a v0.41).
Exactamente 1 de las 128 configuraciones pasa todas las pruebas a la vez.
-/

namespace Estudio42

/-- Interruptores estructurales de los siete pilares del estudio. -/
structure PerfilPilares where
  pNucleo : Bool          -- v0.33–v0.34: deberes composibles
  pCooperacion : Bool     -- v0.35–v0.36: cuidado/tolerancia frente a ciclo de Sen
  pSubsidiariedad : Bool  -- v0.37: suelo común sano frente a suelo corrupto
  pReparacion : Bool      -- v0.38: culpa y reparación separadas frente a medida única
  pFondo : Bool           -- v0.39: fondo filtrado frente a fondo ciego
  pControl : Bool         -- v0.40: circuito transparente y revocable frente a colusión
  pEsferas : Bool         -- v0.41: selección imparcial en cargo común frente a nepotismo
  deriving DecidableEq, Repr

/-- Configuración completa con los siete pilares activos. -/
def todosActivos : PerfilPilares :=
  ⟨true, true, true, true, true, true, true⟩

/-- Prueba formal asociada a cada pilar: `true` exige el modelo sano del estudio;
    `false` intenta sostener la versión rota sin ese pilar. -/
def pasaPilar1 : Bool → Prop
  | true  => Estudio34.Composible Estudio34.cumplePuente (Estudio34.reglaPuente tiemposNoEmpate)
  | false => Estudio34.Composible Estudio34.cumplePuente (fun _ x => x = true)

def pasaPilar2 : Bool → Prop
  | true  => Estudio35.Equilibrio Estudio36.prefCuidadoMutuo (false, false) ∧
             Estudio35.OptimoPareto Estudio36.prefCuidadoMutuo (false, false)
  | false => ∃ mejor, Estudio35.NoDesperdiciar Estudio35.prefEntrometido mejor ∧
             Estudio35.RespetaEsferas Estudio35.prefEntrometido mejor ∧
             ∃ m, Estudio32.MejorConocido (fun _ => True) mejor m

def pasaPilar3 : Bool → Prop
  | true  => Estudio33.supera Estudio37.subsidiaria Estudio37.centralUniforme
  | false => Estudio33.supera Estudio37.subsidiariaCorrupta Estudio37.centralUniforme

def pasaPilar4 : Bool → Prop
  | true  => Estudio38.DependeDeControl Estudio38.culpa ∧ Estudio38.MideDanoEfectivo Estudio38.reparacion
  | false => ∃ j, Estudio38.DependeDeControl j ∧ Estudio38.MideDanoEfectivo j

def pasaPilar5 : Bool → Prop
  | true  => Estudio39.EsEquilibrioCoste Estudio39.costeFiltradoAna Estudio39.costeFiltradoBruno .prudente .prudente
  | false => Estudio39.EsEquilibrioCoste Estudio39.costeCiegoAna Estudio39.costeCiegoBruno .prudente .prudente

def pasaPilar6 : Bool → Prop
  | true  => ∀ a b, Estudio40.EsEquilibrioPago (Estudio40.pagoA true true) (Estudio40.pagoB true true) a b →
             a = .honesto ∧ b = .honesto
  | false => ∀ a b, Estudio40.EsEquilibrioPago (Estudio40.pagoA false false) (Estudio40.pagoB false false) a b →
             a = .honesto ∧ b = .honesto

def pasaPilar7 : Bool → Prop
  | true  => Estudio41.RespetaEsfera (Estudio41.seleccionImparcial 1 4)
  | false => Estudio41.RespetaEsfera ⟨.comun, 1, 4, true⟩

/-- Superar las siete pruebas de estrés a la vez. -/
def CumpleTodosPilares (p : PerfilPilares) : Prop :=
  pasaPilar1 p.pNucleo ∧
  pasaPilar2 p.pCooperacion ∧
  pasaPilar3 p.pSubsidiariedad ∧
  pasaPilar4 p.pReparacion ∧
  pasaPilar5 p.pFondo ∧
  pasaPilar6 p.pControl ∧
  pasaPilar7 p.pEsferas

/-- Caracterización exacta de independencia:
    1. Cada pilar individual falla cuando se retira (los 7 contramodelos formales).
    2. Un perfil de pilares pasa las siete pruebas a la vez si y sólo si tiene
       activos exactamente los siete (`p = todosActivos`). -/
theorem independencia_de_pilares :
    (¬ pasaPilar1 false ∧ ¬ pasaPilar2 false ∧ ¬ pasaPilar3 false ∧
      ¬ pasaPilar4 false ∧ ¬ pasaPilar5 false ∧ ¬ pasaPilar6 false ∧ ¬ pasaPilar7 false) ∧
    (∀ p : PerfilPilares, CumpleTodosPilares p ↔ p = todosActivos) := by
  have f1 : ¬ pasaPilar1 false := Estudio34.puente_y_titulos_interpersonales.1.2.2.2.2
  have f2 : ¬ pasaPilar2 false := fun ⟨mejor, hpar, hesf, hm⟩ =>
    Estudio35.choque_libertad_y_pareto.2.2.2 mejor hpar hesf hm
  have f3 : ¬ pasaPilar3 false := Estudio37.subsidiariedad_supera_extremos.2.2.2.1
  have f4 : ¬ pasaPilar4 false := Estudio38.culpa_y_reparacion.1
  have f5 : ¬ pasaPilar5 false := fun heq => by
    have ⟨hA, _⟩ := Estudio39.limite_del_fondo_ante_imprudencia.2.1.2.1 .prudente .prudente heq
    exact nomatch hA
  have f6 : ¬ pasaPilar6 false := fun h => by
    have ⟨hc, _⟩ := h .corrupto .corrupto Estudio40.contrapesos_y_colusion.2.1.2.1
    exact nomatch hc
  have f7 : ¬ pasaPilar7 false := (Estudio41.esfera_privada_y_nepotismo.2.1 1 4 (by decide)).2
  refine ⟨⟨f1, f2, f3, f4, f5, f6, f7⟩, ?_⟩
  intro p
  constructor
  · intro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    rcases p with ⟨b1, b2, b3, b4, b5, b6, b7⟩
    cases b1
    · exact absurd h1 f1
    · cases b2
      · exact absurd h2 f2
      · cases b3
        · exact absurd h3 f3
        · cases b4
          · exact absurd h4 f4
          · cases b5
            · exact absurd h5 f5
            · cases b6
              · exact absurd h6 f6
              · cases b7
                · exact absurd h7 f7
                · rfl
  · intro heq
    rw [heq]
    have hbase := consistencia_unificada.1
    exact ⟨hbase.1.1,
      ⟨hbase.2.1.1, hbase.2.1.2.1⟩,
      hbase.2.2.1.1,
      ⟨hbase.2.2.2.1.1, hbase.2.2.2.1.2.1⟩,
      hbase.2.2.2.2.1.2.2.2.1,
      hbase.2.2.2.2.2.1.2.2.2.2.1,
      hbase.2.2.2.2.2.2.1⟩

end Estudio42
