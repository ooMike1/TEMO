/- Estudio v0.24 · Qué puede exigirse. Quien recibe sabe cuánto ha ganado (v). Los demás sólo ven
   algunos datos, y cada dato deja abiertas varias ganancias compatibles con él. Una exigencia se
   calcula con lo que se ve. Impone si, al cumplirla, quien recibe queda peor que si no le
   hubieran confiado nada: si pide más de lo que ganó. -/
namespace Estudio24

-- Lo único que puede exigirse sin imponer nunca es lo que lo visible asegura que se ganó.
theorem exigir_lo_que_se_ve {Obs : Type} (compatible : Obs → Int → Prop) (piso : Obs → Int)
    (hp : ∀ o, compatible o (piso o)) (hm : ∀ o v, compatible o v → piso o ≤ v)
    (e : Obs → Int) :
    (∀ o v, compatible o v → e o ≤ v) ↔ ∀ o, e o ≤ piso o :=
  ⟨fun h o => h o (piso o) (hp o), fun h o v c => Int.le_trans (h o) (hm o v c)⟩

-- Dos casos en que sólo se ve lo adelantado, x. Un bien o un servicio: lo ganado puede ser
-- cualquier cantidad desde 0. El juego de la confianza de Berg, Dickhaut y McCabe (1995): lo
-- enviado llega triplicado, a la vista. En el primero, ninguna exigencia que nazca sólo de haber
-- confiado puede pedir nada sin imponer; en el segundo, pedir lo adelantado no impone.
theorem en_especie_y_en_dinero :
    (∀ e : Int → Int, (∀ x v, 0 ≤ v → e x ≤ v) ↔ ∀ x, e x ≤ 0) ∧
    (∀ e : Int → Int, (∀ x v, v = 3 * x → e x ≤ v) ↔ ∀ x, e x ≤ 3 * x) ∧
    ∀ x : Int, 0 ≤ x → x ≤ 3 * x :=
  ⟨fun e => exigir_lo_que_se_ve (fun _ v => 0 ≤ v) (fun _ => 0) (fun _ => Int.le_refl 0)
      (fun _ _ h => h) e,
   fun e => exigir_lo_que_se_ve (fun x v => v = 3 * x) (fun x => 3 * x) (fun _ => rfl)
      (fun o v (h : v = 3 * o) => show 3 * o ≤ v by omega) e,
   fun _ h => by omega⟩

-- Cuidar de quien confió, en la lectura que aquí se adopta: devolverle lo adelantado hasta donde
-- alcance lo ganado. Lo calcula quien recibe, que sabe v.
abbrev cuidar (x v : Int) : Int := min x v

-- Cuidar nunca impone y lo repone todo si y sólo si lo ganado alcanza. Es lo que más devuelve
-- entre los deberes que no imponen ni hacen ganar a quien confió. Y cuando lo visible no asegura
-- lo que pide, ninguna exigencia que nunca imponga llega a pedirlo.
theorem la_exigencia_callada {Obs : Type} (compatible : Obs → Int → Prop) (piso : Obs → Int)
    (hp : ∀ o, compatible o (piso o)) (hm : ∀ o v, compatible o v → piso o ≤ v) :
    (∀ x v, cuidar x v ≤ v ∧ (cuidar x v = x ↔ x ≤ v)) ∧
    (∀ d : Int → Int → Int, (∀ x v, d x v ≤ v ∧ d x v ≤ x) → ∀ x v, d x v ≤ cuidar x v) ∧
    (∀ e : Obs → Int, (∀ o v, compatible o v → e o ≤ v) →
      ∀ o x v, compatible o v → piso o < cuidar x v → e o < cuidar x v) := by
  refine ⟨fun x v => ⟨?_, ?_⟩, fun d h x v => ?_, fun e he o x v _ lt => ?_⟩
  · show min x v ≤ v
    omega
  · show min x v = x ↔ x ≤ v
    constructor <;> intro <;> omega
  · have := h x v
    show d x v ≤ min x v
    omega
  · have := (exigir_lo_que_se_ve compatible piso hp hm e).mp he o
    omega

-- Una oferta r, hecha antes de confiar, que quien recibe acepta sabiendo lo que ganará: la
-- acepta si y sólo si r no pasa de lo ganado. Lo pactado se calcula con la oferta y la
-- respuesta, que se ven.
abbrev acepta (r v : Int) : Bool := decide (r ≤ v)

def pactado (r : Int) : Bool → Int
  | true => r
  | false => 0

-- Lo pactado nunca impone y llega a r siempre que se acepta, aunque lo ganado no se vea. Una
-- exigencia que use la respuesta nunca impone si y sólo si no pide más de r a quien acepta ni
-- nada a quien rechaza: la respuesta sube lo exigible de 0 a lo aceptado.
theorem aceptar_revela (r : Int) (hr : 0 < r) :
    (∀ v, 0 ≤ v → pactado r (acepta r v) ≤ v) ∧
    (∀ v, r ≤ v → pactado r (acepta r v) = r) ∧
    ∀ e : Bool → Int, (∀ v, 0 ≤ v → e (acepta r v) ≤ v) ↔ e true ≤ r ∧ e false ≤ 0 := by
  have si : ∀ v, r ≤ v → acepta r v = true := fun _ h => decide_eq_true h
  have no : ∀ v, ¬ r ≤ v → acepta r v = false := fun _ h => decide_eq_false h
  refine ⟨fun v hv => ?_, fun v hv => by rw [si v hv]; rfl,
    fun e => ⟨fun h => ⟨?_, ?_⟩, fun ⟨h1, h2⟩ v hv => ?_⟩⟩
  · by_cases c : r ≤ v
    · rw [si v c]; exact c
    · rw [no v c]; exact hv
  · have := h r (Int.le_of_lt hr)
    rwa [si r (Int.le_refl r)] at this
  · have := h 0 (Int.le_refl 0)
    rwa [no 0 (by omega)] at this
  · by_cases c : r ≤ v
    · rw [si v c]; exact Int.le_trans h1 c
    · rw [no v c]; exact Int.le_trans h2 hv

-- Quien recibe algo sin pedirlo puede usarlo o dejarlo, y usarlo obliga a pagar r. Si lo sabe,
-- lo usa sólo si le compensa, y usarlo equivale a aceptar: nunca le deja peor. Si no lo sabe, lo
-- usa en cuanto gana algo, y el pago le deja peor exactamente cuando gana algo, pero menos que r.
theorem aprovechar_sabiendo_el_precio (r v : Int) (hv : 0 ≤ v) :
    pactado r (acepta r v) ≤ v ∧
    (pactado r (decide (0 < v)) ≤ v ↔ v = 0 ∨ r ≤ v) := by
  constructor
  · by_cases c : r ≤ v
    · rw [show acepta r v = true from decide_eq_true c]; exact c
    · rw [show acepta r v = false from decide_eq_false c]; exact hv
  · by_cases c : 0 < v
    · rw [show decide (0 < v) = true from decide_eq_true c]
      show r ≤ v ↔ _
      constructor <;> intro <;> omega
    · rw [show decide (0 < v) = false from decide_eq_false c]
      show (0 : Int) ≤ v ↔ _
      constructor <;> intro <;> omega

end Estudio24
