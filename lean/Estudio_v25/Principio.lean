import Estudio_v23.Revelado
import Estudio_v25.Neutral

/- El primer principio de Tomás de Aquino: hay que hacer y buscar el bien, y evitar el mal. Dos
   lecturas. En la primera, cada acto es bueno o malo, y está prohibido si y sólo si es malo. En
   la segunda, en cada menú se debe elegir lo mejor según un «mejor» transitivo, como en la
   v0.23. -/
namespace Estudio25
open Estudio23

-- Rango que pone x por encima de todo lo demás, y el «mejor» que da.
abbrev rango {O : Type} [DecidableEq O] (x : O) (o : O) : Nat := if o = x then 1 else 0
abbrev primero {O : Type} [DecidableEq O] (x : O) : O → O → Prop :=
  fun a b => rango x b ≤ rango x a

theorem primero_elige {O : Type} [DecidableEq O] (x y : O) (h : x ≠ y) :
    (Alfa (mejores (primero x)) ∧ Beta (mejores (primero x)) ∧ Cumplible (mejores (primero x))) ∧
    mejores (primero x) [x, y] x ∧ ¬ mejores (primero x) [x, y] y := by
  have ⟨_, c, a, b, _⟩ := lo_debido_sale_de_lo_mejor (primero x)
    (fun _ _ _ h1 h2 => Nat.le_trans h2 h1) (fun a b => Nat.le_total (rango x b) (rango x a))
  refine ⟨⟨a, b, c⟩, ⟨List.mem_cons_self .., fun z _ => ?_⟩, fun ⟨_, m⟩ => ?_⟩
  · show (if z = x then 1 else 0) ≤ (if x = x then 1 else 0)
    rw [if_pos rfl]
    split <;> omega
  · have := m x (List.mem_cons_self ..)
    have hy : ¬ y = x := fun e => h e.symm
    revert this
    show (if x = x then 1 else 0) ≤ (if y = x then 1 else 0) → False
    rw [if_pos rfl, if_neg hy]
    omega

-- Primera lectura: toda ética lo cumple con algún reparto entre bien y mal, y el reparto la fija.
-- Segunda lectura: un deber que sólo elige dentro del menú y puede cumplirse es elegir lo mejor
-- si y sólo si es coherente (alfa y beta, v0.23). Aun así, no decide ningún par: entre dos
-- opciones distintas hay deberes coherentes que eligen una y otros que eligen la otra.
theorem el_primer_principio {S A O : Type} [DecidableEq O] :
    (∀ T : Etica S A, ∃ malo : S → A → Prop, ∀ s a, T s a ↔ malo s a) ∧
    (∀ (malo : S → A → Prop) (T T' : Etica S A),
      (∀ s a, T s a ↔ malo s a) → (∀ s a, T' s a ↔ malo s a) → T = T') ∧
    (∀ D : Deber O, Dentro D → Cumplible D →
      ((∃ R, Transitiva R ∧ Explica R D) ↔ Alfa D ∧ Beta D)) ∧
    (∀ x y : O, x ≠ y → ∃ D₁ D₂ : Deber O,
      (Alfa D₁ ∧ Beta D₁ ∧ Cumplible D₁) ∧ (Alfa D₂ ∧ Beta D₂ ∧ Cumplible D₂) ∧
      D₁ [x, y] x ∧ ¬ D₁ [x, y] y ∧ D₂ [x, y] y ∧ ¬ D₂ [x, y] x) := by
  refine ⟨fun T => ⟨T, fun _ _ => Iff.rfl⟩, fun _ T T' h h' => ?_,
    fun D d c => (lo_mejor_sale_de_lo_debido D d c).1, fun x y h => ?_⟩
  · funext s a
    exact propext ((h s a).trans (h' s a).symm)
  · have ⟨c₁, e₁, n₁⟩ := primero_elige x y h
    have ⟨c₂, e₂, n₂⟩ := primero_elige y x (fun e => h e.symm)
    refine ⟨mejores (primero x), mejores (primero y), c₁, c₂, e₁, n₁, ?_, ?_⟩
    · exact ⟨List.mem_cons_of_mem _ (List.mem_cons_self ..), fun z hz => e₂.2 z (by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz ⊢
        exact hz.symm)⟩
    · exact fun ⟨_, m⟩ => n₂ ⟨List.mem_cons_of_mem _ (List.mem_cons_self ..), fun z hz => m z (by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz ⊢
        exact hz.symm)⟩

end Estudio25
