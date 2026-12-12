import Estudio_v44.Calculo
import Estudio_v38.Reparacion
import Estudio_v40.JuezPropio
import Estudio_v41.Esferas

/-!
# Estudio v0.44 · Esferas fuera del mercado: dónde el dinero ayuda y dónde corrompe

Formaliza la separación entre bienes sustituibles y esferas que no pueden
venderse sin romperse (Anderson 1993; Sandel 2012; Herzog 2025), conectando con
la v0.38 (reparación moral y muerte), la v0.40 (reciprocidad ante la ley) y la
v0.41 (cargo común imparcial):
1. Vender un cargo común o una decisión imparcial al mejor postor reproduce el
   mismo daño estructural que el nepotismo (v0.41): desplaza a quien tiene más
   mérito y viola `Estudio41.RespetaEsfera`.
2. Comprar impunidad rompe la reciprocidad ante la norma (v0.40) y da incentivo
   estricto al abuso.
3. El dinero solo nunca repara el daño moral sin reconocimiento, ningún precio
   finito iguala una vida humana y valorar un daño corporal según ingresos viola
   la igualdad (v0.38).
4. En cambio, en la esfera de bienes sustituibles dentro de un suelo común justo,
   las señales de precio operan legítimamente y reducen el desperdicio.
-/

namespace Estudio44

/-- Tres esferas de bienes o decisiones frente al precio de mercado. -/
inductive TipoBien where
  | sustituible
  | cargoPublico
  | dignidadYVida
  deriving DecidableEq, Repr

/-- Criterio de delimitación de esferas: el precio de mercado es adecuado para
    bienes sustituibles, pero no para cargos comunes ni para la dignidad o la vida. -/
def permitePrecioDeMercado : TipoBien → Bool
  | .sustituible   => true
  | .cargoPublico  => false
  | .dignidadYVida => false

/-- Adjudicación de un cargo común por subasta: gana el postor (`mComprador`) si
    su puja supera a la del otro candidato (`pujaAjeno < pujaComprador`), sin
    mirar el mérito. -/
def ventaDeCargo (mComprador mAjeno pujaComprador pujaAjeno : Nat) : Estudio41.CasoSeleccion :=
  { esfera := .comun
  , mCercano := mComprador
  , mAjeno := mAjeno
  , eligeCercano := decide (pujaAjeno < pujaComprador) }

/-- (1) Corrupción del cargo común por subasta (v0.41): si quien puja más tiene
        menos mérito (`mComprador < mAjeno` y `pujaAjeno < pujaComprador`),
        vender el cargo viola `Estudio41.RespetaEsfera`, mientras la selección
        imparcial la respeta siempre.
    (2) Impunidad comprada (v0.40): si quien manda queda exento de sanción
        mientras el ciudadano paga `s` (`0 < g < s`), se rompe la reciprocidad
        ante la ley y abusar conviene estrictamente al exento.
    (3) Límites monetarios ante daño moral, ingresos y vida (v0.38): ningún pago
        sin reconocimiento repara el daño moral, cualquier precio finito `M`
        asignado a una muerte es superado por daños leves, y valorar el mismo
        daño corporal por ingresos rompe la igualdad.
    (4) Esfera legítima del precio: en bienes sustituibles, el precio está
        permitido y reduce estrictamente el desperdicio bajo escasez cambiante,
        mientras cargos públicos y dignidad/vida quedan fuera del mercado. -/
theorem limites_morales_del_mercado :
    (∀ mComprador mAjeno pujaComprador pujaAjeno : Nat,
      mComprador < mAjeno → pujaAjeno < pujaComprador →
      ¬ Estudio41.RespetaEsfera (ventaDeCargo mComprador mAjeno pujaComprador pujaAjeno) ∧
      Estudio41.RespetaEsfera (Estudio41.seleccionImparcial mComprador mAjeno)) ∧
    (∀ g s : Nat, 0 < g → g < s →
      ¬ Estudio40.EsReciproco (Estudio40.regimenAsimetrico s) ∧
      Estudio40.beneficioNetoDominaAbusar (Estudio40.regimenAsimetrico s) .arbitro g) ∧
    ((∀ minimo pago : Nat, ¬ Estudio38.reparadoMoral minimo ⟨pago, false⟩) ∧
      (∀ M d : Nat, 0 < d → M < (M + 1) * d) ∧
      Estudio38.costePorIngreso 1 2 < Estudio38.costePorIngreso 10 2) ∧
    (permitePrecioDeMercado .sustituible = true ∧
      permitePrecioDeMercado .cargoPublico = false ∧
      permitePrecioDeMercado .dignidadYVida = false ∧
      ∀ cBajo cAlto : Nat, cBajo < cAlto → ∀ r : Recurso,
        costeTotalDosEstados cBajo cAlto eligeConPrecio <
        costeTotalDosEstados cBajo cAlto (planCiego r)) := by
  refine ⟨?_, ?_, ?_, ⟨rfl, rfl, rfl, ?_⟩⟩
  · intro mC mA pC pA hm hp
    refine ⟨?_, (Estudio41.esfera_privada_y_nepotismo.2.2.1.2.2 mC mA).1⟩
    intro hresp
    have hsel : (ventaDeCargo mC mA pC pA).eligeCercano = true := decide_eq_true hp
    have hle : mA ≤ mC := hresp hsel
    exact Nat.not_le_of_gt hm hle
  · intro g s hg hgs
    have h := Estudio40.nadie_juez_en_propia_causa.1 g s hg hgs
    exact ⟨h.2.2, h.2.1⟩
  · exact ⟨Estudio38.alcance_de_la_reparacion.2.1,
      Estudio38.alcance_de_la_reparacion.2.2.2.1,
      Estudio38.alcance_de_la_reparacion.2.2.1⟩
  · exact ventaja_del_calculo_con_precios.2.2.1

end Estudio44
