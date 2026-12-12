/- El primer deber. Cada deber se justifica con otro deber o es un punto de partida, que no se
   justifica con ningún otro. Se sigue la cadena de justificaciones desde un deber. Aristóteles
   (Analíticos segundos I 3): la cadena acaba en algo que no se demuestra, da vueltas o no acaba. -/
namespace Estudio25

-- k pasos por la cadena de justificaciones f.
def sigue {D : Type} (f : D → D) : Nat → D → D
  | 0, d => d
  | k + 1, d => f (sigue f k d)

theorem sigue_suma {D : Type} (f : D → D) (i k : Nat) (d : D) :
    sigue f (i + k) d = sigue f k (sigue f i d) := by
  induction k with
  | zero => rfl
  | succ k ih => exact congrArg f ih

-- Quitar la primera aparición de a. Las versiones de la biblioteca usan el axioma de elección.
def quitar {D : Type} [DecidableEq D] (a : D) : List D → List D
  | [] => []
  | b :: t => if b = a then t else b :: quitar a t

theorem quitar_largo {D : Type} [DecidableEq D] (a : D) :
    ∀ s : List D, a ∈ s → (quitar a s).length + 1 = s.length
  | [], h => nomatch h
  | b :: t, h => by
    show (if b = a then t else b :: quitar a t).length + 1 = t.length + 1
    by_cases e : b = a
    · rw [if_pos e]
    · rw [if_neg e]
      exact congrArg (· + 1) (quitar_largo a t ((List.mem_cons.mp h).resolve_left fun h' => e h'.symm))

theorem quitar_deja {D : Type} [DecidableEq D] (a x : D) (ne : x ≠ a) :
    ∀ s : List D, x ∈ s → x ∈ quitar a s
  | [], h => nomatch h
  | b :: t, h => by
    show x ∈ (if b = a then t else b :: quitar a t)
    by_cases e : b = a
    · rw [if_pos e]
      exact (List.mem_cons.mp h).resolve_left fun h' => ne (h'.trans e)
    · rw [if_neg e]
      rcases List.mem_cons.mp h with h | h
      · rw [h]; exact List.mem_cons_self ..
      · exact List.mem_cons_of_mem _ (quitar_deja a x ne t h)

-- Palomar: si los k primeros valores de u son distintos y están en s, s tiene al menos k elementos.
theorem cabe {D : Type} [DecidableEq D] (u : Nat → D) :
    ∀ (k : Nat) (s : List D), (∀ i j, i < k → j < k → u i = u j → i = j) →
      (∀ i, i < k → u i ∈ s) → k ≤ s.length := by
  intro k
  induction k with
  | zero => intro s _ _; exact Nat.zero_le _
  | succ k ih =>
    intro s iny h
    have hk : u k ∈ s := h k (Nat.lt_succ_self k)
    have := ih (quitar (u k) s)
      (fun i j hi hj e => iny i j (Nat.lt_succ_of_lt hi) (Nat.lt_succ_of_lt hj) e)
      (fun i hi => quitar_deja (u k) (u i) (fun e => Nat.ne_of_lt hi
        (iny i k (Nat.lt_succ_of_lt hi) (Nat.lt_succ_self k) e)) s (h i (Nat.lt_succ_of_lt hi)))
    have := quitar_largo (u k) s hk
    omega

-- Con un número finito de deberes, todos en la lista «todos»:
-- (1) si cada deber se justifica con algún deber, la cadena desde cualquiera repite uno entre sus
--     todos.length + 1 primeros eslabones, y desde la repetición da vueltas;
-- (2) un deber que se justifica a sí mismo no lleva a ningún otro, sea cual sea su contenido;
-- (3) si algunos son puntos de partida (none), la cadena llega a uno o repite algún deber entre
--     sus todos.length + 2 primeros eslabones;
-- (4) con infinitos deberes, cada uno puede justificarse con el siguiente sin repetir nunca.
theorem el_primer_deber {D : Type} [DecidableEq D] (todos : List D) (h : ∀ d, d ∈ todos) :
    (∀ (f : D → D) (d : D),
      ¬ (∀ i j, i ≤ todos.length → j ≤ todos.length → sigue f i d = sigue f j d → i = j) ∧
      ∀ i k, sigue f (i + k) d = sigue f i d → sigue f k (sigue f i d) = sigue f i d) ∧
    (∀ (f : D → D) (d : D), f d = d → ∀ k, sigue f k d = d) ∧
    (∀ (f : D → Option D) (d : D),
      ¬ (∀ i j, i ≤ todos.length + 1 → j ≤ todos.length + 1 →
        sigue (fun o => o.bind f) i (some d) = sigue (fun o => o.bind f) j (some d) → i = j)) ∧
    (∀ i j n, sigue Nat.succ i n = sigue Nat.succ j n → i = j) := by
  have palomar : ∀ {E : Type} [DecidableEq E] (lista : List E), (∀ e, e ∈ lista) →
      ∀ (g : E → E) (e : E),
      ¬ (∀ i j, i ≤ lista.length → j ≤ lista.length → sigue g i e = sigue g j e → i = j) := by
    intro E _ lista hl g e iny
    have := cabe (fun i => sigue g i e) (lista.length + 1) lista
      (fun i j hi hj eq => iny i j (Nat.le_of_lt_succ hi) (Nat.le_of_lt_succ hj) eq) (fun _ _ => hl _)
    omega
  refine ⟨fun f d => ⟨palomar todos h f d, fun i k eq => ?_⟩, fun f d e k => ?_, fun f d => ?_,
    fun i j n eq => ?_⟩
  · rw [← sigue_suma]
    exact eq
  · induction k with
    | zero => rfl
    | succ k ih => exact (congrArg f ih).trans e
  · have := palomar (none :: todos.map some) (fun o => by
      cases o with
      | none => exact List.mem_cons_self ..
      | some x => exact List.mem_cons_of_mem _ (List.mem_map_of_mem (h x)))
      (fun o => o.bind f) (some d)
    simpa only [List.length_cons, List.length_map] using this
  · have suma : ∀ k, sigue Nat.succ k n = n + k := by
      intro k
      induction k with
      | zero => rfl
      | succ k ih => exact congrArg Nat.succ ih
    rw [suma, suma] at eq
    omega

end Estudio25
