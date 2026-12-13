import Estudio_v46.ComplejidadComoBarrera

/-!
# Estudio v0.54 · Efecto trinquete en emergencias y caducidad automática

Analiza el mecanismo por el que las crisis reales amplían el alcance normativo
o competencial de forma acumulativa (Higgs 1987) sin necesidad de asumir mala
fe inicial, junto con los dos fallos simétricos de los frenos rígidos:
1. **Efecto trinquete sin caducidad automática:** si cada crisis añade `e`
   facultades excepcionales y, al terminar, sólo se retiran `r < e`, bastan un
   número finito de crisis genuinas para rebasar la capacidad ciudadana de
   auditoría `K`, apagar `Estudio46.transparenciaEfectiva` y reabrir el
   equilibrio de colusión `(corrupto, corrupto)` en `Estudio_v40`.
2. **Preservación con caducidad automática (`r = e`):** si las facultades
   excepcionales caducan al cerrar la crisis, el alcance vuelve a `P0 ≤ K` tras
   cualquier número `k` de crisis, conservando `(honesto, honesto)` como único
   equilibrio.
3. **Contramodelo 1 (prohibir toda respuesta excepcional):** ante una crisis
   real de duración `Tcrisis > 0` cuyo daño por periodo supera el coste de la
   medida excepcional (`cEmerg < dCrisis`), impedir la respuesta temporal causa
   estrictamente más daño social que actuar con caducidad.
4. **Contramodelo 2 (caducidad prematura bloqueada en crisis activa):** si la
   caducidad expira en `Tcad < Tcrisis` mientras la crisis sigue activa y no se
   renueva por bloqueo político, los periodos sin cobertura (`Tcrisis - Tcad`)
   producen daño evitable frente a renovar hasta el fin verificado de la crisis.
-/

namespace Estudio54

/-- Alcance o complejidad acumulada tras `k` crisis cuando cada una suma `e`
    facultades excepcionales y la retirada ordinaria sólo devuelve `r ≤ e`. -/
def poderConTrinquete (P0 e r k : Nat) : Nat :=
  P0 + k * (e - r)

/-- Alcance tras `k` crisis con caducidad automática completa (`r = e`): al
    cerrar cada crisis vuelve al nivel base `P0`. -/
def poderConCaducidad (P0 e k : Nat) : Nat :=
  poderConTrinquete P0 e e k

/-- Daño total durante una crisis real de duración `Tcrisis` si se prohíbe toda
    respuesta excepcional (daño `dCrisis` por periodo). -/
def costeSinRespuesta (Tcrisis dCrisis : Nat) : Nat :=
  Tcrisis * dCrisis

/-- Coste total de actuar con respuesta excepcional (`cEmerg` por periodo)
    durante toda la duración real `Tcrisis` con caducidad al terminar. -/
def costeRespuestaCompleta (Tcrisis cEmerg : Nat) : Nat :=
  Tcrisis * cEmerg

/-- Coste total si la respuesta excepcional caduca de forma prematura en `Tcad`
    y el resto de la crisis (`Tcrisis - Tcad`) queda sin cobertura por bloqueo. -/
def costeCaducidadPrematura (Tcrisis Tcad cEmerg dCrisis : Nat) : Nat :=
  Tcad * cEmerg + (Tcrisis - Tcad) * dCrisis

/-- (1) Trinquete en tiempo finito: incluso partiendo de un marco transparente
        (`P0 ≤ K`), si `r < e` existe un número finito de crisis `k` tras el
        cual `K < poderConTrinquete P0 e r k`, se apaga la transparencia
        efectiva y reaparece la colusión `(corrupto, corrupto)` en `Estudio40`.
    (2) Caducidad automática (`r = e`): tras cualquier número `k` de crisis,
        `poderConCaducidad P0 e k = P0 ≤ K`, conservando transparencia efectiva
        y `(honesto, honesto)` como único equilibrio.
    (3) Contramodelo de parálisis (prohibir respuesta excepcional): si
        `0 < Tcrisis` y `cEmerg < dCrisis`, no actuar cuesta estrictamente más
        que responder durante la crisis (`costeRespuestaCompleta < costeSinRespuesta`).
    (4) Contramodelo de caducidad prematura bloqueada: si `Tcad < Tcrisis` y
        `cEmerg < dCrisis`, cortar la respuesta antes del fin real de la crisis
        cuesta estrictamente más que renovarla hasta `Tcrisis`
        (`costeRespuestaCompleta < costeCaducidadPrematura`). -/
theorem efecto_trinquete_emergencias :
    (∀ P0 K e r : Nat, P0 ≤ K → r < e →
      ∃ k : Nat,
        K < poderConTrinquete P0 e r k ∧
        Estudio46.transparenciaEfectiva (poderConTrinquete P0 e r k) K = false ∧
        Estudio40.EsEquilibrioPago
          (Estudio40.pagoA (Estudio46.transparenciaEfectiva (poderConTrinquete P0 e r k) K) true)
          (Estudio40.pagoB (Estudio46.transparenciaEfectiva (poderConTrinquete P0 e r k) K) true)
          .corrupto .corrupto) ∧
    (∀ P0 K e k : Nat, P0 ≤ K →
      poderConCaducidad P0 e k = P0 ∧
      Estudio46.transparenciaEfectiva (poderConCaducidad P0 e k) K = true ∧
      ∀ a b : Estudio40.Actitud,
        Estudio40.EsEquilibrioPago
          (Estudio40.pagoA (Estudio46.transparenciaEfectiva (poderConCaducidad P0 e k) K) true)
          (Estudio40.pagoB (Estudio46.transparenciaEfectiva (poderConCaducidad P0 e k) K) true)
          a b →
        a = .honesto ∧ b = .honesto) ∧
    (∀ Tcrisis cEmerg dCrisis : Nat, 0 < Tcrisis → cEmerg < dCrisis →
      costeRespuestaCompleta Tcrisis cEmerg < costeSinRespuesta Tcrisis dCrisis) ∧
    (∀ Tcrisis Tcad cEmerg dCrisis : Nat, Tcad < Tcrisis → cEmerg < dCrisis →
      costeRespuestaCompleta Tcrisis cEmerg <
        costeCaducidadPrematura Tcrisis Tcad cEmerg dCrisis) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro P0 K e r hPK hre
    refine ⟨K - P0 + 1, ?_⟩
    have hpos : 0 < e - r := Nat.sub_pos_of_lt hre
    have hmul : K - P0 + 1 ≤ (K - P0 + 1) * (e - r) := Nat.le_mul_of_pos_right _ hpos
    have hgt : K < poderConTrinquete P0 e r (K - P0 + 1) := by
      unfold poderConTrinquete
      omega
    have hfail := Estudio46.complejidad_legal_opacidad_y_barrera.2.1 _ K hgt
    exact ⟨hgt, hfail.1, hfail.2.1⟩
  · intro P0 K e k hPK
    have heq : poderConCaducidad P0 e k = P0 := by
      unfold poderConCaducidad poderConTrinquete
      simp
    rw [heq]
    have hok := Estudio46.complejidad_legal_opacidad_y_barrera.1 P0 K hPK
    exact ⟨rfl, hok.1, hok.2.1⟩
  · intro Tcrisis cEmerg dCrisis hT hcd
    exact Nat.mul_lt_mul_of_pos_left hcd hT
  · intro Tcrisis Tcad cEmerg dCrisis hlt hcd
    unfold costeRespuestaCompleta costeCaducidadPrematura
    have hsplit : Tcad * cEmerg + (Tcrisis - Tcad) * cEmerg = Tcrisis * cEmerg := by
      rw [← Nat.add_mul, Nat.add_sub_cancel' (Nat.le_of_lt hlt)]
    have hrem : 0 < Tcrisis - Tcad := Nat.sub_pos_of_lt hlt
    have hlt2 : (Tcrisis - Tcad) * cEmerg < (Tcrisis - Tcad) * dCrisis :=
      Nat.mul_lt_mul_of_pos_left hcd hrem
    rw [← hsplit]
    exact Nat.add_lt_add_left hlt2 (Tcad * cEmerg)

end Estudio54
