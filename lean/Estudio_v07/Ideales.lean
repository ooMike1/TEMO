import Mathlib.Order.Bounds.Basic

namespace Estudio07

-- Puntuaciones ordinales por criterio. Las escalas son independientes entre sí.
-- El orden puntual de Mathlib es parcial en perfiles; en normas puede haber empates.
inductive Criterio where
  | consistencia | universalidad | invariancia | ausenciaArbitrariedad
  | robustez | revision | respeto | alivio | compatibilidad | aplicabilidad
  deriving DecidableEq

abbrev Calidad := Criterio → Nat

theorem maximo_por_coordenadas {N : Type} (menu : Set N) (calidad : N → Calidad) (n : N)
    (disponible : n ∈ menu) :
    IsGreatest (calidad '' menu) (calidad n) ↔
      ∀ c a, a ∈ menu → calidad a c ≤ calidad n c := by
  constructor
  · intro h c a ha
    exact h.2 ⟨a, ha, rfl⟩ c
  · intro h
    exact ⟨⟨n, disponible, rfl⟩, fun _ ⟨a, ha, e⟩ => e ▸ fun c => h c a ha⟩

-- Dos reglas disponibles: verificación exhaustiva o respuesta rápida.
-- En el caso estipulado, verificar distingue el estado oculto y consume el plazo.
def opciones (verifica : Bool) : Calidad
  | .robustez => verifica.toNat
  | .aplicabilidad => (!verifica).toNat
  | _ => 0

theorem opciones_incomparables :
    ¬ opciones true ≤ opciones false ∧ ¬ opciones false ≤ opciones true :=
  ⟨fun h => (by decide : ¬ (1 : Nat) ≤ 0) (h .robustez),
   fun h => (by decide : ¬ (1 : Nat) ≤ 0) (h .aplicabilidad)⟩

theorem dos_maximales_sin_maximo :
    (∀ a b, opciones a ≤ opciones b → a = b) ∧
    ¬ ∃ a, ∀ b, opciones b ≤ opciones a := by
  constructor
  · intro a b h
    cases a <;> cases b <;> first | rfl | exact False.elim (opciones_incomparables.1 h) |
      exact False.elim (opciones_incomparables.2 h)
  · rintro ⟨a, h⟩
    cases a
    · exact opciones_incomparables.1 (h true)
    · exact opciones_incomparables.2 (h false)

-- Un recurso adicional permite cubrir un caso nuevo. Convergencia puntual de
-- cobertura, sin etapa finita en que todos los casos queden cubiertos.
def cubiertos (n : Nat) : Set Nat := {i | i < n}

theorem ideal_solo_aproximable :
    (∀ i, ∃ t, ∀ n ≥ t, i ∈ cubiertos n) ∧ (∀ n, cubiertos n ≠ Set.univ) := by
  constructor
  · intro i
    exact ⟨i+1, fun _ h => Nat.lt_of_succ_le h⟩
  · intro n h
    have hn : n ∈ cubiertos n := h ▸ Set.mem_univ n
    exact Nat.lt_irrefl n hn

-- Búsqueda en la línea 0--1--2 con paso a un vecino sólo si mejora.
def valorLocal (i : Nat) : Nat := if i = 0 then 1 else if i = 1 then 0 else 2
theorem optimo_local_estricto :
    valorLocal 1 < valorLocal 0 ∧ valorLocal 0 < valorLocal 2 := by decide

-- Perfil de un plan en una misma escena: alivio para la persona y respeto
-- a su decisión. Las puntuaciones y sus consecuencias son datos del modelo.
def valorAuxilio (pesoAlivio pesoRespeto : Nat) (plan : Nat × Nat) : Nat :=
  pesoAlivio * plan.1 + pesoRespeto * plan.2

-- Dirección no trivial: si algún criterio empeora, un peso suficientemente
-- grande en ese criterio impide que la mejora sea común a todas las reglas.
theorem mejora_para_toda_ponderacion (antes despues : Nat × Nat) :
    (∀ p q : Nat, 0 < p → 0 < q → valorAuxilio p q antes < valorAuxilio p q despues) ↔
      antes.1 ≤ despues.1 ∧ antes.2 ≤ despues.2 ∧
        (antes.1 < despues.1 ∨ antes.2 < despues.2) := by
  constructor
  · intro mejora
    have conserva (a b c d : Nat) (h : ∀ k, 0 < k → k * a + b < k * c + d) : a ≤ c := by
      apply Nat.le_of_not_gt
      intro cae
      have limite := Nat.mul_le_mul_left (d + 1) (show c + 1 ≤ a from cae)
      rw [Nat.mul_succ] at limite
      have opuesta := h (d + 1) (Nat.zero_lt_succ d)
      omega
    have alivio := conserva antes.1 antes.2 despues.1 despues.2
      (fun k hk => by simpa [valorAuxilio] using mejora k 1 hk Nat.zero_lt_one)
    have respeto := conserva antes.2 antes.1 despues.2 despues.1
      (fun k hk => by simpa [valorAuxilio, Nat.add_comm] using mejora 1 k Nat.zero_lt_one hk)
    have suma := mejora 1 1 Nat.zero_lt_one Nat.zero_lt_one
    simp only [valorAuxilio, Nat.one_mul] at suma
    exact ⟨alivio, respeto, by omega⟩
  · rintro ⟨ha, hr, mejora | mejora⟩ p q hp hq
    · exact Nat.add_lt_add_of_lt_of_le (Nat.mul_lt_mul_of_pos_left mejora hp) (Nat.mul_le_mul_left q hr)
    · exact Nat.add_lt_add_of_le_of_lt (Nat.mul_le_mul_left p ha) (Nat.mul_lt_mul_of_pos_left mejora hq)

-- El mismo límite se obtiene sin sumar criterios: basta que el evaluador
-- valore estrictamente cada mejora cuando la otra coordenada permanece fija.
theorem mejora_sin_suma_de_valores (a r b s : Nat) :
    (∀ v : Nat × Nat → Nat,
      (∀ x y z, x < y → v (x, z) < v (y, z)) →
      (∀ x y z, x < y → v (z, x) < v (z, y)) → v (a, r) < v (b, s)) ↔
      a ≤ b ∧ r ≤ s ∧ (a < b ∨ r < s) := by
  constructor
  · intro h
    apply (mejora_para_toda_ponderacion (a, r) (b, s)).mp
    intro p q hp hq
    exact h (valorAuxilio p q)
      (fun _ _ z hxy => Nat.add_lt_add_right (Nat.mul_lt_mul_of_pos_left hxy hp) (q * z))
      (fun _ _ z hxy => Nat.add_lt_add_left (Nat.mul_lt_mul_of_pos_left hxy hq) (p * z))
  · rintro ⟨ha, hr, estricta⟩ v alivio respeto
    rcases Nat.eq_or_lt_of_le ha with rfl | sube
    · exact respeto _ _ _ (estricta.resolve_left (Nat.lt_irrefl _))
    · rcases Nat.eq_or_lt_of_le hr with rfl | subeRespeto
      · exact alivio _ _ _ sube
      · exact Nat.lt_trans (alivio _ _ r sube) (respeto _ _ b subeRespeto)

-- Escuchar a la víctima corrige la estimación del alivio de la opción que
-- ella acepta. Las dos ponderaciones coinciden antes y después en este caso,
-- y aun así prescriben decisiones opuestas en otro conflicto.
theorem rectificacion_local_sin_ideal_unico :
    let insistir := (2, 0)
    let aceptadaPrevista := (1, 1)
    let aceptadaRevisada := (2, 1)
    (∀ p : Nat, p = 2 ∨ p = 3 →
      valorAuxilio p 1 aceptadaPrevista < valorAuxilio p 1 insistir) ∧
      (∀ p q, 0 < p → 0 < q → valorAuxilio p q insistir < valorAuxilio p q aceptadaRevisada) ∧
      valorAuxilio 2 1 (2, 0) < valorAuxilio 2 1 (0, 5) ∧
      valorAuxilio 3 1 (0, 5) < valorAuxilio 3 1 (2, 0) ∧
      valorAuxilio 1 0 insistir = valorAuxilio 1 0 aceptadaRevisada := by
  refine ⟨?_, (mejora_para_toda_ponderacion _ _).mpr ⟨by decide, by decide, Or.inr (by decide)⟩,
    by decide, by decide, rfl⟩
  rintro p (rfl | rfl) <;> decide

-- En una escala ascendente, la resta natural mide el déficit hasta el umbral.
theorem deficit_estrictamente_menor (antes despues umbral : Nat) :
    umbral - despues < umbral - antes ↔ antes < despues ∧ antes < umbral := by
  omega

-- Cada víctima tiene derecho a cuatro unidades. Se compara lo ya restituido.
-- El mayor saldo mide cuánto queda hasta reparar a ambas en la distancia máxima.
theorem mejor_reparacion_con_igual_distancia :
    let distancia := fun (a b : Nat) => max (4 - a) (4 - b)
    (∀ v : Nat × Nat → Nat,
      (∀ x y z, x < y → v (x, z) < v (y, z)) →
      (∀ x y z, x < y → v (z, x) < v (z, y)) → v (0, 0) < v (1, 0)) ∧
    distancia 0 0 = 4 ∧ distancia 1 0 = 4 ∧ distancia 4 4 = 0 := by
  refine ⟨?_, by decide, by decide, by decide⟩
  exact fun _ crece _ => crece 0 1 0 (by decide)

end Estudio07
