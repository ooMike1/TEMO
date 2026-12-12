import Estudio_v37.FalloLocal
import Estudio_v43.Interdependencia

/-!
# Estudio v0.46 · Presión social basada en moral compartida y sus límites estructurales

Formaliza cuándo las normas morales informales sostenidas por reputación y
presión social bastan sin legislación estatal coercitiva, y cuatro límites
estructurales donde la presión social sola fracasa (Mill 1859; Bicchieri,
Muldoon y Sontuoso 2023; Ostrom 2000; Hart 1961 vía Green y Adams 2025):
1. **Suficiencia parcial en comunidades visibles:** cuando el freno moral propio
   más la pérdida reputacional superan la tentación de abusar (`tent < m + rep`),
   cumplir domina estrictamente a abusar con coste coercitivo cero (`0`).
2. **Fallo 1 — Anonimato o inmunidad reputacional:** si `m = 0` y `rep = 0`,
   cualquier tentación positiva (`0 < tent`) vuelve rentable abusar; la presión
   informal desaparece.
3. **Fallo 2 — Castigo social costoso (polizón en el boicot):** cuando sancionar
   o boicotear cuesta `c > 0` al individuo mientras abstenerse cuesta `0`,
   cada persona prefiere estrictamente que el coste lo pague otro.
4. **Fallo 3 — Abuso mayoritario, rumor sin pruebas y daños a distancia/comunes:**
   sin garantía procesal de prueba, un rumor falso castiga al inocente (`0 < s`)
   mientras exigir prueba lo protege (`0`); además, la presión local falla ante
   daños a vecinos lejanos (`Estudio37`), minorías atrapadas sin salida
   (`Estudio37.tiraniaLocal`) y colapso acumulativo de bienes comunes
   (`Estudio43`).
-/

namespace Estudio46

/-- Coste individual de aplicar una sanción social (boicot o confrontación):
    `c` si el ciudadano interviene, `0` si se abstiene esperando que actúen otros. -/
def costeSancionIndividual (c : Nat) (sanciona : Bool) : Nat :=
  if sanciona then c else 0

/-- Sanción informal basada únicamente en rumor o presión de grupo sin prueba
    imparcial: castiga con `s` en cuanto circula un rumor (`rumor = true`). -/
def sancionPorRumor (rumor : Bool) (s : Nat) : Nat :=
  if rumor then s else 0

/-- Sanción bajo garantía procesal mínima de prueba: sólo aplica `s` cuando la
    falta queda efectivamente comprobada (`culpable = true`). -/
def sancionConPruebas (culpable : Bool) (s : Nat) : Nat :=
  if culpable then s else 0

/-- (1) Suficiencia parcial sin ley: si `tent < m + rep`, la combinación de freno
        moral y pérdida reputacional supera estrictamente la tentación con coste
        coercitivo cero.
    (2) Fallo por anonimato o inmunidad reputacional: con `m = 0`, `rep = 0` y
        `0 < tent`, abusar supera estrictamente al freno informal (`0 < tent`).
    (3) Fallo por castigo costoso: para todo coste personal `c > 0`, abstenerse
        cuesta estrictamente menos que asumir solo el coste de sancionar.
    (4) Fallo por rumor sin pruebas, tiranía mayoritaria sobre minoría sin
        salida, daño a terceros lejanos y colapso de bienes comunes (v0.37,
        v0.43): ante un rumor falso (`culpable = false`, `rumor = true`) con
        `0 < s`, el linchamiento informal daña al inocente mientras la garantía
        probatoria lo protege (`0`), y persisten los fallos locales y comunes. -/
theorem presion_social_y_sus_limites :
    (∀ tent m rep : Nat, tent < m + rep →
      tent < m + rep ∧ costeSancionIndividual 0 false = 0) ∧
    (∀ tent : Nat, 0 < tent → 0 + 0 < tent) ∧
    (∀ c : Nat, 0 < c →
      costeSancionIndividual c false < costeSancionIndividual c true) ∧
    (∀ s : Nat, 0 < s →
      sancionConPruebas false s = 0 ∧
      0 < sancionPorRumor true s ∧
      sancionConPruebas false s < sancionPorRumor true s) ∧
    (Estudio37.bienArriba false < Estudio37.bienArriba true ∧
      Estudio37.apruebaLocal Estudio37.tiraniaLocal ∧
      Estudio37.tiraniaLocal.puedeSalir = false ∧
      ∀ u : Nat, 1 ≤ u → Estudio43.colapsa u (u + 1) = true) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro tent m rep h
    exact ⟨h, rfl⟩
  · intro tent ht
    exact ht
  · intro c hc
    exact hc
  · intro s hs
    exact ⟨rfl, hs, hs⟩
  · refine ⟨Estudio37.limites_descentralizacion.1.1,
            Estudio37.limites_descentralizacion.2.2.1,
            Estudio37.limites_descentralizacion.2.2.2, ?_⟩
    intro u hu
    simp [Estudio43.colapsa]

end Estudio46
