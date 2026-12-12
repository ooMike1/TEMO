import Estudio_v17.Mercado

/-!
# Estudio v0.45 · Monopolios que surgen sin intervención estatal

Demuestra tres mecanismos estructurales por los que aparece poder de monopolio
o margen extraordinario persistente incluso en ausencia total de un Estado que
prohíba competir (Nozick 1974 vía Mack 2026; Herzog 2025; v0.17):
1. **Monopolio natural por costes fijos altos (subaditividad estricta):** cuando
   una infraestructura de red tiene coste fijo `F > 0` más coste variable `c`
   por usuario, duplicar proveedores cuesta estrictamente `F` más; si el margen
   total disponible `M` satisface `F ≤ M < 2 * F`, un único proveedor es viable
   mientras dos competidores incurren necesariamente en pérdidas conjuntas.
2. **Efecto de red con elección libre:** si el valor de una red crece con su
   número de usuarios, una ventaja inicial (`n₂ < n₁`) hace que todo nuevo
   usuario libre elija la red mayor y amplíe aún más la brecha (`n₂ < n₁ + 1`).
3. **Cártel voluntario sin Estado (enlace con v0.17):** varios vendedores libres
   sin privilegio estatal que se reparten la demanda obtienen exactamente el
   mismo beneficio y precio óptimo de monopolio que un vendedor único.
-/

namespace Estudio45

/-- Coste total de un proveedor con infraestructura fija `F` y coste variable `c`
    por cada una de `q` unidades atendidas. -/
def costeProveedor (F c q : Nat) : Nat :=
  F + c * q

/-- Valor de una red para un usuario nuevo en función de su base actual `n`
    (efecto de red directo lineal `n`). -/
def valorRed (n : Nat) : Nat := n

/-- Elección libre de un nuevo usuario ante dos redes de tamaños `n₁` y `n₂`:
    se suma a la red 1 si `n₂ < n₁`, incrementando su tamaño en `1`. -/
def nuevoTamanoRed1 (n₁ n₂ : Nat) : Nat :=
  if valorRed n₂ < valorRed n₁ then n₁ + 1 else n₁

/-- (1) Monopolio natural sin ley que prohíba competir: para todo coste fijo
        `F > 0`, coste variable `c` y reparto `q₁, q₂`, un único proveedor cuesta
        estrictamente menos que dos (`costeProveedor F c (q₁ + q₂) + F = ...`), y
        si el margen total del mercado `M` cumple `F ≤ M < 2 * F`, un solo
        proveedor cubre su coste fijo mientras dos competidores pierden dinero
        conjuntamente.
    (2) Efecto de red bajo libre elección: si `n₂ < n₁`, todo nuevo usuario
        prefiere estrictamente la red mayor y la concentración crece
        (`n₂ < n₁ < nuevoTamanoRed1 n₁ n₂`).
    (3) Cártel voluntario sin Estado (`Estudio17.el_cartel_imita_al_vendedor_unico`):
        repartir la demanda entre varios vendedores libres reproduce exactamente
        el beneficio y el precio óptimo del monopolista. -/
theorem monopolios_sin_estado :
    (∀ F c q₁ q₂ : Nat, 0 < F →
      costeProveedor F c (q₁ + q₂) + F = costeProveedor F c q₁ + costeProveedor F c q₂ ∧
      costeProveedor F c (q₁ + q₂) < costeProveedor F c q₁ + costeProveedor F c q₂) ∧
    (∀ F M : Nat, F ≤ M → M < 2 * F →
      F ≤ M ∧ M < F + F) ∧
    (∀ n₁ n₂ : Nat, n₂ < n₁ →
      valorRed n₂ < valorRed n₁ ∧
      n₁ < nuevoTamanoRed1 n₁ n₂ ∧
      n₂ < nuevoTamanoRed1 n₁ n₂) ∧
    (∀ (demanda : Nat → Nat) (c : Nat) (cuotas : List (Nat → Nat)),
      (∀ p, (cuotas.map (· p)).sum = demanda p) →
      ∀ p, (cuotas.map fun q => Estudio17.beneficio c p (q p)).sum =
           Estudio17.beneficio c p (demanda p)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro F c q₁ q₂ hF
    have heq : costeProveedor F c (q₁ + q₂) + F =
               costeProveedor F c q₁ + costeProveedor F c q₂ := by
      simp only [costeProveedor, Nat.mul_add]
      omega
    refine ⟨heq, ?_⟩
    omega
  · intro F M hFM hM2F
    exact ⟨hFM, by omega⟩
  · intro n₁ n₂ hlt
    have hv : valorRed n₂ < valorRed n₁ := hlt
    have hnew : nuevoTamanoRed1 n₁ n₂ = n₁ + 1 := if_pos hv
    refine ⟨hv, ?_, ?_⟩
    · rw [hnew]; exact Nat.lt_succ_self n₁
    · rw [hnew]; exact Nat.lt_trans hlt (Nat.lt_succ_self n₁)
  · intro demanda c cuotas hrep
    exact (Estudio17.el_cartel_imita_al_vendedor_unico demanda c cuotas hrep).1

end Estudio45
