import Estudio_v40.Contrapesos
import Estudio_v40.JuezPropio
import Estudio_v44.Calculo
import Estudio_v46.ComplejidadComoBarrera

/-!
# Estudio v0.56 · Valor añadido por trabajo frente a renta del recurso puro y control del valuador

Separa en cualquier mejora sobre un recurso natural dos componentes irreductibles:
el valor del recurso en bruto no creado (`vNat`) y el valor creado por el trabajo
y la inversión (`vTrab` con coste de esfuerzo `cEsf`), comparando cuotas sobre
uno u otro junto a sus riesgos institucionales:

1. **Invariancia del incentivo bajo renta pura del recurso (`tNat`):** una cuota
   que recae únicamente sobre el valor natural no creado deja exactamente igual la
   decisión marginal de mejorar (`cEsf + tTrab < vTrab`); en cambio, gravar o
   confiscar el fruto del trabajo (`tTrab = vTrab`) destruye el incentivo a
   mejorar.
2. **Compensación a los excluidos y cálculo con precios (`Estudio_v44`):** una
   renta positiva acotada al valor natural (`0 < tNat ≤ vNat`) compensa a quienes
   quedan excluidos sin frenar mejoras productivas ni romper las señales de
   escasez entre bienes sustituibles.
3. **Contraejemplo 1 · Sobrevaloración que invade el valor añadido:** si el
   valuador cobra por encima del valor bruto (`vNat + exceso` con `vTrab ≤ cEsf + exceso`),
   expulsa el proyecto productivo (`¬ proyectoViable`).
4. **Contraejemplo 2 · Valuador impune u opaco (`Estudio_v40`, `Estudio_v46`):**
   si quien fija la cuota es juez en causa propia (`regimenAsimetrico`), si la
   regla de valoración supera la capacidad ciudadana de auditoría (`K < L`), o si
   falta revocación, la colusión `(corrupto, corrupto)` domina.
5. **Restauración del valuador honesto:** sólo la transparencia efectiva (`L ≤ K`)
   con revocación y responsabilidad recíproca deja `(honesto, honesto)` como
   equilibrio único.
-/

namespace Estudio56

/-- Conveniencia marginal de añadir trabajo con mejora `vTrab` y coste `cEsf`
    sobre un recurso de valor bruto `vNat`, pagando cuota natural `tNat` y
    carga sobre la mejora `tTrab` (comparación sin resta truncada). -/
def mejoraConviene (vNat vTrab cEsf tNat tTrab : Nat) : Prop :=
  vNat + (cEsf + tNat + tTrab) < (vNat + vTrab) + tNat

/-- Viabilidad neta total del proyecto productivo bajo una cuota total cobrada
    `tCobrado`: el valor conjunto `vNat + vTrab` supera estrictamente `cEsf + tCobrado`. -/
def proyectoViable (vNat vTrab cEsf tCobrado : Nat) : Prop :=
  cEsf + tCobrado < vNat + vTrab

/-- (1) La conveniencia de mejorar equivale exactamente a `cEsf + tTrab < vTrab`,
        independiente de `vNat` y `tNat`; sin carga sobre el trabajo (`tTrab = 0`),
        toda mejora rentable (`cEsf < vTrab`) conviene y toda cuota `tNat ≤ vNat`
        deja el proyecto viable, mientras confiscar `vTrab` bloquea la mejora.
    (2) Toda renta natural positiva (`0 < tNat ≤ vNat`) genera compensación
        estricta (`0 < tNat`) preservando el incentivo a mejorar y el ahorro
        de escasez del cálculo con precios (`Estudio44`).
    (3) Contraejemplo de exceso fiscal/valuatorio: un recargo `exceso` sobre el
        valor natural que alcance la ganancia neta (`vTrab ≤ cEsf + exceso`)
        hace inviable el proyecto.
    (4) Contraejemplo institucional: sin reciprocidad (`regimenAsimetrico`), sin
        transparencia (`K < L`) o sin revocación, el valuador tiene incentivo de
        abuso y `(corrupto, corrupto)` es equilibrio de Nash (`Estudio40`, `Estudio46`).
    (5) Con transparencia efectiva (`L ≤ K`) y revocación ciudadana,
        `(honesto, honesto)` queda como equilibrio único (`Estudio46`). -/
theorem valor_anadido_renta_y_valuador :
    ((∀ vNat vTrab cEsf tNat tTrab : Nat,
        mejoraConviene vNat vTrab cEsf tNat tTrab ↔ cEsf + tTrab < vTrab) ∧
      (∀ vNat vTrab cEsf tNat : Nat, cEsf < vTrab →
        mejoraConviene vNat vTrab cEsf tNat 0 ∧
        ¬ mejoraConviene vNat vTrab cEsf tNat vTrab) ∧
      (∀ vNat vTrab cEsf tNat : Nat, cEsf < vTrab → tNat ≤ vNat →
        proyectoViable vNat vTrab cEsf tNat)) ∧
    ((∀ vNat vTrab cEsf tNat : Nat, 0 < tNat → tNat ≤ vNat → cEsf < vTrab →
        mejoraConviene vNat vTrab cEsf tNat 0 ∧
        proyectoViable vNat vTrab cEsf tNat ∧
        0 < tNat) ∧
      (∀ cBajo cAlto : Nat, cBajo < cAlto → ∀ r : Estudio44.Recurso,
        Estudio44.costeTotalDosEstados cBajo cAlto Estudio44.eligeConPrecio <
        Estudio44.costeTotalDosEstados cBajo cAlto (Estudio44.planCiego r))) ∧
    (∀ vNat vTrab cEsf exceso : Nat,
      cEsf < vTrab → vTrab ≤ cEsf + exceso →
      ¬ proyectoViable vNat vTrab cEsf (vNat + exceso)) ∧
    ((∀ g s : Nat, 0 < g → g < s →
        Estudio40.beneficioNetoDominaAbusar (Estudio40.regimenAsimetrico s) .arbitro g ∧
        ¬ Estudio40.EsReciproco (Estudio40.regimenAsimetrico s)) ∧
      (∀ L K : Nat, K < L →
        Estudio46.transparenciaEfectiva L K = false ∧
        Estudio40.EsEquilibrioPago
          (Estudio40.pagoA (Estudio46.transparenciaEfectiva L K) true)
          (Estudio40.pagoB (Estudio46.transparenciaEfectiva L K) true)
          .corrupto .corrupto) ∧
      (∀ L K : Nat, L ≤ K →
        Estudio40.EsEquilibrioPago
          (Estudio40.pagoA (Estudio46.transparenciaEfectiva L K) false)
          (Estudio40.pagoB (Estudio46.transparenciaEfectiva L K) false)
          .corrupto .corrupto)) ∧
    (∀ L K : Nat, L ≤ K →
      Estudio46.transparenciaEfectiva L K = true ∧
      ∀ a b : Estudio40.Actitud,
        Estudio40.EsEquilibrioPago
          (Estudio40.pagoA (Estudio46.transparenciaEfectiva L K) true)
          (Estudio40.pagoB (Estudio46.transparenciaEfectiva L K) true) a b →
        a = .honesto ∧ b = .honesto) := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩, ?_, ⟨?_, ?_, ?_⟩, ?_⟩
  · intro vNat vTrab cEsf tNat tTrab
    unfold mejoraConviene
    omega
  · intro vNat vTrab cEsf tNat hlt
    unfold mejoraConviene
    constructor <;> omega
  · intro vNat vTrab cEsf tNat hlt hle
    unfold proyectoViable
    omega
  · intro vNat vTrab cEsf tNat hpos hle hlt
    refine ⟨?_, ?_, hpos⟩
    · unfold mejoraConviene; omega
    · unfold proyectoViable; omega
  · exact Estudio44.ventaja_del_calculo_con_precios.2.2.1
  · intro vNat vTrab cEsf exceso _ hex
    unfold proyectoViable
    omega
  · intro g s hg hgs
    have h40 := Estudio40.nadie_juez_en_propia_causa.1 g s hg hgs
    exact ⟨h40.2.1, h40.2.2⟩
  · intro L K hKL
    have h46 := Estudio46.complejidad_legal_opacidad_y_barrera.2.1 L K hKL
    exact ⟨h46.1, h46.2.1⟩
  · intro L K hLK
    have ht : Estudio46.transparenciaEfectiva L K = true := by
      simp [Estudio46.transparenciaEfectiva, hLK]
    rw [ht]
    exact Estudio40.contrapesos_y_colusion.2.2.1.1
  · intro L K hLK
    have h46 := Estudio46.complejidad_legal_opacidad_y_barrera.1 L K hLK
    exact ⟨h46.1, h46.2.1⟩

end Estudio56
