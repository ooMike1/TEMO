import Estudio_v28.Validez

-- Estudio v0.28 · No poder negar no es demostrar.
-- En la revisión se propuso tomar como axiomas que la verdad objetiva existe y que no se puede
-- negar a Dios científicamente, entendiendo la ciencia como razonamiento lógico, y concluir por
-- reducción al absurdo que Dios existe si el razonamiento lógico es verdad. Aquí la lógica sola
-- demuestra lo que se cumple en todos los modelos, y el razonamiento lógico, lo que se sigue de
-- unas premisas. D dice en qué modelos existe Dios.

namespace Estudio28

def Demuestra {M : Type} (p : M → Prop) : Prop := ∀ m, p m

-- La premisa que falta: toda verdad del modelo real se puede demostrar.
def Puente {M : Type} (real : M) : Prop := ∀ p : M → Prop, p real → Demuestra p

-- Se sigue de alguna premisa verdadera.
def DeAlgunaVerdad {M : Type} (real : M) (p : M → Prop) : Prop :=
  ∃ premisas : M → Prop, premisas real ∧ Valido premisas p

/-- (1) Con la premisa «si Dios no existiera, se podría demostrar», la reducción al absurdo
funciona. (2) Un modelo en que la premisa general vale, Dios no se puede negar y existe. (3) Un
modelo en que hay verdades demostrables, todo lo demostrable es verdad, Dios no se puede negar
ni afirmar, no existe y la premisa general falla. (4) Con la premisa general, que Dios no pueda
afirmarse prueba que no existe. (5) La premisa general, con Dios ni demostrable ni refutable, es
contradictoria. -/
theorem no_poder_negar :
    (∀ {M : Type} (D : M → Prop) (real : M),
      (¬ D real → Demuestra (fun m => ¬ D m)) → ¬ Demuestra (fun m => ¬ D m) → ¬ ¬ D real) ∧
    (∃ (M : Type) (D : M → Prop) (real : M),
      Puente real ∧ ¬ Demuestra (fun m => ¬ D m) ∧ D real ∧ Demuestra D) ∧
    (∃ (M : Type) (D : M → Prop) (real : M),
      (∃ p : M → Prop, Demuestra p) ∧ (∀ p : M → Prop, Demuestra p → p real) ∧
      ¬ Demuestra (fun m => ¬ D m) ∧ ¬ Demuestra D ∧ ¬ D real ∧ ¬ Puente real) ∧
    (∀ {M : Type} (D : M → Prop) (real : M), Puente real → ¬ Demuestra D → ¬ D real) ∧
    (∀ {M : Type} (D : M → Prop) (real : M),
      Puente real → ¬ Demuestra D → ¬ Demuestra (fun m => ¬ D m) → False) :=
  ⟨fun _ _ puente noNiega noD => noNiega (puente noD),
    ⟨Unit, fun _ => True, (), fun _ h () => h, fun h => h () trivial, trivial, fun _ => trivial⟩,
    ⟨Bool, fun m => m = true, false, ⟨fun _ => True, fun _ => trivial⟩, fun _ h => h false,
      fun h => h true rfl, fun h => Bool.noConfusion (h false), fun h => Bool.noConfusion h,
      fun h => Bool.noConfusion (h (fun m => m = false) rfl true)⟩,
    fun D _ puente noAfirma hD => noAfirma (puente D hD),
    fun D _ puente noAfirma noNiega =>
      noNiega (puente (fun m => ¬ D m) (fun hD => noAfirma (puente D hD)))⟩

/-- Razonamiento lógico como lógica más premisas. (1) Con premisas fijas, la premisa «toda
verdad se sigue de ellas» es contradictoria si de ellas no se sigue ni Dios ni su falta.
(2) Sin ella, hay premisas verdaderas que no niegan a Dios, de las que sólo se siguen verdades,
y Dios no existe. (3) Con premisas verdaderas cualesquiera, toda verdad se sigue de alguna.
(4) Pero entonces «no se puede negar a Dios» equivale a «no es verdad que Dios no exista». -/
theorem razonamiento_logico :
    (∀ {M : Type} (premisas D : M → Prop) (real : M),
      (∀ p : M → Prop, p real → Valido premisas p) → ¬ Valido premisas D →
        ¬ Valido premisas (fun m => ¬ D m) → False) ∧
    (∃ (M : Type) (premisas D : M → Prop) (real : M),
      premisas real ∧ (∀ p : M → Prop, Valido premisas p → p real) ∧
      ¬ Valido premisas (fun m => ¬ D m) ∧ ¬ D real) ∧
    (∀ {M : Type} (p : M → Prop) (real : M), p real → DeAlgunaVerdad real p) ∧
    (∀ {M : Type} (D : M → Prop) (real : M),
      ¬ DeAlgunaVerdad real (fun m => ¬ D m) ↔ ¬ ¬ D real) :=
  ⟨fun _ D _ puente noAfirma noNiega =>
      noNiega (puente (fun m => ¬ D m) (fun hD => noAfirma (puente D hD))),
    ⟨Bool, fun _ => True, fun m => m = true, false, trivial, fun _ h => h false trivial,
      fun h => h true trivial rfl, fun h => Bool.noConfusion h⟩,
    fun p _ hp => ⟨p, hp, fun _ h => h⟩,
    fun D real => ⟨fun no noD => no ⟨fun m => ¬ D m, noD, fun _ h => h⟩,
      fun nn ⟨_, verdad, sigue⟩ => nn (sigue real verdad)⟩⟩

end Estudio28
