import Estudio_v08.MalMenor

namespace Estudio08

-- Una decisión que se queda en la cabeza no tiene efectos fuera. Hecha acción,
-- los demás la ven y aprenden de ella qué cabe esperar y qué se tolera. Aquí se
-- comprueba si contemplar ese efecto en el imaginario colectivo cambia lo que la
-- regla prudente de v0.6 descarta.

-- Dominancia de la regla prudente: a nunca es peor que c en los casos posibles
-- y en alguno es mejor.
abbrev Domina {X O : Type} (k : X → Prop) (perdida : X → O → Nat) (a c : O) : Prop :=
  (∀ x, k x → perdida x a ≤ perdida x c) ∧ ∃ x, k x ∧ perdida x a < perdida x c

-- Casos directos (inl) y casos del eco (inr). `vista a` es lo que los demás ven
-- de la opción a; `eco e v`, lo que esa imagen produce en el caso e: imitación,
-- confianza, costumbre. Los casos se comparan uno a uno, sin sumar.
def conEco {X E O V : Type} (perdida : X → O → Nat) (vista : O → V) (eco : E → V → Nat) :
    X ⊕ E → O → Nat
  | .inl x, a => perdida x a
  | .inr e, a => eco e (vista a)

-- Para decidir en modelos finitos con casos directos y del eco.
instance {α β : Type} {p : α ⊕ β → Prop} [Decidable (∀ a, p (.inl a))]
    [Decidable (∀ b, p (.inr b))] : Decidable (∀ x, p x) :=
  decidable_of_iff _ Sum.forall.symm

instance {α β : Type} {p : α ⊕ β → Prop} [Decidable (∃ a, p (.inl a))]
    [Decidable (∃ b, p (.inr b))] : Decidable (∃ x, p x) :=
  decidable_of_iff _ Sum.exists.symm

-- Lo que no se ve no enseña. Si dos opciones se ven igual, contemplar el eco no
-- cambia la comparación entre ellas. Si nada distingue las opciones, la regla
-- prudente da lo mismo con eco que sin él.
theorem lo_que_no_se_ve_no_ensena {X E O V : Type} (k : X → Prop) (kE : E → Prop)
    (perdida : X → O → Nat) (vista : O → V) (eco : E → V → Nat) :
    (∀ a c, vista a = vista c →
      (Domina (Sum.elim k kE) (conEco perdida vista eco) a c ↔ Domina k perdida a c)) ∧
    ((∀ a c, vista a = vista c) → ∀ f j c,
      Estudio06.Prudente f j (Sum.elim k kE) (conEco perdida vista eco) c ↔
        Estudio06.Prudente f j k perdida c) := by
  have par : ∀ a c, vista a = vista c →
      (Domina (Sum.elim k kE) (conEco perdida vista eco) a c ↔ Domina k perdida a c) := by
    intro a c igual
    have mismo : ∀ e, conEco perdida vista eco (.inr e) a = conEco perdida vista eco (.inr e) c :=
      fun e => congrArg (eco e) igual
    constructor
    · rintro ⟨le, x, kx, lt⟩
      refine ⟨fun y ky => le (.inl y) ky, ?_⟩
      cases x with
      | inl x => exact ⟨x, kx, lt⟩
      | inr e => exact (Nat.lt_irrefl _ (Nat.lt_of_lt_of_le lt (Nat.le_of_eq (mismo e).symm))).elim
    · rintro ⟨le, x, kx, lt⟩
      refine ⟨fun y ky => ?_, .inl x, kx, lt⟩
      cases y with
      | inl y => exact le y ky
      | inr e => exact Nat.le_of_eq (mismo e)
  exact ⟨par, fun todas _ _ c => and_congr_right fun _ =>
    forall_congr' fun a => imp_congr_right fun _ => not_congr (par a c (todas a c))⟩

-- El eco no impone. Si c es mejor que a en algún caso directo posible, ningún
-- eco hace que a domine a c. El eco puede quitar a una opción su ventaja, pero
-- no dársela a otra contra lo que pierde alguno de los afectados.
theorem el_eco_no_impone {X E O V : Type} (k : X → Prop) (kE : E → Prop)
    (perdida : X → O → Nat) (vista : O → V) (eco : E → V → Nat) {a c : O}
    (mejorEnAlgo : ∃ x, k x ∧ perdida x c < perdida x a) :
    ¬ Domina (Sum.elim k kE) (conEco perdida vista eco) a c :=
  fun ⟨le, _⟩ => let ⟨x, kx, lt⟩ := mejorEnAlgo
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le lt (le (.inl x) kx))

-- Objetar en la asamblea (true) o en privado (false) tiene el mismo efecto
-- directo en los dos estados. Sólo la asamblea se ve; si verla enseña a hablar
-- antes de cercar, ahorra a terceros un conflicto futuro. El eco deshace el empate.
theorem el_eco_deshace_empates :
    (∀ b, Estudio06.Prudente (fun _ => True) (fun _ => True) (fun _ => True)
      (fun (_ : Bool) (_ : Bool) => 1) b) ∧
    ∀ b, Estudio06.Prudente (fun _ => True) (fun _ => True) (fun _ => True)
      (conEco (fun (_ : Bool) (_ : Bool) => 1) id fun (_ : Bool) seVe => if seVe then 0 else 1) b ↔
        b = true := by
  unfold Estudio06.Prudente Estudio05.Admissible
  exact ⟨by decide, by decide⟩

-- En el plazo incierto, actuar ya por mera posibilidad se ve y enseña a actuar
-- por sospecha: una unidad de daño para terceros en cada estado.
def ecoSospecha (_ seVe : Bool) : Nat := if seVe then 1 else 0

-- Sin eco sólo actuar ya es prudente. Con el eco, comparado caso a caso, las dos
-- opciones lo son. Si el eco se suma al daño directo, sólo esperar es prudente:
-- la suma impone a los afectados la opción que en el plazo corto les perjudica.
theorem el_eco_disuelve_y_la_suma_impone :
    (∀ b, Estudio06.Prudente (fun _ => True) (fun _ => True) (fun _ => True) plazoIncierto b ↔
      b = true) ∧
    (∀ b, Estudio06.Prudente (fun _ => True) (fun _ => True) (fun _ => True)
      (conEco plazoIncierto id ecoSospecha) b) ∧
    ∀ b, Estudio06.Prudente (fun _ => True) (fun _ => True) (fun _ => True)
      (fun s a => plazoIncierto s a + ecoSospecha s a) b ↔ b = false := by
  unfold Estudio06.Prudente Estudio05.Admissible
  exact ⟨by decide, by decide, by decide⟩

-- Hipótesis H1, imputación: quien pudo y debió hablar y calló queda tratado como
-- si hubiera aceptado frente a quien confió de buena fe en la lectura común de
-- su silencio. `pierde x`: en x pierde el derecho a oponerse. La hipótesis
-- alternativa H2 deja el derecho intacto: quien calló sólo responde del daño.
def Imputacion {S : Type} (debia otorga confio pierde : S → Prop) : Prop :=
  ∀ x, debia x → otorga x → confio x → pierde x

-- Lo que la tesis de la previsión exige a Bruno en el cercado.
abbrev debeObjetarHoy (m : Bool) : Prop :=
  ∀ debe, PrevisionObliga id plazoCercado (fun _ => True) (fun _ => True) debe → debe m

-- En el cercado, Bruno debía hablar en los dos calendarios, y la comunidad y Ana
-- ven lo mismo en ambos. Bajo H1 pierde el derecho en los dos o en ninguno:
-- exactamente cuando la comunidad lee el silencio como aceptación y Ana confió en
-- esa lectura. Decide la lectura común, no lo que Bruno aceptó, que su silencio
-- no acredita (`deber_de_hablar_no_es_acuerdo`).
theorem imputar_no_es_acreditar (otorga confia : Prop) (manana : Bool) :
    (∀ pierde, Imputacion debeObjetarHoy (fun _ => otorga) (fun _ => confia) pierde →
      pierde manana) ↔ otorga ∧ confia :=
  (alcance_por_regimen_minimo (Imputacion debeObjetarHoy (fun _ => otorga) (fun _ => confia))
    (fun m => debeObjetarHoy m ∧ otorga ∧ confia) (fun _ d o c => ⟨d, o, c⟩)
    (fun _ h x ⟨d, o, c⟩ => h x d o c) manana).trans
    (and_iff_right (deber_de_hablar_no_es_acuerdo manana).1)

end Estudio08
