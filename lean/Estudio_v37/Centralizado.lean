-- Estudio v0.37 · Cuándo la descentralización gana en justicia.
-- En asuntos separables (sin daño al vecino), una regla central uniforme impone a alguna comunidad
-- lo contrario de lo que necesita, mientras que la decisión descentralizada acierta para todas.
-- Además, un centro que carece de información local (Hayek 1945) no puede acertar en todos los
-- mundos, y la salida voluntaria (N4) protege frente a un fallo local cuando hay alternativas.

namespace Estudio37

/-- Dos comunidades (Norte `true` y Sur `false`) con necesidades locales opuestas: Norte necesita
`true` y Sur necesita `false`. -/
def necesidadOpuesta (k : Bool) : Bool := k

/-- Un centro único fija una única política uniforme `u` para ambas comunidades (`fun _ => u`). -/
def politicaCentral (u : Bool) : Bool → Bool := fun _ => u

/-- (1) Asuntos separables: si dos comunidades tienen necesidades locales distintas, toda política
central uniforme falla al menos en una comunidad, mientras que la decisión descentralizada acierta
en todas. (2) Información local (Hayek 1945): para cualquier tipo de mundos `M`, si dos mundos
`m1` y `m2` producen la misma señal global para el centro pero requieren respuestas distintas,
ningún decisor central basado en esa señal acierta en ambos mundos; en cambio, decisores locales
que observan su propio estado aciertan en todos los mundos. (3) Error concentrado frente a salida
voluntaria (N4): si el único centro falla, todas las comunidades soportan el error sin alternativa;
si falla una sola comunidad local y la otra acierta, quien puede cambiar de comunidad evita el
error. -/
theorem ventaja_descentralizada :
    ((∀ u : Bool, ∃ k : Bool, politicaCentral u k ≠ necesidadOpuesta k) ∧
      ∃ d : Bool → Bool, ∀ k : Bool, d k = necesidadOpuesta k) ∧
    (∀ {M S R : Type} (senalCentro : M → S) (optimo : M → R) (m1 m2 : M),
      senalCentro m1 = senalCentro m2 → optimo m1 ≠ optimo m2 →
      ¬ ∃ centro : S → R, ∀ m, centro (senalCentro m) = optimo m) ∧
    (∀ {M P R : Type} (estadoLocal : M → P → R),
      ∃ local_ : (P → R) → P → R, ∀ m k, local_ (estadoLocal m) k = estadoLocal m k) ∧
    ((∀ k : Bool, politicaCentral false k ≠ true) ∧
      ∃ d : Bool → Bool, d true = false ∧ d false = true ∧ ∃ destino : Bool, d destino = true) := by
  refine ⟨⟨fun u => by
        cases u
        · exact ⟨true, by decide⟩
        · exact ⟨false, by decide⟩,
      ⟨necesidadOpuesta, fun _ => rfl⟩⟩,
    fun senalCentro optimo m1 m2 hS hO ⟨centro, hc⟩ =>
      hO ((hc m1).symm.trans ((congrArg centro hS).trans (hc m2))),
    fun _ => ⟨fun e k => e k, fun _ _ => rfl⟩,
    ⟨fun _ h => (nomatch h),
      ⟨fun k => !k, rfl, rfl, ⟨false, rfl⟩⟩⟩⟩

end Estudio37
