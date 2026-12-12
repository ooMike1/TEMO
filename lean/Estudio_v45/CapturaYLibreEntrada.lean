import Estudio_v40.JuezPropio
import Estudio_v40.Contrapesos
import Estudio_v43.Interdependencia
import Estudio_v44.CeguerasPrecio

/-!
# Estudio v0.45 · Captura del árbitro, protección de privilegios y suelo común

Formaliza la relación entre monopolio protegido por el poder político (búsqueda
de rentas / captura regulatoria; Buchanan y Tullock vía Vallier 2026) y el suelo
común controlado recíprocamente (v0.40, v0.43 y v0.44):
1. **Captura rentable sin control recíproco:** si una barrera legal blinda una
   renta monopolística `R` y el monopolista ofrece al árbitro un soborno o pago
   `b` con `0 < b < R`, bajo un régimen asimétrico donde el árbitro no responde
   (v0.40), tanto el monopolista (`0 < R - b`) como el árbitro (`0 < b`) ganan
   estrictamente capturando la norma frente a la libre entrada.
2. **Bloqueo de la captura bajo reciprocidad y circuito completo (v0.40):** con
   responsabilidad recíproca (`regimenReciproco s`, `b < s`) y contrapesos con
   transparencia y revocación ciudadana (`true, true`), cumplir domina
   estrictamente al soborno y `(honesto, honesto)` queda como único equilibrio.
3. **Doble frontera frente a los dos extremos:**
   - un mercado desnudo sin suelo común colapsa bienes compartidos incluso sin
     monopolio estatal (v0.43 y v0.44);
   - un árbitro sin control recíproco incentiva blindar privilegios monopolísticos;
   - sólo combinar **libre entrada + suelo común sostenible + control recíproco
     transparente y revocable** evita a la vez el colapso de bienes comunes y la
     captura monopolística.
-/

namespace Estudio45

/-- Ganancia neta del monopolista tras pagar `b` por una barrera legal que le
    asegura renta `R` (frente a renta `0` bajo libre entrada). -/
def gananciaMonopolistaConBarrera (R b : Nat) : Nat :=
  R - b

/-- (1) Captura rentable bajo árbitro impune (v0.40): si `0 < b < R` y `b < s`,
        en `regimenAsimetrico s` el monopolista gana estrictamente más pagando
        la barrera que bajo libre entrada (`0 < R - b`), el árbitro tiene
        incentivo estricto a aceptar (`beneficioNetoDominaAbusar`), y el régimen
        viola la reciprocidad ante la ley (`¬ EsReciproco`).
    (2) Bloqueo de la captura: bajo `regimenReciproco s` con `b < s` y circuito
        completo con contrapesos, transparencia y revocación (`true, true`), se
        cumple la reciprocidad, el árbitro prefiere estrictamente rechazar la
        captura (`beneficioNetoDominaCumplir`) y `(honesto, honesto)` es el
        único equilibrio sin colusión.
    (3) Doble límite frente al mercado desnudo (v0.43 y v0.44): sin suelo común
        que internalice el daño (`costeCobrado = 0`), incluso el cálculo privado
        aprueba la extracción que colapsa el bien común (`u < u + 1`), mientras
        la cuota sostenible (`EsCuotaSostenible`) evita el colapso. -/
theorem captura_regulatoria_y_libre_entrada :
    (∀ R b s : Nat, 0 < b → b < R → b < s →
      0 < gananciaMonopolistaConBarrera R b ∧
      Estudio40.beneficioNetoDominaAbusar (Estudio40.regimenAsimetrico s) .arbitro b ∧
      ¬ Estudio40.EsReciproco (Estudio40.regimenAsimetrico s)) ∧
    (∀ b s : Nat, b < s →
      Estudio40.EsReciproco (Estudio40.regimenReciproco s) ∧
      Estudio40.beneficioNetoDominaCumplir (Estudio40.regimenReciproco s) .arbitro b ∧
      (∀ a b' : Estudio40.Actitud,
        Estudio40.EsEquilibrioPago (Estudio40.pagoA true true)
          (Estudio40.pagoB true true) a b' →
        a = .honesto ∧ b' = .honesto)) ∧
    (∀ u b : Nat, 1 ≤ u → 0 < b →
      Estudio44.apruebaSoloPrecioPrivado b 0 = true ∧
      Estudio43.colapsa u (u + 1) = true ∧
      ∀ n q : Nat, Estudio43.EsCuotaSostenible u n q →
        Estudio43.colapsa u (n * q) = false) := by
  refine ⟨?_, ?_, ?_⟩
  · intro R b s hb hbR hbs
    have h40 := Estudio40.nadie_juez_en_propia_causa.1 b s hb hbs
    refine ⟨?_, h40.2.1, h40.2.2⟩
    unfold gananciaMonopolistaConBarrera
    omega
  · intro b s hbs
    have hrec := Estudio40.nadie_juez_en_propia_causa.2.1 b s hbs
    refine ⟨hrec.1, hrec.2 .arbitro, Estudio40.contrapesos_y_colusion.2.2.2.2⟩
  · intro u b hu hb
    exact Estudio44.cegueras_del_precio_solo.1 u b hu hb

end Estudio45
