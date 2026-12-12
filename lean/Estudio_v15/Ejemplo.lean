import Estudio_v15.Conciencia
import Estudio_v14.Ejemplo

/- Estudio v0.15 · Ejemplos. Los daños y niveles son los del ejemplo de la v0.14: una molestia, un
   dolor intenso en el nivel nd y muertes que quitan f + 1 unidades de futuro, en el nivel
   3 · (f + 1). -/
namespace Estudio15

open Estudio11 Estudio14

-- Tender a infinito. `porSuma`: una carga es peor si suma más niveles. Es un modelo, no una
-- propuesta.
abbrev porSuma (nd : Nat) (x y : Nat × Dano) : Prop := y.1 * nivel nd y.2 < x.1 * nivel nd x.2

theorem nivel_pos (nd : Nat) (h : 0 < nd) : ∀ d, 0 < nivel nd d
  | .molestia => Nat.one_pos
  | .dolor => h
  | .muerte _ => by simp only [nivel]; omega

-- Con la suma de niveles se cumplen la transitividad, el número, la gravedad y los pasos entre
-- muertes. Cualquier daño, en número suficiente, supera a cualquier número de muertes, y ningún
-- número fijo de un mismo daño supera a todas las muertes: el peso de la muerte crece sin
-- límite con el futuro que quita, pero cada muerte tiene un peso finito.
theorem tender_a_infinito_es_sumar (nd : Nat) (h : 0 < nd) :
    Transitiva (porSuma nd) ∧ Numero (porSuma nd) ∧ Gravedad (graveEj nd) (porSuma nd) ∧
    PasosEntreMuertes (porSuma nd) Dano.muerte ∧
    (∀ d f n, ∃ m, porSuma nd (m, d) (n, .muerte f)) ∧
    (∀ d N, ∃ f, ¬ porSuma nd (N, d) (1, .muerte f)) := by
  have pos := nivel_pos nd h
  have basta : ∀ d k, ∃ m, k < m * nivel nd d := fun d k =>
    ⟨k + 1, Nat.lt_of_lt_of_le (Nat.lt_succ_self k) (Nat.le_mul_of_pos_right _ (pos d))⟩
  refine ⟨fun _ _ _ h₁ h₂ => Nat.lt_trans h₂ h₁,
    fun d _ _ _ l => Nat.mul_lt_mul_of_pos_right l (pos d),
    fun _ _ _ hn g => Nat.mul_lt_mul_of_pos_left g hn,
    fun f n _ => ?_, fun d f n => basta d _, fun d N => ⟨N * nivel nd d, ?_⟩⟩
  · obtain ⟨m, hm⟩ := basta (.muerte f) (n * nivel nd (.muerte (f + 1)))
    exact ⟨m, Nat.pos_of_ne_zero (by rintro rfl; simp at hm), hm⟩
  · simp only [porSuma, nivel, Nat.one_mul]; omega

-- Ser infinito. Que cada muerte pese más que cualquier número de daños que no son muertes es la
-- relevancia de clase de la v0.11 con la clase de las muertes. Si el dolor intenso es más grave
-- que la muerte más corta, ningún régimen con gravedad la cumple. Si toda muerte es más grave que
-- cualquier daño pasajero, la cumple un régimen con transitividad, número y pasos entre muertes.
abbrev esMuerte (d : Dano) : Prop := ∃ f, d = .muerte f

theorem ser_infinito_exige_separar :
    (¬ ∃ peor : Nat × Dano → Nat × Dano → Prop, Gravedad (graveEj 4) peor ∧
      RelevanciaDeClase esMuerte peor) ∧
    ∃ peor : Nat × Dano → Nat × Dano → Prop, Transitiva peor ∧ Numero peor ∧
      Gravedad (graveEj 2) peor ∧ PasosEntreMuertes peor Dano.muerte ∧
      RelevanciaDeClase esMuerte peor := by
  obtain ⟨igual, ⟨peor, t, n, g, p, r⟩, -⟩ := el_ejemplo_de_la_interrupcion
  exact ⟨fun ⟨peor, g, r⟩ => separacion_necesaria (graveEj 4) esMuerte peor g r (.muerte 0) .dolor
      ⟨0, rfl⟩ (fun ⟨_, h⟩ => Dano.noConfusion h) (by decide),
    peor, t, n, g, p, fun d e m hm hd he => r d e m hm ((igual d).2 hd) fun h => he ((igual e).1 h)⟩

-- El ser lejano y el último. Tres seres. Destinos: seguir; morir; sufrir un dolor intenso y
-- morir; seguir en agonía. `danoD` ordena los destinos por gravedad para quien los vive, con los
-- niveles del ejemplo de la v0.14: perder la unidad de futuro pesa 3, el dolor intenso 4, y la
-- agonía más que morir.
inductive Ser where
  | x | w | z
  deriving DecidableEq

inductive Destino where
  | sigue | muere | sufre | agoniza

def danoD : Destino → Nat
  | .sigue => 0
  | .muere => 3
  | .sufre => 7
  | .agoniza => 10

def quedaD : Destino → Bool
  | .sigue => true
  | .agoniza => true
  | _ => false

def hay (o : Ser → Destino) : Bool := quedaD (o .x) || quedaD (o .w) || quedaD (o .z)

def total (o : Ser → Destino) : Nat := danoD (o .x) + danoD (o .w) + danoD (o .z)

-- La comparación de siempre, aquí por suma de niveles, y por encima una prima sin límite.
abbrev indivEj (o₁ o₂ : Ser → Destino) : Prop := total o₁ < total o₂

abbrev conPrima (o₁ o₂ : Ser → Destino) : Prop :=
  (hay o₁ = true ∧ hay o₂ = false) ∨ (hay o₁ = hay o₂ ∧ indivEj o₁ o₂)

theorem hay_iff (o : Ser → Destino) : hay o = true ↔ ∃ s, quedaD (o s) = true := by
  simp only [hay, Bool.or_eq_true]
  constructor
  · rintro ((h | h) | h) <;> exact ⟨_, h⟩
  · rintro ⟨s, h⟩
    cases s <;> simp [h]

theorem conPrima_cumple :
    SigueLoIndividual (fun f => quedaD f = true) conPrima indivEj ∧
    Prima (fun f => quedaD f = true) conPrima := by
  refine ⟨fun o₁ o₂ h₁ h₂ => ?_, fun o₁ o₂ h₁ h₂ => .inl ⟨(hay_iff o₁).2 h₁, ?_⟩⟩
  · simp only [conPrima, (hay_iff o₁).2 h₁, (hay_iff o₂).2 h₂]
    simp
  · cases e : hay o₂
    · rfl
    · exact absurd ((hay_iff o₂).1 e) h₂

-- x sigue o muere; w sufre o muere sin dolor; z, al que ninguna opción afecta, tiene en las dos el
-- destino dz.
def salvaX (dz : Destino) : Ser → Destino
  | .x => .sigue
  | .w => .sufre
  | .z => dz

def evitaDolor (dz : Destino) : Ser → Destino
  | .x => .muere
  | .w => .muere
  | .z => dz

def agonia : Ser → Destino
  | .x => .agoniza
  | _ => .muere

def fin : Ser → Destino := fun _ => .muere

-- Si z sigue, es mejor ahorrar el dolor de w; si z no sigue, es mejor que x siga, y la elección
-- depende de z. Si sólo queda x, en agonía, y para él morir es menos grave, la prima prefiere que
-- siga.
theorem el_ejemplo_del_ser_lejano :
    conPrima (evitaDolor .sigue) (salvaX .sigue) ∧ ¬ conPrima (salvaX .sigue) (evitaDolor .sigue) ∧
    conPrima (salvaX .muere) (evitaDolor .muere) ∧ ¬ NoDependeDeAjenos conPrima ∧
    conPrima agonia fin ∧ danoD (fin .x) < danoD (agonia .x) ∧
    ¬ RespetaAlUnico conPrima (fun _ f g => danoD f < danoD g) := by
  obtain ⟨si, p⟩ := conPrima_cumple
  refine ⟨by decide, by decide, by decide,
    la_prima_depende_de_ajenos _ conPrima indivEj si p (salvaX .sigue) (evitaDolor .sigue)
      (salvaX .muere) (evitaDolor .muere) .z .x (by decide)
      (fun t h => by cases t <;> first | exact absurd rfl h | exact ⟨rfl, rfl⟩)
      rfl rfl rfl (by decide) rfl (fun t h => by cases t <;> first | exact absurd rfl h | decide)
      (by decide),
    by decide, by decide, ?_⟩
  exact (la_prima_contra_el_ultimo _ conPrima _ p agonia fin .x
    (fun t h => by cases t <;> first | exact absurd rfl h | rfl)
    (fun t h => by cases t <;> first | exact absurd rfl h | decide) rfl (by decide) (by decide)).2

end Estudio15
