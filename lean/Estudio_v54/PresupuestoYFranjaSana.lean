import Estudio_v53.TensionEntrePilaresYLimites

/-!
# Estudio v0.54 · Inercia presupuestaria, competencia con salida y franja sana plural

Formaliza cómo un organismo público puede expandir su presupuesto por encima
del coste mínimo real incluso sin robo personal (Niskanen 1971), cómo la
comparación entre territorios y la salida creíble acotan esa holgura (Tiebout
1956; Hirschman 1970; v0.37), y cómo mantener el aparato público dentro de una
**franja sana plural** (`Lmin ≤ E ≤ K`) sin imponer un único tamaño dogmático
ni congelarlo a ciegas ante nuevas necesidades básicas:
1. **Holgura presupuestaria bajo monopolio sin alternativa (Niskanen 1971):**
   si un servicio vale `Vmax` para la ciudadanía y su coste mínimo real es
   `Cmin < Vmax`, en una propuesta de «todo o nada» sin alternativa cualquier
   presupuesto inflado `B` con `Cmin < B ≤ Vmax` sigue dejando saldo ciudadano
   no negativo (`0 ≤ Vmax - B`) mientras genera holgura `0 < B - Cmin`.
2. **Techo impuesto por referencia comparada y salida creíble:** si existe otro
   territorio o proveedor que presta el servicio a coste `Calt` con coste de
   cambio o salida `cSalida` tal que `Calt + cSalida < Vmax`, todo presupuesto
   por encima de `Calt + cSalida` activa la salida (`prefiereSalir = true`),
   reduciendo estrictamente la holgura máxima posible respecto al monopolio.
3. **Mantenimiento dentro de la franja sana plural (`Estudio53.enCorredorSano`):**
   en lugar de fijar un único «mínimo ideal», una regla de revisión que sólo
   admite cambios dentro de `[Lmin, K]` preserva indefinidamente garantías y
   transparencia y, siempre que `Lmin < K`, admite múltiples tamaños válidos
   distintos (`Lmin ≤ E1 < E2 ≤ K`) según lo que decida cada sociedad.
4. **Contramodelo de congelación presupuestaria o normativa ciega:** si una
   necesidad básica nueva eleva el suelo mínimo real de `Lmin` a `Lmin'` con
   `E0 < Lmin' ≤ K`, una congelación rígida (`E' = E0`) perfora el suelo mínimo
   (`preservaSueloMinimo = false`), mientras un ajuste acotado dentro de
   `[Lmin', K]` preserva ambos pilares.
-/

namespace Estudio54

/-- Holgura presupuestaria por encima del coste mínimo real `Cmin`. -/
def holguraPresupuestaria (B Cmin : Nat) : Nat :=
  B - Cmin

/-- Bajo propuesta «todo o nada» sin alternativa, la ciudadanía acepta el
    presupuesto `B` si no supera el valor `Vmax` del servicio. -/
def aceptaSinAlternativa (B Vmax : Nat) : Bool :=
  decide (B ≤ Vmax)

/-- Con alternativa comparable `Calt` y coste de salida `cSalida`, la ciudadanía
    sale o cambia si el presupuesto pedido `B` supera `Calt + cSalida`. -/
def prefiereSalir (B Calt cSalida : Nat) : Bool :=
  decide (Calt + cSalida < B)

/-- Regla de ajuste acotado a la franja sana: proyecta cualquier tamaño propuesto
    `propuesto` al intervalo `[Lmin, K]` (cuando `Lmin ≤ K`). -/
def ajustarAFranja (Lmin K propuesto : Nat) : Nat :=
  min K (max Lmin propuesto)

/-- (1) Inercia presupuestaria bajo monopolio (Niskanen): para todo
        `Cmin < B ≤ Vmax`, el presupuesto inflado es aceptado en «todo o nada»
        (`aceptaSinAlternativa = true`) pese a generar holgura estricta
        (`0 < holguraPresupuestaria B Cmin`).
    (2) Freno por referencia comparada y salida creíble: siempre que
        `Cmin ≤ Calt + cSalida < Vmax`, cualquier presupuesto por encima de
        `Calt + cSalida` dispara la salida (`prefiereSalir = true`), y la
        holgura máxima sostenible con salida es estrictamente menor que bajo
        monopolio (`holguraPresupuestaria (Calt + cSalida) Cmin < holguraPresupuestaria Vmax Cmin`).
    (3) Franja sana plural (sin tamaño único dogmático): para todo `Lmin ≤ K` y
        toda propuesta `prop`, `ajustarAFranja Lmin K prop` cae siempre en
        `Estudio53.enCorredorSano Lmin _ K`; y si `Lmin < K`, existen al menos
        dos tamaños distintos `E1 < E2` igualmente válidos dentro de la franja.
    (4) Contramodelo de congelación ciega: si el suelo mínimo real sube a
        `Lmin'` con `E0 < Lmin' ≤ K`, congelar en `E0` rompe
        `Estudio51.preservaSueloMinimo` (`false`), mientras ajustar dentro de la
        franja (`ajustarAFranja Lmin' K E0`) restaura `enCorredorSano Lmin' _ K`. -/
theorem presupuesto_y_franja_sana :
    (∀ Cmin B Vmax : Nat, Cmin < B → B ≤ Vmax →
      aceptaSinAlternativa B Vmax = true ∧
      0 < holguraPresupuestaria B Cmin) ∧
    (∀ Cmin Calt cSalida Vmax B : Nat,
      Cmin ≤ Calt + cSalida → Calt + cSalida < Vmax →
      (Calt + cSalida < B → prefiereSalir B Calt cSalida = true) ∧
      holguraPresupuestaria (Calt + cSalida) Cmin < holguraPresupuestaria Vmax Cmin) ∧
    ((∀ Lmin K prop : Nat, Lmin ≤ K →
        Estudio53.enCorredorSano Lmin (ajustarAFranja Lmin K prop) K) ∧
      (∀ Lmin K : Nat, Lmin < K →
        ∃ E1 E2 : Nat,
          E1 < E2 ∧
          Estudio53.enCorredorSano Lmin E1 K ∧
          Estudio53.enCorredorSano Lmin E2 K)) ∧
    (∀ E0 Lmin' K : Nat, E0 < Lmin' → Lmin' ≤ K →
      Estudio51.preservaSueloMinimo E0 Lmin' = false ∧
      Estudio53.enCorredorSano Lmin' (ajustarAFranja Lmin' K E0) K) := by
  refine ⟨?_, ?_, ⟨?_, ?_⟩, ?_⟩
  · intro Cmin B Vmax hCB hBV
    refine ⟨?_, ?_⟩
    · simp [aceptaSinAlternativa, hBV]
    · unfold holguraPresupuestaria
      exact Nat.sub_pos_of_lt hCB
  · intro Cmin Calt cSalida Vmax B hle hlt
    refine ⟨?_, ?_⟩
    · intro hB
      simp [prefiereSalir, hB]
    · unfold holguraPresupuestaria
      omega
  · intro Lmin K prop hLK
    unfold Estudio53.enCorredorSano ajustarAFranja
    have hlo : Lmin ≤ min K (max Lmin prop) :=
      Nat.le_min.mpr ⟨hLK, Nat.le_max_left _ _⟩
    have hhi : min K (max Lmin prop) ≤ K := Nat.min_le_left _ _
    exact ⟨by simp [Estudio51.preservaSueloMinimo, hlo],
           by simp [Estudio46.transparenciaEfectiva, hhi]⟩
  · intro Lmin K hlt
    refine ⟨Lmin, K, hlt, ?_, ?_⟩
    · exact ⟨by simp [Estudio51.preservaSueloMinimo],
             by simp [Estudio46.transparenciaEfectiva, Nat.le_of_lt hlt]⟩
    · exact ⟨by simp [Estudio51.preservaSueloMinimo, Nat.le_of_lt hlt],
             by simp [Estudio46.transparenciaEfectiva]⟩
  · intro E0 Lmin' K hEL hLK
    refine ⟨?_, ?_⟩
    · simp [Estudio51.preservaSueloMinimo]; omega
    · unfold Estudio53.enCorredorSano ajustarAFranja
      have hlo : Lmin' ≤ min K (max Lmin' E0) :=
        Nat.le_min.mpr ⟨hLK, Nat.le_max_left _ _⟩
      have hhi : min K (max Lmin' E0) ≤ K := Nat.min_le_left _ _
      exact ⟨by simp [Estudio51.preservaSueloMinimo, hlo],
             by simp [Estudio46.transparenciaEfectiva, hhi]⟩

end Estudio54
