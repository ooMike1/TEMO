import Estudio_v45.MonopolioSinEstado
import Estudio_v46.ComplejidadComoBarrera

/-!
# Estudio v0.51 · Portabilidad e interoperabilidad frente al monopolio de red

Cierra la cuestión abierta en la v0.45 sobre cómo contrarrestar la concentración
por efecto de red (Herzog 2025; Hirschman 1970) sin conceder a un regulador
discrecional el poder de fijar precios (evitando el riesgo de captura de la
v0.40/v0.45), y fija el límite donde una estandarización técnica pesada se
vuelve a su vez barrera contra pequeños innovadores:
1. **Encierro de red (*lock-in*) de un incumbente peor:** sin interoperabilidad
   ni portabilidad, aunque el competidor entrante sea estrictamente mejor o más
   barato (`q1 < q2`), si la ventaja de tamaño de red más el coste de cambio
   supera esa mejora (`n2 + q2 < n1 + q1 + cCambio`), el usuario libre queda
   retenido en la red incumbente peor.
2. **Restauración de la competencia por calidad sin fijar precios:** con
   interoperabilidad (acceso a la red compartida `n1 + n2`) y portabilidad sin
   fricción (`cCambio = 0`), el efecto de red se cancela exactamente y el usuario
   prefiere al entrante si y sólo si su oferta es estrictamente mejor (`q1 < q2`),
   sea cual sea la ventaja inicial de tamaño `n2 < n1`.
3. **Insuficiencia de la interoperabilidad sin portabilidad:** si persiste un
   coste de cambio `cCambio` que iguala o supera la mejora (`q2 ≤ q1 + cCambio`),
   el usuario sigue sin poder premiar al entrante mejor (`q1 < q2`), probando la
   necesidad conjunta de abrir la red y bajar el coste de salida.
4. **Límite de la estandarización técnica pesada (`Estudio46.viableBajoNorma`):**
   si imponer un estándar complejo eleva el coste fijo de cumplimiento por encima
   del margen del pequeño competidor (`fAbierto ≤ mPeq < fPesado ≤ mGra`), el
   estándar pesado expulsa al pequeño innovador y protege al incumbente, mientras
   un estándar abierto ligero mantiene viables a ambos.
-/

namespace Estudio51

/-- Valor percibido por un usuario en la red incumbente (tamaño `n1`, calidad o
    valor neto `q1`) sin interoperabilidad. -/
def valorIncumbenteAislado (n1 q1 : Nat) : Nat :=
  Estudio45.valorRed n1 + q1

/-- Valor percibido al pasarse a un entrante aislado (tamaño `n2`, valor neto
    `q2`) asumiendo un coste de cambio `cCambio`. -/
def valorEntranteAislado (n2 q2 cCambio : Nat) : Nat :=
  Estudio45.valorRed n2 + q2 - cCambio

/-- Valor percibido en una red interoperable (base compartida `n1 + n2`) con
    valor neto `q` y coste de cambio `cCambio`. -/
def valorInteroperable (n1 n2 q cCambio : Nat) : Nat :=
  Estudio45.valorRed (n1 + n2) + q - cCambio

/-- (1) Encierro de un incumbente peor: con `q1 < q2` pero
        `n2 + q2 < n1 + q1 + cCambio`, el entrante mejor obtiene estrictamente
        menos valor percibido que el incumbente peor.
    (2) Interoperabilidad y portabilidad sin fricción (`cCambio = 0`): cancelan
        por completo el efecto de tamaño, de modo que el entrante vence si y
        sólo si `q1 < q2`, para cualquier `n2 < n1`.
    (3) Coste de cambio residual: incluso en red interoperable (`n1 + n2`), si
        `q1 < q2` pero `q2 ≤ q1 + cCambio`, el coste de cambio bloquea al
        entrante mejor.
    (4) Límite de la estandarización pesada (`Estudio46.viableBajoNorma`): un
        estándar técnico ligero (`fAbierto ≤ mPeq`) permite competir a pequeños
        y grandes, mientras un estándar pesado (`mPeq < fPesado ≤ mGra`) expulsa
        al pequeño (`false`) y deja al grande (`true`). -/
theorem portabilidad_y_monopolio_de_red :
    (∀ n1 n2 q1 q2 cCambio : Nat,
      0 < n1 →
      q1 < q2 →
      n2 + q2 < n1 + q1 + cCambio →
      valorEntranteAislado n2 q2 cCambio < valorIncumbenteAislado n1 q1) ∧
    (∀ n1 n2 q1 q2 : Nat,
      (valorInteroperable n1 n2 q1 0 < valorInteroperable n1 n2 q2 0 ↔ q1 < q2) ∧
      (n2 < n1 → q1 < q2 →
        valorInteroperable n1 n2 q1 0 < valorInteroperable n1 n2 q2 0)) ∧
    (∀ n1 n2 q1 q2 cCambio : Nat,
      q1 < q2 →
      q2 ≤ q1 + cCambio →
      valorInteroperable n1 n2 q2 cCambio ≤ valorInteroperable n1 n2 q1 0) ∧
    (∀ fAbierto fPesado mPeq mGra : Nat,
      fAbierto ≤ mPeq → mPeq < fPesado → fPesado ≤ mGra →
      Estudio46.viableBajoNorma mPeq fAbierto = true ∧
      Estudio46.viableBajoNorma mGra fAbierto = true ∧
      Estudio46.viableBajoNorma mPeq fPesado = false ∧
      Estudio46.viableBajoNorma mGra fPesado = true) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n1 n2 q1 q2 cCambio hn1 _ hlock
    unfold valorEntranteAislado valorIncumbenteAislado Estudio45.valorRed
    have hpos : 0 < n1 + q1 := Nat.lt_of_lt_of_le hn1 (Nat.le_add_right n1 q1)
    by_cases hle : cCambio ≤ n2 + q2
    · exact Nat.sub_lt_left_of_lt_add hle (by rw [Nat.add_comm cCambio]; exact hlock)
    · rw [Nat.sub_eq_zero_of_le (Nat.le_of_lt (Nat.lt_of_not_ge hle))]
      exact hpos
  · intro n1 n2 q1 q2
    unfold valorInteroperable Estudio45.valorRed
    simp only [Nat.sub_zero]
    constructor
    · exact ⟨Nat.lt_of_add_lt_add_left, fun h => Nat.add_lt_add_left h (n1 + n2)⟩
    · intro _ hq
      exact Nat.add_lt_add_left hq (n1 + n2)
  · intro n1 n2 q1 q2 cCambio _ hbloqueo
    unfold valorInteroperable Estudio45.valorRed
    simp only [Nat.sub_zero]
    exact Nat.sub_le_of_le_add (by
      rw [Nat.add_assoc (n1 + n2)]
      exact Nat.add_le_add_left hbloqueo (n1 + n2))
  · intro fA fP mP mG hAmP hmPfP hfPmG
    exact Estudio46.complejidad_legal_opacidad_y_barrera.2.2.1 fA fP mP mG hAmP hmPfP hfPmG

end Estudio51
