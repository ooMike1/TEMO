namespace Estudio08

-- Forma común de los resultados de «alcance exacto». Un régimen (de deberes,
-- permisos, razones o comparaciones) puede estar incluido en otro. Una
-- propiedad que pasa de un régimen a los que lo incluyen vale en TODOS los
-- admisibles exactamente cuando vale en uno extremo: admisible e incluido en
-- todos los demás. Con deberes, el extremo es el que menos exige; con permisos,
-- leyendo la inclusión al revés, el que más permite.
theorem alcance_por_regimen_extremo {R : Type} (incluido : R → R → Prop)
    (premisas : R → Prop) (extremo : R) (admisible : premisas extremo)
    (cota : ∀ r, premisas r → incluido extremo r)
    (Q : R → Prop) (conserva : ∀ r s, incluido r s → Q r → Q s) :
    (∀ r, premisas r → Q r) ↔ Q extremo :=
  ⟨fun h => h extremo admisible, fun q r hr => conserva extremo r (cota r hr) q⟩

-- Caso más frecuente: lo forzado en un caso concreto es lo que exige el mínimo.
theorem alcance_por_regimen_minimo {C : Type} (premisas : (C → Prop) → Prop)
    (minimo : C → Prop) (admisible : premisas minimo)
    (cota : ∀ r, premisas r → ∀ c, minimo c → r c) (c : C) :
    (∀ r, premisas r → r c) ↔ minimo c :=
  alcance_por_regimen_extremo (fun r s => ∀ c, r c → s c) premisas minimo admisible cota
    (fun r => r c) (fun _ _ h => h c)

-- Si las premisas se conservan al quedarse con lo común a varios regímenes,
-- como ocurre con reglas del tipo «si estos hechos y estos deberes, entonces
-- este otro deber», lo forzado es a su vez un régimen admisible: el mínimo.
theorem lo_forzado_es_admisible {C : Type} (premisas : (C → Prop) → Prop)
    (comun : ∀ S : (C → Prop) → Prop, (∀ r, S r → premisas r) →
      premisas (fun c => ∀ r, S r → r c)) :
    premisas (fun c => ∀ r, premisas r → r c) :=
  comun premisas (fun _ h => h)

-- Un deber disyuntivo («rescata al menos a una de las dos») carece de régimen
-- mínimo: ningún rescate concreto es forzado y no rescatar a nadie lo incumple.
theorem deber_disyuntivo_sin_regimen_minimo :
    let premisas := fun (rescata : Bool → Prop) => rescata true ∨ rescata false
    (∀ c, ¬ ∀ r, premisas r → r c) ∧ ¬ premisas (fun c => ∀ r, premisas r → r c) := by
  intro premisas
  have ninguno : ∀ c, ¬ ∀ r, premisas r → r c := by
    intro c h
    have h' := h (fun x => x = !c) (by cases c <;> simp [premisas])
    cases c <;> simp at h'
  exact ⟨ninguno, fun h => h.elim (ninguno true) (ninguno false)⟩

end Estudio08
