import Estudio_v40.Contrapesos

/-!
# Estudio v0.53 · Control del árbitro sin pagos fijos y límite de la apatía ciudadana

Endurece `Estudio_v40.Contrapesos` retirando dos supuestos fuertes que estaban
ocultos en los pagos fijados a mano `(2, 1, 4)`:
1. **Parametrización completa sin números fijos:** las conclusiones sobre
   contrapesos y colusión se prueban para cualesquiera pagos
   `pSolo < pHonesto < pColusion` y `pSancion < pHonesto`.
2. **Coste ciudadano de verificar y movilizarse (Olson 1965):** transparencia y
   revocación formal ya no activan automáticamente el castigo a la colusión;
   sólo movilizan cuando el daño individual percibido supera el coste personal
   de verificar y organizarse (`costeOrg < perdidaIndiv`).
3. **Contramodelo al optimismo de v0.40 (costes dispersos):** incluso con
   `transparente = true` y `revocable = true`, si el daño total `D` de la
   colusión se reparte entre `N` ciudadanos de modo que `D ≤ N * costeOrg`,
   ningún ciudadano aislado compensa movilizarse y reaparece `(corrupto, corrupto)`
   como equilibrio estable más rentable que la honestidad.
4. **Recuperación al abaratar la vigilancia y su propio límite:** reducir el
   coste efectivo de verificación y revocación por debajo de `D / N` devuelve
   `(honesto, honesto)` como único equilibrio —pero sólo mientras sigan activas
   tanto la transparencia como la revocación.
-/

namespace Estudio53

/-- Pago paramétrico del órgano A en el juego de dos contrapesos:
    - honesto: `pHonesto` (haga lo que haga el otro);
    - corrupto en solitario frente a un órgano honesto: `pSolo` (denunciado);
    - colusión `(corrupto, corrupto)`: `pSancion` si la ciudadanía se moviliza,
      `pColusion` si no se moviliza. -/
def pagoOrganoA (pSolo pHonesto pColusion pSancion : Nat) (moviliza : Bool) :
    Estudio40.Actitud → Estudio40.Actitud → Nat
  | .honesto,  _         => pHonesto
  | .corrupto, .honesto  => pSolo
  | .corrupto, .corrupto => if moviliza then pSancion else pColusion

/-- Juego simétrico para el órgano B. -/
def pagoOrganoB (pSolo pHonesto pColusion pSancion : Nat) (moviliza : Bool)
    (a b : Estudio40.Actitud) : Nat :=
  pagoOrganoA pSolo pHonesto pColusion pSancion moviliza b a

/-- La ciudadanía se moviliza para sancionar la colusión si y sólo si dispone
    de transparencia efectiva, capacidad de revocación y su pérdida individual
    supera el coste personal de verificar y organizarse. -/
def ciudadanoMoviliza (transparente revocable : Bool) (perdidaIndiv costeOrg : Nat) : Bool :=
  transparente && revocable && decide (costeOrg < perdidaIndiv)

/-- Daño individual cuando un perjuicio total `danoTotal` se reparte entre
    `poblacion` ciudadanos. -/
def perdidaPorCiudadano (danoTotal poblacion : Nat) : Nat :=
  danoTotal / poblacion

private theorem equilibrio_con_movilizacion
    (pSolo pHonesto pColusion pSancion : Nat)
    (hsh : pSolo < pHonesto) (hph : pSancion < pHonesto) :
    ∀ a b : Estudio40.Actitud,
      Estudio40.EsEquilibrioPago
        (pagoOrganoA pSolo pHonesto pColusion pSancion true)
        (pagoOrganoB pSolo pHonesto pColusion pSancion true) a b ↔
      (a = .honesto ∧ b = .honesto) := by
  intro a b
  constructor
  · intro ⟨hA, hB⟩
    cases a <;> cases b
    · exact ⟨rfl, rfl⟩
    · have h := hB .honesto
      simp [pagoOrganoB, pagoOrganoA] at h
      omega
    · have h := hA .honesto
      simp [pagoOrganoA] at h
      omega
    · have h := hA .honesto
      simp [pagoOrganoA] at h
      omega
  · rintro ⟨rfl, rfl⟩
    constructor
    · intro a'
      cases a' <;> simp [pagoOrganoA] <;> omega
    · intro b'
      cases b' <;> simp [pagoOrganoB, pagoOrganoA] <;> omega

private theorem colusion_sin_movilizacion
    (pSolo pHonesto pColusion pSancion : Nat)
    (hhc : pHonesto < pColusion) :
    Estudio40.EsEquilibrioPago
      (pagoOrganoA pSolo pHonesto pColusion pSancion false)
      (pagoOrganoB pSolo pHonesto pColusion pSancion false) .corrupto .corrupto ∧
    pagoOrganoA pSolo pHonesto pColusion pSancion false .honesto .honesto <
      pagoOrganoA pSolo pHonesto pColusion pSancion false .corrupto .corrupto := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro a'
    cases a' <;> simp [pagoOrganoA] <;> omega
  · intro b'
    cases b' <;> simp [pagoOrganoB, pagoOrganoA] <;> omega
  · simp [pagoOrganoA, hhc]

private theorem div_le_of_le_mul_aux (D N c : Nat) (hN : 0 < N) (hle : D ≤ N * c) :
    D / N ≤ c :=
  Nat.le_of_mul_le_mul_left (Nat.le_trans (Nat.mul_div_le D N) hle) hN

/-- (1) Generalización paramétrica de v0.40: para cualesquiera pagos con
        `pSolo < pHonesto < pColusion` y `pSancion < pHonesto`, la movilización
        ciudadana se activa si y sólo si coinciden transparencia, revocación y
        `costeOrg < perdidaIndiv`; cuando se activa, `(honesto, honesto)` es el
        único equilibrio de Nash.
    (2) Contramodelo por apatía racional (incluso con `transparente = true` y
        `revocable = true`): si `perdidaIndiv ≤ costeOrg`, la ciudadanía no se
        moviliza y `(corrupto, corrupto)` reaparece como equilibrio estable con
        pago estrictamente mayor que ser honesto.
    (3) Dispersión de costes (Olson 1965): para todo daño total `D`, población
        `N > 0` y coste individual `c` con `D ≤ N * c`, el perjuicio individual
        `D / N ≤ c` bloquea la movilización incluso con transparencia y
        revocación formales, manteniendo viva la colusión.
    (4) Recuperación al abaratar la verificación/revocación (`cBajo < D / N`) y
        su límite necesario: abaratar el coste devuelve `(honesto, honesto)`
        como único equilibrio si hay transparencia y revocación, pero si falta
        cualquiera de las dos, ni siquiera `cBajo = 0` elimina la colusión. -/
theorem control_parametrico_y_apatia :
    (∀ pSolo pHonesto pColusion pSancion : Nat,
      pSolo < pHonesto → pSancion < pHonesto →
      ∀ (t r : Bool) (perd coste : Nat),
        (ciudadanoMoviliza t r perd coste = true ↔
          t = true ∧ r = true ∧ coste < perd) ∧
        (ciudadanoMoviliza t r perd coste = true →
          ∀ a b : Estudio40.Actitud,
            Estudio40.EsEquilibrioPago
              (pagoOrganoA pSolo pHonesto pColusion pSancion (ciudadanoMoviliza t r perd coste))
              (pagoOrganoB pSolo pHonesto pColusion pSancion (ciudadanoMoviliza t r perd coste))
              a b ↔ (a = .honesto ∧ b = .honesto))) ∧
    (∀ pSolo pHonesto pColusion pSancion perd coste : Nat,
      pHonesto < pColusion → perd ≤ coste →
      ciudadanoMoviliza true true perd coste = false ∧
      Estudio40.EsEquilibrioPago
        (pagoOrganoA pSolo pHonesto pColusion pSancion (ciudadanoMoviliza true true perd coste))
        (pagoOrganoB pSolo pHonesto pColusion pSancion (ciudadanoMoviliza true true perd coste))
        .corrupto .corrupto ∧
      pagoOrganoA pSolo pHonesto pColusion pSancion (ciudadanoMoviliza true true perd coste)
        .honesto .honesto <
      pagoOrganoA pSolo pHonesto pColusion pSancion (ciudadanoMoviliza true true perd coste)
        .corrupto .corrupto) ∧
    (∀ pSolo pHonesto pColusion pSancion D N c : Nat,
      pHonesto < pColusion → 0 < N → D ≤ N * c →
      perdidaPorCiudadano D N ≤ c ∧
      ciudadanoMoviliza true true (perdidaPorCiudadano D N) c = false ∧
      Estudio40.EsEquilibrioPago
        (pagoOrganoA pSolo pHonesto pColusion pSancion
          (ciudadanoMoviliza true true (perdidaPorCiudadano D N) c))
        (pagoOrganoB pSolo pHonesto pColusion pSancion
          (ciudadanoMoviliza true true (perdidaPorCiudadano D N) c))
        .corrupto .corrupto) ∧
    ((∀ pSolo pHonesto pColusion pSancion D N cAlto cBajo : Nat,
        pSolo < pHonesto → pHonesto < pColusion → pSancion < pHonesto →
        0 < N → D ≤ N * cAlto → cBajo < perdidaPorCiudadano D N →
        ciudadanoMoviliza true true (perdidaPorCiudadano D N) cAlto = false ∧
        ciudadanoMoviliza true true (perdidaPorCiudadano D N) cBajo = true ∧
        ∀ a b : Estudio40.Actitud,
          Estudio40.EsEquilibrioPago
            (pagoOrganoA pSolo pHonesto pColusion pSancion
              (ciudadanoMoviliza true true (perdidaPorCiudadano D N) cBajo))
            (pagoOrganoB pSolo pHonesto pColusion pSancion
              (ciudadanoMoviliza true true (perdidaPorCiudadano D N) cBajo))
            a b ↔ (a = .honesto ∧ b = .honesto)) ∧
      (∀ pSolo pHonesto pColusion pSancion perd : Nat,
        pHonesto < pColusion →
        ciudadanoMoviliza false true perd 0 = false ∧
        ciudadanoMoviliza true false perd 0 = false ∧
        Estudio40.EsEquilibrioPago
          (pagoOrganoA pSolo pHonesto pColusion pSancion (ciudadanoMoviliza false true perd 0))
          (pagoOrganoB pSolo pHonesto pColusion pSancion (ciudadanoMoviliza false true perd 0))
          .corrupto .corrupto ∧
        Estudio40.EsEquilibrioPago
          (pagoOrganoA pSolo pHonesto pColusion pSancion (ciudadanoMoviliza true false perd 0))
          (pagoOrganoB pSolo pHonesto pColusion pSancion (ciudadanoMoviliza true false perd 0))
          .corrupto .corrupto)) := by
  refine ⟨?_, ?_, ?_, ⟨?_, ?_⟩⟩
  · intro pSolo pHonesto pColusion pSancion hsh hph t r perd coste
    constructor
    · simp only [ciudadanoMoviliza, Bool.and_eq_true, decide_eq_true_eq, and_assoc]
    · intro hmov
      rw [hmov]
      exact equilibrio_con_movilizacion pSolo pHonesto pColusion pSancion hsh hph
  · intro pSolo pHonesto pColusion pSancion perd coste hhc hle
    have hfalse : ciudadanoMoviliza true true perd coste = false := by
      simp [ciudadanoMoviliza]
      omega
    rw [hfalse]
    have hcol := colusion_sin_movilizacion pSolo pHonesto pColusion pSancion hhc
    exact ⟨rfl, hcol.1, hcol.2⟩
  · intro pSolo pHonesto pColusion pSancion D N c hhc hN hle
    have hdiv : perdidaPorCiudadano D N ≤ c := div_le_of_le_mul_aux D N c hN hle
    have hfalse : ciudadanoMoviliza true true (perdidaPorCiudadano D N) c = false := by
      simp [ciudadanoMoviliza]
      omega
    rw [hfalse]
    have hcol := colusion_sin_movilizacion pSolo pHonesto pColusion pSancion hhc
    exact ⟨hdiv, rfl, hcol.1⟩
  · intro pSolo pHonesto pColusion pSancion D N cAlto cBajo hsh _ hph hN hle hcBajo
    have hdiv : perdidaPorCiudadano D N ≤ cAlto := div_le_of_le_mul_aux D N cAlto hN hle
    have hfalse : ciudadanoMoviliza true true (perdidaPorCiudadano D N) cAlto = false := by
      simp [ciudadanoMoviliza]
      omega
    have htrue : ciudadanoMoviliza true true (perdidaPorCiudadano D N) cBajo = true := by
      simp [ciudadanoMoviliza, hcBajo]
    refine ⟨hfalse, htrue, ?_⟩
    rw [htrue]
    exact equilibrio_con_movilizacion pSolo pHonesto pColusion pSancion hsh hph
  · intro pSolo pHonesto pColusion pSancion perd hhc
    have hcol := colusion_sin_movilizacion pSolo pHonesto pColusion pSancion hhc
    have hf1 : ciudadanoMoviliza false true perd 0 = false := rfl
    have hf2 : ciudadanoMoviliza true false perd 0 = false := rfl
    rw [hf1, hf2]
    exact ⟨rfl, rfl, hcol.1, hcol.1⟩

end Estudio53
