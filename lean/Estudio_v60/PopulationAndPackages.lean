import Estudio_v54.PresupuestoYFranjaSana
import Estudio_v58.GapAndNeededPower
import Estudio_v59.SourcesThatForceNobody

/-!
# Study v0.60 · What grows with the population, and what a package changes

How much a State needs depends on what is asked of it, and on how many people share it.

1. **The largest gap, or the sum.** A threat that holds back one person holds back the rest too,
   so the power that protection needs does not grow with the number of people (v0.58). Money
   given to one person is not left for the next, so a guaranteed minimum needs the sum of what
   everybody lacks, and it grows with them.
2. **No percentage fits every population.** If a service has some fixed cost, a share of income
   that is exactly enough for some population is too little for every smaller one, and more than
   enough for every larger one. Without a fixed cost, the same share is enough for all or none.
3. **Packages force fewer.** Whoever is forced to pay for several functions together would be
   forced by at least one of them separately, but not the other way round. With an equal fee,
   a package can collect more without forcing anyone, unless somebody is the one who values
   least each and every one of the functions.
4. **The other side.** That same advantage is room for waste: with no alternative, people accept
   any fee up to the value of the whole, and the package leaves at least as much to spare as its
   functions one by one.
-/

namespace Estudio60

open Estudio59 (Perdidas suma forzados)

/-- What a service costs for `n` people: a fixed part, and a part for each person. -/
def coste (fijo porPersona n : Nat) : Nat := fijo + porPersona * n

/-- A share `p / q` of the income is enough to pay for the service, if each person earns `y`. -/
def Basta (p q y fijo porPersona n : Nat) : Prop := q * coste fijo porPersona n ≤ p * (y * n)

/-- The lowest of several amounts. -/
def menor : {n : Nat} → (Fin (n + 1) → Nat) → Nat
  | 0,     x => x 0
  | _ + 1, x => min (x 0) (menor fun i => x i.succ)

/-- What each person gains from all the functions together. -/
def paquete {s n : Nat} (v : Fin s → Fin n → Nat) (i : Fin n) : Nat := suma fun j => v j i

private theorem suma_le : ∀ {n : Nat} {x y : Perdidas n}, (∀ i, x i ≤ y i) → suma x ≤ suma y
  | 0,     _, _, _ => Nat.le_refl _
  | _ + 1, _, _, h => Nat.add_le_add (h 0) (suma_le fun i => h i.succ)

private theorem suma_igual : ∀ {n : Nat} {x y : Perdidas n}, (∀ i, x i ≤ y i) →
    suma x = suma y → ∀ i, x i = y i
  | 0,     _, _, _, _ => fun i => i.elim0
  | _ + 1, x, y, h, e => by
    have h0 := h 0
    have hs := suma_le fun i => h i.succ
    simp only [suma] at e
    exact Fin.cases (by omega) (suma_igual (fun i => h i.succ) (by omega))

private theorem le_menor : ∀ {n : Nat} {x : Fin (n + 1) → Nat} {c : Nat},
    c ≤ menor x ↔ ∀ i, c ≤ x i
  | 0,     x, c => ⟨fun h i => by
      have : i = 0 := Fin.ext (by omega)
      rw [this]; exact h, fun h => h 0⟩
  | _ + 1, x, c => by
    rw [menor, Nat.le_min, le_menor]
    exact ⟨fun ⟨a, b⟩ => Fin.cases a b, fun h => ⟨h 0, fun i => h i.succ⟩⟩

private theorem menor_se_alcanza : ∀ {n : Nat} (x : Fin (n + 1) → Nat), ∃ i, x i = menor x
  | 0,     _ => ⟨0, rfl⟩
  | _ + 1, x => by
    obtain ⟨i, hi⟩ := menor_se_alcanza fun i => x i.succ
    rcases Nat.le_total (x 0) (menor fun i => x i.succ) with h | h
    · exact ⟨0, by rw [menor]; omega⟩
    · exact ⟨i.succ, by rw [menor]; omega⟩

private theorem resta_suma : ∀ {n : Nat} {x y : Perdidas n}, (∀ i, y i ≤ x i) →
    suma (fun i => x i - y i) = suma x - suma y
  | 0,     _, _, _ => rfl
  | _ + 1, _, _, h => by
    have := h 0
    have := suma_le fun i => h i.succ
    simp only [suma, resta_suma fun i => h i.succ]; omega

private theorem sum_union : ∀ xs ys : List Nat, (xs ++ ys).sum = xs.sum + ys.sum
  | [],      _  => (Nat.zero_add _).symm
  | x :: xs, ys => by
    rw [List.cons_append, List.sum_cons, List.sum_cons, sum_union xs ys, Nat.add_assoc]

/-- What the share leaves after the part for each person, `d` for each, pays the fixed part. -/
private theorem reparto {p q y fijo m n : Nat} (hq : 0 < q) (hF : 0 < fijo)
    (h : q * coste fijo m n = p * (y * n)) :
    ∃ d, 0 < d ∧ p * y = q * m + d ∧ q * fijo = d * n := by
  have hA := Nat.mul_pos hq hF
  simp only [coste, Nat.mul_add, ← Nat.mul_assoc] at h
  have hlt : q * m < p * y := Nat.lt_of_not_le fun c => by
    have := Nat.mul_le_mul_right n c; omega
  refine ⟨p * y - q * m, by omega, by omega, ?_⟩
  rw [Nat.sub_mul]; omega

/-- (1) `k` copies of a society need the same power to cover every case, and `k` times the money
        to bring everybody up to a minimum.
    (2) If a service has a fixed cost and the share `p / q` is exactly enough for `n` people, it is
        not enough for fewer, and more than enough for more. With no fixed cost, the same share
        is enough for every population or for none.
    (3) If each function has its fee, the people forced by the sum of the fees are at most those
        forced by some of them. The largest equal fee that forces nobody is at least as large for
        the package as for its functions one by one, and the two are equal if and only if there
        is somebody who values each function as little as whoever values it least.
    (4) With no alternative, everybody accepts the package if and only if its fee does not exceed
        the lowest of the total values, and what it can leave to spare is at least what its
        functions would leave one by one. -/
theorem poblacion_y_paquetes :
    ((∀ (k : Nat) (cs : List Estudio58.Caso), 0 < k →
        Estudio58.poderNecesario (Estudio58.copias k cs) = Estudio58.poderNecesario cs) ∧
      (∀ (k : Nat) (faltas : List Nat), (List.replicate k faltas).flatten.sum = k * faltas.sum)) ∧
    ((∀ p q y fijo porPersona n : Nat, 0 < q → 0 < fijo →
        q * coste fijo porPersona n = p * (y * n) →
        (∀ n', n' < n → ¬ Basta p q y fijo porPersona n') ∧
        ∀ n', n < n' → q * coste fijo porPersona n' < p * (y * n')) ∧
      (∀ p q y porPersona n n' : Nat, 0 < n → 0 < n' →
        (Basta p q y 0 porPersona n ↔ Basta p q y 0 porPersona n'))) ∧
    ((∀ {s n : Nat} (v : Fin s → Fin n → Nat) (c : Fin s → Nat) (i : Fin n),
        paquete v i < suma c → ∃ j, v j i < c j) ∧
      (∀ {s n : Nat} (v : Fin s → Fin (n + 1) → Nat),
        suma (fun j => menor (v j)) ≤ menor (paquete v) ∧
        (suma (fun j => menor (v j)) = menor (paquete v) ↔
          ∃ i, ∀ j, v j i = menor (v j)) ∧
        (∀ c, forzados c (paquete v) = 0 ↔ c ≤ menor (paquete v)))) ∧
    (∀ {s n : Nat} (v : Fin s → Fin (n + 1) → Nat) (c : Fin s → Nat), (∀ j, c j ≤ menor (v j)) →
      (∀ B, (∀ i, Estudio54.aceptaSinAlternativa B (paquete v i) = true) ↔ B ≤ menor (paquete v)) ∧
      suma (fun j => Estudio54.holguraPresupuestaria (menor (v j)) (c j)) ≤
        Estudio54.holguraPresupuestaria (menor (paquete v)) (suma c)) := by
  have juntar : ∀ {s n : Nat} (v : Fin s → Fin (n + 1) → Nat),
      suma (fun j => menor (v j)) ≤ menor (paquete v) := fun v =>
    le_menor.mpr fun i => suma_le fun j => le_menor.mp (Nat.le_refl _) i
  refine ⟨⟨Estudio58.hueco_y_poder_necesario.2.1.2.2, fun k faltas => ?_⟩,
    ⟨fun p q y F m n hq hF h => ⟨fun n' hn' => ?_, fun n' hn' => ?_⟩,
      fun p q y m n n' hn hn' => ?_⟩,
    ⟨fun v c i h => ?_, fun v => ⟨juntar v, ⟨fun h => ?_, fun ⟨i, hi⟩ => ?_⟩, fun c => ?_⟩⟩,
    fun v c hc => ⟨fun B => ?_, ?_⟩⟩
  · induction k with
    | zero => simp
    | succ k ih =>
      rw [List.replicate_succ, List.flatten_cons, sum_union, ih, Nat.succ_mul, Nat.add_comm]
  · obtain ⟨d, hd, hP, hn⟩ := reparto hq hF h
    simp only [Basta, coste, Nat.mul_add, ← Nat.mul_assoc, hP, Nat.add_mul, hn]
    have := Nat.mul_lt_mul_of_pos_left hn' hd
    omega
  · obtain ⟨d, hd, hP, hn⟩ := reparto hq hF h
    simp only [coste, Nat.mul_add, ← Nat.mul_assoc, hP, Nat.add_mul, hn]
    have := Nat.mul_lt_mul_of_pos_left hn' hd
    omega
  · have : ∀ n, 0 < n → (Basta p q y 0 m n ↔ q * m ≤ p * y) := fun n hn => by
      simp only [Basta, coste, Nat.zero_add, ← Nat.mul_assoc]
      exact Nat.mul_le_mul_right_iff hn
    rw [this n hn, this n' hn']
  · refine Classical.byContradiction fun k => Nat.not_le_of_lt h (suma_le fun j => ?_)
    exact Nat.le_of_not_lt fun c' => k ⟨j, c'⟩
  · obtain ⟨i, hi⟩ := menor_se_alcanza (paquete v)
    exact ⟨i, fun j =>
      (suma_igual (fun j => le_menor.mp (Nat.le_refl _) i) (h.trans hi.symm) j).symm⟩
  · refine Nat.le_antisymm (juntar v) ?_
    have : menor (paquete v) ≤ paquete v i := le_menor.mp (Nat.le_refl _) i
    simpa only [paquete, hi] using this
  · rw [(Estudio59.fuentes_sin_forzar.2.1.1 c (paquete v)), le_menor]
  · simp only [Estudio54.aceptaSinAlternativa, decide_eq_true_eq, le_menor]
  · simp only [Estudio54.holguraPresupuestaria]
    rw [resta_suma hc]
    have := juntar v; omega

end Estudio60
