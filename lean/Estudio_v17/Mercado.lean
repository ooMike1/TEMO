namespace Estudio17

-- Precios y cantidades son números naturales. «oferta p» es lo que los vendedores
-- venderían a precio p y «demanda p», lo que los compradores comprarían. Se vende lo
-- menor de las dos.
abbrev ventas (oferta demanda : Nat → Nat) (p : Nat) : Nat := min (oferta p) (demanda p)

abbrev Creciente (f : Nat → Nat) : Prop := ∀ p q, p ≤ q → f p ≤ f q
abbrev Decreciente (f : Nat → Nat) : Prop := ∀ p q, p ≤ q → f q ≤ f p

-- El cruce: a precio e la oferta no pasa de la demanda y a precio e + 1 la demanda no
-- pasa de la oferta. Ningún precio vende más que el mejor de los dos, y por encima del
-- cruce subir el precio nunca vende más.
theorem el_cruce_maximiza_las_ventas (oferta demanda : Nat → Nat)
    (o : Creciente oferta) (d : Decreciente demanda) (e : Nat)
    (h₁ : oferta e ≤ demanda e) (h₂ : demanda (e + 1) ≤ oferta (e + 1)) :
    (∀ p, ventas oferta demanda p ≤
      max (ventas oferta demanda e) (ventas oferta demanda (e + 1))) ∧
    ∀ p q, e < p → p ≤ q → ventas oferta demanda q ≤ ventas oferta demanda p := by
  refine ⟨fun p => ?_, fun p q hp hq => ?_⟩
  · rcases Nat.lt_or_ge e p with h | h
    · have := d (e + 1) p h
      simp only [ventas]; omega
    · have := o p e h
      simp only [ventas]; omega
  · have := d p q hq
    have := d (e + 1) p hp
    have := o (e + 1) p hp
    simp only [ventas]; omega

-- Beneficio de vender q unidades a precio p con un coste c por unidad.
abbrev beneficio (c p q : Nat) : Int := ((p : Int) - c) * q

-- Un cártel perfecto reparte entre sus miembros lo que se vende al precio pactado. A cada
-- precio, su beneficio conjunto es el de un vendedor único con el mismo coste, así que
-- le convienen los mismos precios.
theorem el_cartel_imita_al_vendedor_unico (demanda : Nat → Nat) (c : Nat)
    (cuotas : List (Nat → Nat)) (reparto : ∀ p, (cuotas.map (· p)).sum = demanda p) :
    (∀ p, (cuotas.map fun q => beneficio c p (q p)).sum = beneficio c p (demanda p)) ∧
    ∀ p, (∀ p', (cuotas.map fun q => beneficio c p' (q p')).sum ≤
        (cuotas.map fun q => beneficio c p (q p)).sum) ↔
      ∀ p', beneficio c p' (demanda p') ≤ beneficio c p (demanda p) := by
  have suma : ∀ p, (cuotas.map fun q => beneficio c p (q p)).sum = beneficio c p (demanda p) := by
    intro p
    rw [← reparto p]
    clear reparto
    induction cuotas with
    | nil => simp [beneficio]
    | cons q r ih =>
      simp only [List.map_cons, List.sum_cons, ih, beneficio, Int.natCast_add, Int.mul_add]
  exact ⟨suma, fun p => by simp only [suma]⟩

-- Inventar cuesta F y fabricar, c por unidad. Sólo se inventa si el margen a ese precio
-- cubre F. «acceso» es lo que se vende si se inventa, y cero si no.
def acceso (demanda : Nat → Nat) (c F p : Nat) : Nat :=
  if F ≤ (p - c) * demanda p then demanda p else 0

-- Ningún precio que no pase del coste de fabricar permite inventar. Cualquier precio que
-- cubra el coste de inventar da, por tanto, más acceso que todos ellos.
theorem el_precio_que_impide_inventar (demanda : Nat → Nat) (c F : Nat) (hF : 0 < F)
    (p q : Nat) (cubre : F ≤ (p - c) * demanda p) (hq : q ≤ c) :
    acceso demanda c F q = 0 ∧ 0 < acceso demanda c F p := by
  have h0 : q - c = 0 := by omega
  refine ⟨?_, ?_⟩
  · simp only [acceso, h0, Nat.zero_mul]
    split <;> omega
  · simp only [acceso, if_pos cubre]
    rcases Nat.eq_zero_or_pos (demanda p) with h | h
    · rw [h, Nat.mul_zero] at cubre; omega
    · exact h

end Estudio17
