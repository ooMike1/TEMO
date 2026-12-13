import Estudio_v45.MonopolioSinEstado
import Estudio_v46.ComplejidadComoBarrera
import Estudio_v44.CeguerasPrecio

/-!
# Estudio v0.49 · Concentración de validación y ceguera ante bienes comunes físicos

Demuestra dos límites estructurales propios de las redes abiertas sin Estado
(Nakamoto 2008; v0.43, v0.44, v0.45, v0.46):
1. **Seguridad condicionada a la dispersión de poder (ataque mayoritario,
   Nakamoto 2008):** la resistencia de un registro abierto sin árbitro depende
   estrictamente de que el poder honesto supere al poder coordinado atacante
   (`poderAtacante < poderHonesto`); si la concentración o un cártel alcanza
   `poderHonesto ≤ poderAtacante`, la seguridad cae (`false`).
2. **Tendencia a concentración sin intervención estatal (v0.45 y v0.46):**
   cuando operar un nodo o equipamiento de validación exige un coste fijo `F`
   superior al margen del participante pequeño pero asumible por el grande
   (`fSimple ≤ mPeq < F ≤ mGra`), el coste fijo expulsa al pequeño y concentra
   la validación; además persisten el efecto de red (`n₂ < n₁`) y el cártel
   voluntario.
3. **Ceguera ante bienes comunes físicos (v0.43 y v0.44):** un protocolo que
   sólo contabiliza recompensas internas sin reflejar el coste sobre un recurso
   físico compartido (`costeCobrado = 0`) aprueba la actividad privada mientras
   `u + 1` participantes colapsan el bien común de capacidad `u ≥ 1`; sólo un
   límite compartido sostenible (`Estudio43.EsCuotaSostenible`) evita el colapso.
-/

namespace Estudio49

/-- Condición de seguridad del consenso abierto (Nakamoto 2008): la red resiste
    manipulación mientras el poder honesto supere estrictamente al poder
    coordinado de un atacante o cártel (`poderAtacante < poderHonesto`). -/
def redSegura (poderHonesto poderAtacante : Nat) : Bool :=
  decide (poderAtacante < poderHonesto)

/-- (1) Caracterización exacta de seguridad frente a captura mayoritaria:
        `redSegura h a = true ↔ a < h`; con mayoría honesta (`a < h`) resiste
        (`true`), pero bajo concentración o cártel mayoritario (`h ≤ a`) falla
        (`false`).
    (2) Concentración sin Estado (v0.45 y v0.46): un coste fijo de validación
        `fSimple ≤ mPeq < F ≤ mGra` expulsa al pequeño participante y deja al
        grande (`viableBajoNorma`), y el efecto de red amplía toda ventaja
        inicial (`n₂ < n₁ < nuevoTamanoRed1 n₁ n₂`).
    (3) Bienes comunes físicos (v0.43 y v0.44): para toda capacidad `u ≥ 1` y
        recompensa privada `b > 0`, sin internalizar el daño externo (`0`), el
        incentivo interno aprueba la actividad (`true`) y `u + 1` participantes
        colapsan el recurso compartido (`colapsa = true`), mientras una cuota
        sostenible evita el colapso (`false`). -/
theorem concentracion_y_bienes_comunes :
    ((∀ h a : Nat, redSegura h a = true ↔ a < h) ∧
      (∀ h a : Nat, a < h → redSegura h a = true) ∧
      (∀ h a : Nat, h ≤ a → redSegura h a = false)) ∧
    ((∀ fSimple F mPeq mGra : Nat,
        fSimple ≤ mPeq → mPeq < F → F ≤ mGra →
        Estudio46.viableBajoNorma mPeq fSimple = true ∧
        Estudio46.viableBajoNorma mPeq F = false ∧
        Estudio46.viableBajoNorma mGra F = true) ∧
      (∀ n₁ n₂ : Nat, n₂ < n₁ →
        n₁ < Estudio45.nuevoTamanoRed1 n₁ n₂ ∧
        n₂ < Estudio45.nuevoTamanoRed1 n₁ n₂)) ∧
    (∀ u b : Nat, 1 ≤ u → 0 < b →
      Estudio44.apruebaSoloPrecioPrivado b 0 = true ∧
      Estudio43.colapsa u (u + 1) = true ∧
      ∀ n q : Nat, Estudio43.EsCuotaSostenible u n q →
        Estudio43.colapsa u (n * q) = false) := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩
  · intro h a
    simp [redSegura]
  · intro h a hlt
    simp [redSegura, hlt]
  · intro h a hle
    simp [redSegura]
    omega
  · intro fS F mP mG h1 h2 h3
    have hcl := Estudio46.complejidad_legal_opacidad_y_barrera.2.2.1 fS F mP mG h1 h2 h3
    exact ⟨hcl.1, hcl.2.2.1, hcl.2.2.2⟩
  · intro n₁ n₂ hlt
    have hred := Estudio45.monopolios_sin_estado.2.2.1 n₁ n₂ hlt
    exact ⟨hred.2.1, hred.2.2⟩
  · exact Estudio44.cegueras_del_precio_solo.1

end Estudio49
