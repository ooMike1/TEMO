import TEMO_v43.Interdependencia
import TEMO_v43.NoCooperantes

/-!
# TEMO v0.44 · Tres cegueras del precio sin límites morales

Muestra tres fallos estructurales del cálculo puramente monetario cuando opera
sin reglas comunes ni suelo moral (conectando v0.20 y v0.43):
1. **Externalidades y colapso común (v0.43):** cuando el precio privado no
   incorpora el daño sobre un bien compartido (`precioExterno = 0`), la regla de
   rentabilidad privada aprueba extracciones cuya suma colapsa el bien común; un
   límite compartido sostenible (`TEMO43.EsCuotaSostenible`) evita el colapso.
2. **Instrumentalidad del cálculo (v0.20):** calcular mejor amplifica el fin de
   quien calcula —multiplica el bienestar si el fin es ayudar, pero también
   multiplica el daño si el fin es abusar o explotar.
3. **Invisibilidad de quien siente sin dinero (v0.43):** una demanda medida sólo
   por capacidad de pago (`0 < dinero`) deja fuera a cualquier ser sintiente sin
   ingresos (bebés, enfermos graves, personas desposeídas, animales sintientes),
   mientras atiende a un objeto inerte si alguien paga por él.
-/

namespace TEMO44

/-- Decisión basada únicamente en el balance privado del precio: aprueba una
    actividad si el beneficio privado supera el coste cargado al agente. -/
def apruebaSoloPrecioPrivado (beneficioPrivado costeCobrado : Nat) : Bool :=
  decide (costeCobrado < beneficioPrivado)

/-- Dos posibles fines de un agente que usa el cálculo económico: generar
    bienestar útil o ejercer abuso extractivo. -/
inductive FinAgente where
  | bienestar
  | abuso
  deriving DecidableEq, Repr

/-- Impacto real de una acción, separado en bienestar producido y daño causado. -/
structure Impacto where
  bienestar : Nat
  dano : Nat
  deriving DecidableEq, Repr

/-- Efecto de una acción según el fin del agente y el nivel de eficiencia del
    cálculo (`escala`). -/
def impactoDe : FinAgente → Nat → Impacto
  | .bienestar, escala => ⟨escala, 0⟩
  | .abuso,     escala => ⟨0, escala⟩

/-- Un participante visto por el mercado: sus rasgos morales (`TEMO43.Ser`) y su
    capacidad de pago en dinero. -/
structure SujetoMercado where
  ser : TEMO43.Ser
  dinero : Nat
  deriving DecidableEq, Repr

/-- Peso en la demanda puramente monetaria: sólo cuenta quien tiene dinero (`> 0`). -/
def visibleEnDemandaMonetaria (s : SujetoMercado) : Bool :=
  decide (0 < s.dinero)

/-- Ser sintiente vulnerable sin capacidad de pago (dinero = 0). -/
def sintienteSinDinero : SujetoMercado :=
  ⟨TEMO43.sintienteNoCooperante, 0⟩

/-- Objeto inerte respaldado por capacidad de pago (dinero = 10). -/
def objetoConPago : SujetoMercado :=
  ⟨TEMO43.objetoInerte, 10⟩

/-- (1) Ceguera ante externalidades (v0.43): para todo bien común de capacidad
        `u ≥ 1` y toda ganancia privada `b > 0`, si el daño externo no tiene
        precio (`costeCobrado = 0`), el cálculo privado aprueba la extracción y
        `u + 1` agentes colapsan el bien común, mientras una cuota sostenible
        evita el colapso.
    (2) Instrumentalidad del cálculo (v0.20): mejorar el cálculo (`eSin < eCon`)
        aumenta el bienestar cuando el fin es el bienestar, pero aumenta el daño
        cuando el fin es el abuso.
    (3) Ceguera ante seres sintientes sin dinero (v0.43): `sintienteSinDinero`
        queda invisible para la demanda monetaria (`false`) pese a estar
        protegido por sintiencia (`true`), mientras `objetoConPago` resulta
        visible en el mercado (`true`) sin sentir nada (`false`). -/
theorem cegueras_del_precio_solo :
    (∀ u b : Nat, 1 ≤ u → 0 < b →
      apruebaSoloPrecioPrivado b 0 = true ∧
      TEMO43.colapsa u (u + 1) = true ∧
      ∀ n q : Nat, TEMO43.EsCuotaSostenible u n q → TEMO43.colapsa u (n * q) = false) ∧
    (∀ eSin eCon : Nat, eSin < eCon →
      (impactoDe .bienestar eSin).bienestar < (impactoDe .bienestar eCon).bienestar ∧
      (impactoDe .abuso eSin).dano < (impactoDe .abuso eCon).dano) ∧
    (visibleEnDemandaMonetaria sintienteSinDinero = false ∧
      TEMO43.proteccionPorSintiencia sintienteSinDinero.ser = true ∧
      visibleEnDemandaMonetaria objetoConPago = true ∧
      TEMO43.proteccionPorSintiencia objetoConPago.ser = false) := by
  refine ⟨?_, ?_, ⟨rfl, rfl, rfl, rfl⟩⟩
  · intro u b hu hb
    refine ⟨decide_eq_true hb,
      TEMO43.danos_por_interdependencia.2.1 u hu,
      fun n q hsost => TEMO43.danos_por_interdependencia.2.2.1 u n q hsost⟩
  · intro eSin eCon hlt
    exact ⟨hlt, hlt⟩

end TEMO44
