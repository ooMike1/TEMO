/- Estudio v0.9 · La ruta de la identidad personal (Parfit).
   Una etapa es una persona en un momento y `dueno` dice de quién es cada una.
   `importa x y` mide cuánto une a la etapa x con la etapa y la relación que se
   toma por decisiva: la conexión psicológica directa, la continuidad u otra.
   `razon x y`: la etapa x tiene alguna razón para aliviar el sufrimiento de y. -/
namespace Estudio09

-- Sólo importa esa relación: si x tiene razón respecto de y, la tiene respecto
-- de toda etapa que le importe al menos tanto.
abbrev SoloImporta {E : Type} (importa : E → E → Nat) (razon : E → E → Prop) : Prop :=
  ∀ x y z, importa x y ≤ importa x z → razon x y → razon x z

-- Prudencia plena: cada etapa tiene razón respecto de todas las de su vida.
abbrev PrudenciaPlena {E P : Type} (dueno : E → P) (razon : E → E → Prop) : Prop :=
  ∀ x y, dueno y = dueno x → razon x y

-- Alcance exacto: con las dos premisas, x tiene razón respecto de z en todos los
-- regímenes exactamente cuando z le importa al menos tanto como alguna etapa propia.
theorem alcance_de_la_ruta_de_parfit {E P : Type} (dueno : E → P) (importa : E → E → Nat)
    (x z : E) :
    (∀ razon, SoloImporta importa razon → PrudenciaPlena dueno razon → razon x z) ↔
    ∃ y, dueno y = dueno x ∧ importa x y ≤ importa x z :=
  ⟨fun h => h (fun x z => ∃ y, dueno y = dueno x ∧ importa x y ≤ importa x z)
      (fun _ _ _ hyz ⟨w, hw, hwy⟩ => ⟨w, hw, Nat.le_trans hwy hyz⟩)
      (fun _ y hy => ⟨y, hy, Nat.le_refl _⟩),
   fun ⟨y, hy, hyz⟩ _ solo prudente => solo x y z hyz (prudente x y hy)⟩

-- El egoísmo a lo largo de la vida, razón exactamente respecto de las etapas
-- propias, cumple la primera premisa exactamente cuando la frontera entre
-- personas es un salto: cada etapa ajena importa menos que cualquier propia.
theorem egoismo_y_frontera {E P : Type} (dueno : E → P) (importa : E → E → Nat) :
    SoloImporta importa (fun x y => dueno y = dueno x) ↔
    ∀ x y z, dueno y = dueno x → dueno z ≠ dueno x → importa x z < importa x y :=
  ⟨fun h x y z hy hz => Nat.lt_of_not_le fun hyz => hz (h x y z hyz hy),
   fun h x y z hyz hy => Classical.byContradiction fun hz => Nat.not_le_of_lt (h x y z hy hz) hyz⟩

-- Ejemplo: 0, 1 y 2 son Ana hoy, mañana y de anciana; 3 es Bruno hoy.
abbrev deAna (x : Fin 4) : Bool := x.val < 3

-- Conexión directa: 2 con la propia etapa, 1 entre momentos contiguos de Ana y
-- 0 en lo demás. Ana de anciana ya no guarda conexión directa con Ana hoy.
def conexion (x y : Fin 4) : Nat :=
  match x.val, y.val with
  | 0, 0 | 1, 1 | 2, 2 | 3, 3 => 2
  | 0, 1 | 1, 0 | 1, 2 | 2, 1 => 1
  | _, _ => 0

-- Continuidad: una cadena de conexiones une todas las etapas de Ana y a nadie más.
def continuidad (x y : Fin 4) : Nat := if deAna x = deAna y then 1 else 0

-- Con la conexión y la prudencia plena, Ana hoy tiene razón respecto de Bruno.
-- El egoísta tiene dos salidas coherentes: tomar por decisiva la continuidad, o
-- renunciar a la prudencia plena y atender sólo a las etapas conectadas.
theorem dos_salidas_del_egoista :
    (∀ razon, SoloImporta conexion razon → PrudenciaPlena deAna razon → razon 0 3) ∧
    (SoloImporta continuidad (fun x y => deAna y = deAna x) ∧ deAna 3 ≠ deAna 0) ∧
    (SoloImporta conexion (fun x y => 1 ≤ conexion x y) ∧
      ¬ 1 ≤ conexion 0 2 ∧ ¬ 1 ≤ conexion 0 3) :=
  ⟨(alcance_de_la_ruta_de_parfit deAna conexion 0 3).2 ⟨2, by decide, by decide⟩,
   ⟨by decide, by decide⟩, by decide⟩

end Estudio09
