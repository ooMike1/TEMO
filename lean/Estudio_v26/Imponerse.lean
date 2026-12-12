import Estudio_v26.Origen

/- Lo que se impone. En cada caso, quien juzga tiene un deseo y una intuición. Que la intuición vaya
   contra el deseo muestra que no sale del deseo; no muestra de dónde sale. -/
namespace Estudio26

-- Un ejemplo: dos orígenes, cada uno en un caso donde H es verdadera y en otro donde no. La
-- intuición de que el acto es malo sale sólo del origen, y quien juzga quiere siempre hacerlo.
abbrev uno : Bool → Bool → Nat := fun _ _ => 1
abbrev delOrigen : Bool → Bool → Bool := fun _ o => o
abbrev quiere : Bool → Bool → Bool := fun _ _ => true

-- (1) Si dos casos con el mismo deseo dan intuiciones distintas, la intuición no es función del
-- deseo. (2) En el ejemplo, la intuición va contra el deseo y no es función de él, pero sale sólo
-- del origen, el origen no sigue a la verdad y la intuición no es indicio.
theorem lo_que_se_impone :
    (∀ {C D : Type} (deseo : C → D) (intuicion : C → Bool) (c c' : C),
      deseo c = deseo c' → intuicion c ≠ intuicion c' →
        ¬ ∃ f : D → Bool, ∀ x, intuicion x = f (deseo x)) ∧
    ((quiere true true = quiere true false ∧ delOrigen true true ≠ delOrigen true false) ∧
      (∃ h o, delOrigen h o = true ∧ quiere h o = true) ∧
      SoloDelOrigen delOrigen ∧ Independiente [true, false] uno ∧
      ¬ Indicio [true, false] uno delOrigen) :=
  ⟨fun _ _ c c' e ne ⟨f, hf⟩ => ne (by rw [hf c, hf c', e]),
    ⟨rfl, fun e => Bool.noConfusion e⟩, ⟨true, true, rfl, rfl⟩, rfl, fun _ _ => rfl, by decide⟩

end Estudio26
