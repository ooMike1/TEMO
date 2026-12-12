import Estudio_v46.CriterioLeySobrante

/-!
# Estudio v0.47 · Corte entre ideas debatibles, fuerza e incitación inminente

Formaliza la línea práctica que separa la crítica y el contraargumento de la
defensa coercitiva (Popper 1945, cap. 7, nota 4; Mill 1859, cap. 3; Howard
2024) y la integra directamente con el criterio de cuatro filtros de la v0.46:
1. **Clasificación por dos hechos verificables:** una actuación controvertida
   se caracteriza por si emplea fuerza o amenaza (`usaFuerza`) y por si deja
   tiempo real para el debate y el contraargumento antes de un daño
   irreversible (`hayTiempoDebate`, el ejemplo de Mill entre publicar un
   artículo sobre los comerciantes de grano y arengar a una turba ante su
   puerta).
2. **Condición de contención por debate (Popper 1945; Howard 2024):** en el
   debate pacífico (`usaFuerza = false`, `hayTiempoDebate = true`), el
   contraargumento y la opinión pública (`arg + rep`) contienen el daño sin
   coste coercitivo (`0`) precisamente cuando `dano < arg + rep`. Si se retira
   esa condición (`arg + rep ≤ dano`), el debate solo deja daño sin contener
   (`dano`).
3. **Dominancia del corte de conducta sobre ambos extremos:** mientras el
   debate pacífico contenga las malas ideas (`dano < arg + rep`) y la defensa
   ante fuerza o peligro inminente sea proporcionada (`cDef < dano`), la
   política `corteConducta` (debate y presión social en opiniones con margen;
   defensa legal acotada ante fuerza o inminencia):
   - supera estrictamente a `censuraPrevia` en debate pacífico (`0 < cCens`);
   - supera estrictamente a `soloDebate` ante coacción o incitación inminente
     (`cDef < dano`);
   - y nunca cuesta más que ninguno de los dos extremos en ninguno de los
     cuatro casos posibles `(usaFuerza, hayTiempoDebate)`.
4. **Enlace directo con la v0.46 (`Estudio46.LeyEvaluada`):** prohibir
   opiniones debatibles cuando bastan el contraargumento y la presión social
   falla el filtro de alternativa y queda marcado como `esLeySobrante`,
   mientras la defensa acotada contra coacción o peligro inminente con reglas
   claras pasa los cuatro filtros (`esLeyJustificada`).
-/

namespace Estudio47

/-- Perfil verificable de una conducta o expresión conflictiva. -/
structure CasoExpresion where
  usaFuerza       : Bool
  hayTiempoDebate : Bool
  deriving DecidableEq, Repr

/-- Tres políticas frente a conductas o expresiones intolerantes. -/
inductive PoliticaTolerancia where
  | soloDebate
  | censuraPrevia
  | corteConducta
  deriving DecidableEq, Repr

/-- Indica si el caso exige defensa coercitiva: ocurre cuando hay fuerza/amenaza
    o cuando no existe tiempo para el debate antes de un daño inminente. -/
def exigeDefensa (c : CasoExpresion) : Bool :=
  c.usaFuerza || !c.hayTiempoDebate

/-- Indica si el contraargumento y la opinión pública (`arg + rep`) bastan para
    mantener a raya una idea dañina en debate pacífico (`dano < arg + rep`). -/
def contieneDebate (dano arg rep : Nat) : Bool :=
  decide (dano < arg + rep)

/-- Coste social de cada política dado:
    - `dano`: daño sufrido si la amenaza o idea dañina no queda contenida;
    - `arg`, `rep`: fuerza del contraargumento racional y la opinión pública;
    - `cDef`: coste de una defensa legal proporcionada y acotada;
    - `cCens`: coste de censurar opiniones debatibles (pérdida de debate,
      enfriamiento y gestión represiva). -/
def costePolitica (dano arg rep cDef cCens : Nat)
    (p : PoliticaTolerancia) (c : CasoExpresion) : Nat :=
  let costeDebate := if contieneDebate dano arg rep then 0 else dano
  match p with
  | .soloDebate    => if exigeDefensa c then dano else costeDebate
  | .censuraPrevia => if exigeDefensa c then cDef else cCens
  | .corteConducta => if exigeDefensa c then cDef else costeDebate

/-- Opinión impopular o intolerante en prensa/debate (sin fuerza y con tiempo
    para rebatirla). -/
def casoDebatePacifico : CasoExpresion :=
  { usaFuerza := false, hayTiempoDebate := true }

/-- Violencia o coacción organizada para suprimir derechos ajenos. -/
def casoCoaccion : CasoExpresion :=
  { usaFuerza := true, hayTiempoDebate := true }

/-- Caso de Mill (1859, cap. 3): incitación inminente ante una turba sin tiempo
    para contraargumentar antes del daño. -/
def casoIncitacionInminente : CasoExpresion :=
  { usaFuerza := false, hayTiempoDebate := false }

/-- Perfil `Estudio46.LeyEvaluada` de una ley que prohíbe ideas intolerantes
    aunque basten el debate y la presión social (`moralSuficiente = true`). -/
def normaProhibirIdeasDebatibles : Estudio46.LeyEvaluada :=
  { Estudio46.leySueloMinimo with moralSuficiente := true }

/-- Perfil `Estudio46.LeyEvaluada` de una defensa legal acotada frente a
    coacción o peligro inminente con reglas claras y auditables. -/
def normaDefensaCoaccion : Estudio46.LeyEvaluada :=
  Estudio46.leySueloMinimo

/-- (1) En debate pacífico (`casoDebatePacifico`), cuando el contraargumento y
        la opinión pública contienen el daño (`dano < arg + rep`) y censurar
        tiene coste positivo (`0 < cCens`), `corteConducta` cuesta `0` y supera
        estrictamente a `censuraPrevia`; en cambio, si el debate no logra
        contenerlo (`arg + rep ≤ dano`), el coste de confiar sólo en el debate
        sube a `dano`.
    (2) Ante coacción (`casoCoaccion`) o incitación inminente sin margen de
        debate (`casoIncitacionInminente`), si la defensa es proporcionada
        (`cDef < dano`), `corteConducta` supera estrictamente a `soloDebate`.
    (3) Dominancia general: para todo caso `c` y parámetros con `dano < arg + rep`
        y `cDef ≤ dano`, `corteConducta` nunca cuesta más que `soloDebate` ni
        que `censuraPrevia`.
    (4) Integración con los cuatro filtros de la v0.46: prohibir opiniones
        debatibles cuando basta el contraargumento es `esLeySobrante = true`,
        mientras la defensa acotada contra coacción e inminencia es
        `esLeyJustificada = true`. -/
theorem corte_entre_ideas_y_fuerza :
    ((∀ dano arg rep cDef cCens : Nat,
        dano < arg + rep → 0 < cCens →
        costePolitica dano arg rep cDef cCens .corteConducta casoDebatePacifico = 0 ∧
        costePolitica dano arg rep cDef cCens .corteConducta casoDebatePacifico <
          costePolitica dano arg rep cDef cCens .censuraPrevia casoDebatePacifico) ∧
      (∀ dano arg rep cDef cCens : Nat,
        arg + rep ≤ dano →
        costePolitica dano arg rep cDef cCens .soloDebate casoDebatePacifico = dano)) ∧
    (∀ dano arg rep cDef cCens : Nat, cDef < dano →
      costePolitica dano arg rep cDef cCens .corteConducta casoCoaccion <
        costePolitica dano arg rep cDef cCens .soloDebate casoCoaccion ∧
      costePolitica dano arg rep cDef cCens .corteConducta casoIncitacionInminente <
        costePolitica dano arg rep cDef cCens .soloDebate casoIncitacionInminente) ∧
    (∀ dano arg rep cDef cCens : Nat, dano < arg + rep → cDef ≤ dano →
      ∀ c : CasoExpresion,
        costePolitica dano arg rep cDef cCens .corteConducta c ≤
          costePolitica dano arg rep cDef cCens .soloDebate c ∧
        costePolitica dano arg rep cDef cCens .corteConducta c ≤
          costePolitica dano arg rep cDef cCens .censuraPrevia c) ∧
    (Estudio46.esLeySobrante normaProhibirIdeasDebatibles = true ∧
      Estudio46.esLeyJustificada normaDefensaCoaccion = true) := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · intro dano arg rep cDef cCens hCont hCens
    have hc : contieneDebate dano arg rep = true := by
      simp [contieneDebate, hCont]
    simp [costePolitica, exigeDefensa, casoDebatePacifico, hc, hCens]
  · intro dano arg rep cDef cCens hNoCont
    have hc : contieneDebate dano arg rep = false := by
      simp [contieneDebate]
      omega
    simp [costePolitica, exigeDefensa, casoDebatePacifico, hc]
  · intro dano arg rep cDef cCens hDef
    exact ⟨hDef, hDef⟩
  · intro dano arg rep cDef cCens hCont hDef c
    have hc : contieneDebate dano arg rep = true := by
      simp [contieneDebate, hCont]
    cases hf : c.usaFuerza <;> cases ht : c.hayTiempoDebate
    · simp [costePolitica, exigeDefensa, hf, ht, hDef]
    · simp [costePolitica, exigeDefensa, hf, ht, hc]
    · simp [costePolitica, exigeDefensa, hf, ht, hDef]
    · simp [costePolitica, exigeDefensa, hf, ht, hDef]
  · exact ⟨by decide, by decide⟩

end Estudio47
