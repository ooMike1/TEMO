import Std

namespace Estudio06

-- Un episodio contempla una acción y un daño posible. El miedo ocurre ahora.
structure Episodio where
  representa : Bool
  injusta : Bool          -- calificación de la acción si se realiza
  creeInjusta : Bool
  ejecuta : Bool
  experienciaPrevia : Bool
  seSabeAutor : Bool
  culpaSentida : Bool
  temeAhora : Bool
  temeAutoria : Bool      -- objeto del temor: elegir la injusticia
  temeError : Bool        -- objeto del temor: equivocarse y dañar sin querer
  quiereDanar : Bool
  beneficia : Bool
  danoReal : Bool

abbrev Fiel (e : Episodio) :=
  (e.creeInjusta = true → e.injusta = true) ∧
  (e.seSabeAutor = true → e.ejecuta = true)

abbrev AutoriaInjusta (e : Episodio) := e.ejecuta = true ∧ e.injusta = true
-- Un futuro considerado indica si se ejecutaría la acción; su calificación
-- moral se mantiene fija entre esos futuros. El suceso efectivo figura aparte.
abbrev AutoriaPosible (abierto : Bool → Prop) (e : Episodio) :=
  ∃ ocurre : Bool, abierto ocurre ∧ ocurre = true ∧ e.injusta = true

abbrev MiedoAutoria (e : Episodio) :=
  e.representa = true ∧ e.temeAhora = true ∧ e.temeAutoria = true
abbrev MiedoError (e : Episodio) :=
  e.representa = true ∧ e.temeAhora = true ∧ e.temeError = true

-- Se conoce por testimonio fiable; la justificación es un supuesto del ejemplo.
def testimonio : Episodio where
  representa := true
  injusta := true
  creeInjusta := true
  ejecuta := false
  experienciaPrevia := false
  seSabeAutor := false
  culpaSentida := false
  temeAhora := false
  temeAutoria := false
  temeError := false
  quiereDanar := false
  beneficia := false
  danoReal := false

theorem representa_sin_cometer :
    Fiel testimonio ∧ testimonio.creeInjusta = true ∧ testimonio.representa = true ∧
    AutoriaPosible (fun _ => True) testimonio ∧
    ¬ AutoriaPosible (fun ocurre => ocurre = false) testimonio ∧
    testimonio.experienciaPrevia = false ∧ ¬ AutoriaInjusta testimonio ∧
    testimonio.temeAhora = false ∧ testimonio.quiereDanar = false := by decide

def escrupulo := { testimonio with temeAhora := true, temeAutoria := true }
def cuidado : Episodio :=
  { testimonio with
    injusta := false
    creeInjusta := false
    temeAhora := true
    temeError := true
    ejecuta := true
    seSabeAutor := true
    beneficia := true }
def impasible := { testimonio with ejecuta := true, seSabeAutor := true }

theorem objetos_del_miedo :
    (MiedoAutoria escrupulo ∧ ¬ AutoriaInjusta escrupulo) ∧
    (Fiel cuidado ∧ MiedoError cuidado ∧ ¬ MiedoAutoria cuidado ∧
     cuidado.quiereDanar = false ∧ cuidado.injusta = false ∧ cuidado.beneficia = true ∧ cuidado.danoReal = false) ∧
    (Fiel impasible ∧ impasible.seSabeAutor = true ∧ AutoriaInjusta impasible ∧
     impasible.culpaSentida = false) := by decide

-- Una hipótesis psicológica cuantitativa optativa. El coste anticipado sólo
-- influye si el agente lo incorpora a la elección. La pérdida se suma al
-- atractivo de abstenerse para comparar, sin restar en los naturales.
abbrev SeAbstiene (ganancia intensidad sensibilidad : Nat) :=
  ganancia < intensidad * sensibilidad

theorem miedo_y_eleccion :
    MiedoAutoria escrupulo ∧ ¬ SeAbstiene 2 3 0 ∧ SeAbstiene 2 3 1 := by decide

-- Se fija la misma víctima, agresión previa y horizonte en ambas alternativas.
inductive DecisionDeSocorro where | avisar | pasarDeLargo
  deriving DecidableEq

structure PorvenirDeLaVictima where
  sufrimiento : Nat
  autonomia : Nat

-- Comparación ordinal para esta víctima: ninguna dimensión empeora y alguna mejora.
abbrev AliviaODevuelveAutonomia (conSocorro sinSocorro : PorvenirDeLaVictima) :=
  conSocorro.sufrimiento ≤ sinSocorro.sufrimiento ∧
  sinSocorro.autonomia ≤ conSocorro.autonomia ∧
  (conSocorro.sufrimiento < sinSocorro.sufrimiento ∨ sinSocorro.autonomia < conSocorro.autonomia)

abbrev Porvenires := DecisionDeSocorro → PorvenirDeLaVictima

structure TestigoDelPozo where
  representacionDisponible : Option Porvenires
  consideraAmbosCursos : Bool
  resonanciaAfectiva : Nat  -- intensidad sentida al imaginar la vivencia de la víctima sin aviso
  elige : DecisionDeSocorro

abbrev AnticipaElCosteDeOmitir (t : TestigoDelPozo) :=
  t.consideraAmbosCursos = true ∧ ∃ p : Porvenires, t.representacionDisponible = some p ∧
    AliviaODevuelveAutonomia (p .avisar) (p .pasarDeLargo)

def previsionDelPozo : Porvenires
  | .avisar => ⟨1, 2⟩
  | .pasarDeLargo => ⟨3, 0⟩

-- Es una capacidad situada: tener disponibles ambos cursos no obliga a considerarlos.
theorem capacidad_y_ejercicio (intensidad : Nat) (d : DecisionDeSocorro) :
    AnticipaElCosteDeOmitir ⟨some previsionDelPozo, true, intensidad, d⟩ ∧
    ¬ AnticipaElCosteDeOmitir ⟨some previsionDelPozo, false, intensidad, d⟩ := by
  constructor
  · exact ⟨rfl, previsionDelPozo, rfl, by decide⟩
  · intro h
    exact Bool.noConfusion h.1

def conAvisoPrevio (_ : DecisionDeSocorro) : PorvenirDeLaVictima := previsionDelPozo .avisar

-- Otro testigo ya dio un aviso eficaz. El primero puede ignorarlo y anticipar
-- con plena sinceridad una diferencia que en este escenario no se producirá.
theorem anticipacion_con_aviso_duplicado :
    AnticipaElCosteDeOmitir ⟨some previsionDelPozo, true, 2, .pasarDeLargo⟩ ∧
    ¬ AliviaODevuelveAutonomia (conAvisoPrevio .avisar) (conAvisoPrevio .pasarDeLargo) := by
  exact ⟨(capacidad_y_ejercicio 2 .pasarDeLargo).1, by decide⟩

end Estudio06
