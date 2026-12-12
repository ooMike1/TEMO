/- Estudio v0.10 · Daños de distinta gravedad.
   Una carga (n, k): n personas sufren cada una un daño de gravedad k. La gravedad es
   una escala de orden: sólo cuenta qué daño es más grave, no cuánto más. Las premisas
   sólo hablan de cargas con n y k positivos. `peor x y`: la carga x es peor que la y. -/
namespace Estudio10

abbrev Carga := Nat × Nat

abbrev Transitiva (peor : Carga → Carga → Prop) : Prop :=
  ∀ x y z, peor x y → peor y z → peor x z

-- Con daños iguales, más personas es peor (el número de v0.8).
abbrev MasEsPeor (peor : Carga → Carga → Prop) : Prop :=
  ∀ k m n, 0 < k → 0 < n → n < m → peor (m, k) (n, k)

-- Con el mismo número de personas, un daño más grave es peor.
abbrev MasGraveEsPeor (peor : Carga → Carga → Prop) : Prop :=
  ∀ n j k, 0 < n → 0 < j → j < k → peor (n, k) (n, j)

-- Pequeños pasos entre las gravedades j y l: en cada nivel k del tramo, bastantes
-- daños de nivel k son peores que cualquier número dado de daños de nivel k + 1.
abbrev PequenosPasos (peor : Carga → Carga → Prop) (j l : Nat) : Prop :=
  ∀ k, j ≤ k → k < l → ∀ n, 0 < n → ∃ m, 0 < m ∧ peor (m, k) (n, k + 1)

-- Relevancia: ningún número de daños de gravedad j es peor que un daño de gravedad l.
abbrev Irrelevante (peor : Carga → Carga → Prop) (j l : Nat) : Prop :=
  ∀ m, ¬ peor (m, j) (1, l)

-- Dominancia: al menos tantas personas, cada una con un daño al menos igual de grave,
-- y no la misma carga.
abbrev Domina (x y : Carga) : Prop := y.1 ≤ x.1 ∧ y.2 ≤ x.2 ∧ (y.1 < x.1 ∨ y.2 < x.2)

-- Alcance exacto. Sin premisas que intercambien gravedad por número, lo único que
-- se sigue en todos los regímenes es la dominancia.
theorem sin_intercambios_solo_dominancia (m a n b : Nat) (hn : 0 < n) (hb : 0 < b) :
    (∀ peor, Transitiva peor → MasEsPeor peor → MasGraveEsPeor peor → peor (m, a) (n, b)) ↔
      Domina (m, a) (n, b) := by
  constructor
  · intro h
    exact h Domina (fun _ _ _ h₁ h₂ => by omega) (fun _ _ _ _ _ _ => by omega)
      (fun _ _ _ _ _ _ => by omega)
  · intro ⟨hnm, hba, estricta⟩ peor t mas grave
    dsimp only at hnm hba estricta
    by_cases e : n = m
    · subst e; exact grave n b a hn hb (by omega)
    by_cases f : b = a
    · subst f; exact mas b m n hb hn (by omega)
    exact t _ (n, a) _ (mas a m n (by omega) hn (by omega)) (grave n b a hn hb (by omega))

-- La relevancia sólo bloquea: añadida a esas premisas, no fuerza ninguna comparación
-- nueva. En particular, no hace que un daño grave pese más que dos leves.
theorem alcance_de_la_relevancia (j l m a n b : Nat) (h : j < l) (hn : 0 < n) (hb : 0 < b) :
    (∀ peor, Transitiva peor → MasEsPeor peor → MasGraveEsPeor peor → Irrelevante peor j l →
      peor (m, a) (n, b)) ↔ Domina (m, a) (n, b) :=
  ⟨fun f => f Domina (fun _ _ _ h₁ h₂ => by omega) (fun _ _ _ _ _ _ => by omega)
      (fun _ _ _ _ _ _ => by omega) (fun _ d => Nat.not_le_of_lt h d.2.1),
   fun d peor t mas grave _ => (sin_intercambios_solo_dominancia m a n b hn hb).2 d peor t mas grave⟩

-- Argumento del espectro. Con transitividad, los pequeños pasos llevan de cualquier
-- nivel a cualquier otro más grave: bastantes daños leves superan a los graves.
theorem pequenos_pasos_llevan_a_agregar (peor : Carga → Carga → Prop) (t : Transitiva peor)
    (j l : Nat) (pasos : PequenosPasos peor j l) (h : j < l) :
    ∀ n, 0 < n → ∃ m, 0 < m ∧ peor (m, j) (n, l) := by
  induction l with
  | zero => exact absurd h (Nat.not_lt_zero j)
  | succ l ih =>
    intro n hn
    by_cases e : j = l
    · subst e; exact pasos j (Nat.le_refl j) (Nat.lt_succ_self j) n hn
    · obtain ⟨m₁, hm₁, p₁⟩ := pasos l (by omega) (Nat.lt_succ_self l) n hn
      obtain ⟨m, hm, p⟩ := ih (fun k hk hkl => pasos k hk (by omega)) (by omega) m₁ hm₁
      exact ⟨m, hm, t _ _ _ p p₁⟩

-- Con transitividad, admitir los pequeños pasos equivale a admitir que bastantes
-- daños de cualquier nivel superan a cualquier número de daños más graves.
theorem con_transitividad_pasos_es_agregar (peor : Carga → Carga → Prop) (t : Transitiva peor)
    (j l : Nat) :
    PequenosPasos peor j l ↔
      ∀ a b, j ≤ a → a < b → b ≤ l → ∀ n, 0 < n → ∃ m, 0 < m ∧ peor (m, a) (n, b) :=
  ⟨fun p a b ha hab hb => pequenos_pasos_llevan_a_agregar peor t a b
      (fun k hk hkb => p k (Nat.le_trans ha hk) (Nat.lt_of_lt_of_le hkb hb)) hab,
   fun h k hk hkl => h k (k + 1) hk (Nat.lt_succ_self k) hkl⟩

-- Trilema: pequeños pasos, transitividad y relevancia no pueden valer juntas.
-- No se supone que todas las cargas sean comparables.
theorem trilema_de_la_gravedad (peor : Carga → Carga → Prop) (j l : Nat) (h : j < l) :
    ¬ (Transitiva peor ∧ PequenosPasos peor j l ∧ Irrelevante peor j l) :=
  fun ⟨t, p, i⟩ => match pequenos_pasos_llevan_a_agregar peor t j l p h 1 Nat.one_pos with
    | ⟨m, _, q⟩ => i m q

-- Quien conserva la transitividad y la relevancia tiene que admitir un escalón: dos
-- niveles contiguos entre los que ningún número de daños del menor supera al mayor.
theorem hay_un_escalon (peor : Carga → Carga → Prop) (t : Transitiva peor) (j l : Nat)
    (h : j < l) (i : Irrelevante peor j l) :
    ∃ k, j ≤ k ∧ k < l ∧ ∃ n, 0 < n ∧ ∀ m, 0 < m → ¬ peor (m, k) (n, k + 1) :=
  Classical.byContradiction fun no => trilema_de_la_gravedad peor j l h
    ⟨t, fun k hk hkl n hn => Classical.byContradiction fun nm =>
      no ⟨k, hk, hkl, n, hn, fun m hm q => nm ⟨m, hm, q⟩⟩, i⟩

-- Ordenación por una clave y, a igual clave, por un valor.
abbrev porClave (c v : Carga → Nat) (x y : Carga) : Prop :=
  c y < c x ∨ (c y = c x ∧ v y < v x)

theorem porClave_transitiva (c v : Carga → Nat) : Transitiva (porClave c v) :=
  fun _ _ _ h₁ h₂ => by omega

-- Umbral en k₀: los daños de gravedad mayor que k₀ pasan siempre delante; dentro de
-- cada lado, un nivel más de gravedad pesa como una persona más.
abbrev umbral (k₀ : Nat) : Carga → Carga → Prop :=
  porClave (fun x => min 1 (x.2 - k₀)) (fun x => x.1 + x.2)

-- Las premisas exigen un escalón, pero no dicen dónde: para cada nivel del tramo hay
-- un régimen con el escalón exactamente allí.
theorem el_escalon_puede_estar_en_cualquier_nivel (j l k₀ : Nat) (hj : j ≤ k₀) (hl : k₀ < l) :
    Transitiva (umbral k₀) ∧ MasEsPeor (umbral k₀) ∧ MasGraveEsPeor (umbral k₀) ∧
      Irrelevante (umbral k₀) j l ∧
      (∀ k, j ≤ k → k < l → k ≠ k₀ → ∀ n, 0 < n → ∃ m, 0 < m ∧ umbral k₀ (m, k) (n, k + 1)) ∧
      ∀ n m, ¬ umbral k₀ (m, k₀) (n, k₀ + 1) :=
  ⟨porClave_transitiva _ _, fun _ _ _ _ _ _ => by simp only [umbral, porClave, true_and] <;> omega,
   fun _ _ _ _ _ _ => by simp only [umbral, porClave, true_and] <;> omega, fun _ => by simp only [umbral, porClave] <;> omega,
   fun _ _ _ _ n _ => ⟨n + 2, by omega, by simp only [umbral, porClave, true_and] <;> omega⟩, fun _ _ => by simp only [umbral, porClave] <;> omega⟩

end Estudio10
