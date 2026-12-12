import Estudio_v10.Gravedad
import Estudio_v19.Poblacion
/- El límite de la cooperación. En una población homogénea de t seres, cada uno vive al nivel
   f t. Crecer de t a t + 1: los t que ya existen pasan de f t a f (t + 1), y llega uno que
   siente, al nivel f (t + 1). -/
namespace Estudio19
open Estudio10

def crecer (f : Nat → Int) (t : Nat) : Existentes × Nuevos :=
  (List.replicate t (f t, f (t + 1)), [(true, f (t + 1))])

theorem suma_replicada (t : Nat) (a b : Int) :
    antes (List.replicate t (a, b)) = t * a ∧ despues (List.replicate t (a, b)) = t * b := by
  induction t with
  | zero => simp [antes, despues]
  | succ t ih =>
    simp only [List.replicate_succ, antes, despues, ih.1, ih.2]
    push_cast
    constructor <;> (rw [Int.add_mul, Int.one_mul]; omega)

-- Crecer de uno en uno. La vía personal lo aprueba si ya había alguien, su nivel sube y la
-- vida del nuevo merece vivirse. La suma lo aprueba si lo que pierde cada uno, por el número
-- de los que ya existían, es menor que el nivel del nuevo: cambia pérdidas de unos por la vida
-- de otro.
theorem crecer_de_uno_en_uno (f : Nat → Int) (t : Nat) :
    (Personal (crecer f t).1 (crecer f t).2 ↔ 0 < t ∧ f t < f (t + 1) ∧ 0 < f (t + 1)) ∧
    (SumaSube (crecer f t).1 (crecer f t).2 ↔ t * (f t - f (t + 1)) < f (t + 1)) := by
  obtain ⟨a, d⟩ := suma_replicada t (f t) (f (t + 1))
  refine ⟨⟨fun ⟨_, ⟨p, hp, lt⟩, m⟩ => ?_, fun ⟨ht, lt, pos⟩ =>
    ⟨fun p hp => ?_, ⟨(f t, f (t + 1)), ?_, lt⟩, fun x hx _ => ?_⟩⟩, ?_⟩
  · obtain ⟨ht, rfl⟩ := List.mem_replicate.mp hp
    exact ⟨Nat.pos_of_ne_zero ht, lt, m _ (List.mem_singleton_self _) rfl⟩
  · obtain ⟨_, rfl⟩ := List.mem_replicate.mp hp
    exact Int.le_of_lt lt
  · exact List.mem_replicate.mpr ⟨Nat.pos_iff_ne_zero.mp ht, rfl⟩
  · rw [List.mem_singleton.mp hx]
    exact pos
  · show antes (List.replicate t (f t, f (t + 1))) <
        despues (List.replicate t (f t, f (t + 1))) + llegan [(true, f (t + 1))] ↔ _
    rw [a, d, Int.mul_sub]
    simp only [llegan]
    omega

-- Una curva de Smith y Malthus: el nivel de cada uno sube mientras crecer permite repartir
-- mejor el trabajo, y baja cuando faltan recursos.
def nivel : Nat → Int
  | 1 => 5
  | 2 => 8
  | 3 => 9
  | 4 => 9
  | 5 => 8
  | 6 => 7
  | 7 => 6
  | 8 => 5
  | 9 => 4
  | 10 => 3
  | _ => 0

-- La vía personal aprueba crecer hasta 3 seres, con nivel 9. La suma aprueba crecer hasta 6,
-- donde cada uno vive al nivel 7.
theorem la_cooperacion_tiene_un_limite :
    (List.range 9).map (fun t => decide (Personal (crecer nivel (t + 1)).1
        (crecer nivel (t + 1)).2)) =
      [true, true, false, false, false, false, false, false, false] ∧
    (List.range 9).map (fun t => decide (SumaSube (crecer nivel (t + 1)).1
        (crecer nivel (t + 1)).2)) =
      [true, true, true, true, true, false, false, false, false] ∧
    (List.range 10).map (fun t => ((t + 1 : Nat) : Int) * nivel (t + 1)) =
      [5, 16, 27, 36, 40, 42, 42, 40, 36, 30] := by
  decide

-- Una población (n, k): n seres viven, cada uno, una vida de nivel k. Hipótesis alternativa:
-- es mejor la que tiene más suma de niveles.
abbrev porSuma (x y : Carga) : Prop := y.1 * y.2 < x.1 * x.2

-- La suma cumple los pequeños pasos de la v0.10 entre niveles positivos. Con su transitividad,
-- el resultado de la v0.10 da la conclusión de Parfit: bastantes vidas de nivel j son mejores
-- que n vidas de cualquier nivel l mayor. La vía personal no da ningún paso: si todos bajan un
-- nivel, los que ya existen pierden, sea cual sea la vida de quienes llegan.
theorem la_suma_llega_a_la_conclusion_de_parfit (j l : Nat) (hj : 0 < j) (h : j < l) :
    Transitiva porSuma ∧ PequenosPasos porSuma j l ∧
    (∀ n, 0 < n → ∃ m, 0 < m ∧ porSuma (m, j) (n, l)) ∧
    ∀ (n : Nat) (k : Int) (nuevos : Nuevos), 0 < n →
      ¬ Personal (List.replicate n (k + 1, k)) nuevos := by
  have t : Transitiva porSuma := fun _ _ _ h₁ h₂ => Nat.lt_trans h₂ h₁
  have p : PequenosPasos porSuma j l := fun k hk _ n _ => by
    refine ⟨n * (k + 1) + 1, Nat.succ_pos _, ?_⟩
    show n * (k + 1) < (n * (k + 1) + 1) * k
    have := Nat.le_mul_of_pos_right (n * (k + 1)) (Nat.lt_of_lt_of_le hj hk)
    rw [Nat.add_mul, Nat.one_mul]
    omega
  exact ⟨t, p, pequenos_pasos_llevan_a_agregar porSuma t j l p h, fun n k nuevos hn =>
    la_cooperacion_no_ve_quien_siente.2.1 _ nuevos
      ⟨(k + 1, k), List.mem_replicate.mpr ⟨Nat.pos_iff_ne_zero.mp hn, rfl⟩, Int.lt_succ k⟩⟩

end Estudio19
