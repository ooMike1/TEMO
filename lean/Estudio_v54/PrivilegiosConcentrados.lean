import Estudio_v53.ControlConCosteCiudadano

/-!
# Estudio v0.54 · Privilegios concentrados, regla de generalidad y equivalencia fiscal

Formaliza cómo una medida con pérdida social neta (`B < C`) puede prosperar
paso a paso sin soborno ni mala fe general cuando el beneficio se concentra en
un grupo pequeño (`m`) y el coste se reparte entre toda la población (`N`;
Olson 1965; Buchanan y Tullock 1962), junto a dos frenos estructurales y su
contramodelo honesto:
1. **Asimetría de acción colectiva (vía `Estudio53`):** con `B < C`, si
   `costeLobby < B / m` y `C ≤ N * costeRes`, los beneficiarios se movilizan
   para impulsar el privilegio mientras los ciudadanos dispersos no se
   movilizan para frenarlo (`ciudadanoMoviliza = false`), acumulando una
   pérdida neta `k * (C - B)` al apilar `k` privilegios.
2. **Freno 1 — Regla de generalidad (normas sin privilegios a medida):** si
   beneficio y coste se aplican por igual a todos (`bU` frente a `cU` por
   persona), toda medida con pérdida neta (`N * bU < N * cU`) empeora a cada
   ciudadano (`bU < cU`) y elimina al grupo ganador.
3. **Freno 2 — Equivalencia fiscal (quien recibe el beneficio soporta el coste):**
   si los `m` beneficiarios financian el coste `C` del programa, bajo `B < C`
   ningún beneficiario saca ganancia neta (`B / m ≤ C / m`), desmontando el
   incentivo a pedir privilegios ruinosos.
4. **Contramodelo honesto (ayuda focalizada ante daño grave con `C < B`):**
   extender de forma uniforme una ayuda `a` a los `N - m` no afectados añade
   desperdicio estricto `(N - m) * a`, y exigir una supermayoría rígida puede
   bloquear una medida netamente beneficiosa (`C < B`) igual que un privilegio.
-/

namespace Estudio54

/-- Un grupo pequeño de `m` beneficiarios se moviliza para pedir una medida si
    su beneficio individual `B / m` supera el coste de organizarse `costeLobby`. -/
def grupoPresionMoviliza (B m costeLobby : Nat) : Bool :=
  decide (costeLobby < B / m)

/-- Pérdida social neta acumulada al apilar `k` privilegios con beneficio `B` y
    coste `C` (`B < C`). -/
def perdidaNetaPrivilegios (k B C : Nat) : Nat :=
  k * C - k * B

/-- Coste total de extender uniformemente una ayuda `a` por persona a toda la
    población `N` en lugar de focalizarla en los `m ≤ N` afectados (coste base
    `C` para los `m` afectados más `(N - m) * a` en no afectados). -/
def costeUniformeExtendido (C N m a : Nat) : Nat :=
  C + (N - m) * a

/-- Aprobación bajo regla de supermayoría con umbral `umbral`. -/
def apruebaSupermayoria (votosFavor umbral : Nat) : Bool :=
  decide (umbral ≤ votosFavor)

private theorem div_le_of_le_mul_v54 (C N c : Nat) (hN : 0 < N) (hle : C ≤ N * c) :
    C / N ≤ c :=
  Nat.le_of_mul_le_mul_left (Nat.le_trans (Nat.mul_div_le C N) hle) hN

private theorem div_le_div_right_aux (a b m : Nat) (hm : 0 < m) (hab : a ≤ b) :
    a / m ≤ b / m := by
  have h1 : m * (a / m) ≤ a := Nat.mul_div_le a m
  have h2 : m * (b / m) + b % m = b := Nat.div_add_mod b m
  have h3 : b % m < m := Nat.mod_lt b hm
  have hlt : m * (a / m) < m * (b / m + 1) := by
    rw [Nat.mul_add, Nat.mul_one]
    omega
  have hlt2 : a / m < b / m + 1 := Nat.lt_of_mul_lt_mul_left hlt
  omega

/-- (1) Asimetría de privilegios concentrados: bajo `0 < m`, `0 < N`, `B < C`,
        `costeLobby < B / m` y `C ≤ N * costeRes`, los beneficiarios se
        movilizan (`true`) mientras los ciudadanos dispersos no (`false` en
        `Estudio53.ciudadanoMoviliza` incluso con transparencia y revocación),
        y apilar `k > 0` medidas así genera pérdida neta estricta `k * (C - B) > 0`.
    (2) Regla de generalidad: con `0 < N`, si el beneficio total uniforme es
        menor que el coste total uniforme (`N * bU < N * cU`), entonces todo
        individuo pierde (`bU < cU`), eliminando el incentivo a impulsarla.
    (3) Equivalencia fiscal: si los `m` beneficiarios cargan con el coste `C`
        y `B < C`, entonces `B / m ≤ C / m` (no hay ganancia neta por persona),
        y si además `m ≤ C - B` el coste por beneficiario supera estrictamente
        al beneficio (`B / m < C / m`).
    (4) Contramodelo de frenos ciegos ante ayuda focalizada beneficiosa (`C < B`):
        con `m < N` y `0 < a`, obligar a generalizar la ayuda añade coste
        estricto (`C < costeUniformeExtendido C N m a`); y un umbral de
        supermayoría por encima de la mayoría favorable (`votosFavor < umbral`)
        rechaza la medida (`false`) pese a ser netamente beneficiosa (`C < B`). -/
theorem privilegios_concentrados_y_frenos :
    (∀ m N B C costeLobby costeRes k : Nat,
      0 < m → 0 < N → B < C → costeLobby < B / m → C ≤ N * costeRes → 0 < k →
      grupoPresionMoviliza B m costeLobby = true ∧
      Estudio53.ciudadanoMoviliza true true (Estudio53.perdidaPorCiudadano C N) costeRes = false ∧
      0 < perdidaNetaPrivilegios k B C) ∧
    (∀ N bU cU : Nat, 0 < N → N * bU < N * cU →
      bU < cU ∧ ¬ (cU < bU)) ∧
    (∀ m B C : Nat, 0 < m → B < C →
      B / m ≤ C / m ∧
      (m ≤ C - B → B / m < C / m)) ∧
    ((∀ C N m a : Nat, m < N → 0 < a →
        C < costeUniformeExtendido C N m a) ∧
      (∀ B C votosFavor umbral : Nat, C < B → votosFavor < umbral →
        C < B ∧ apruebaSupermayoria votosFavor umbral = false)) := by
  refine ⟨?_, ?_, ?_, ⟨?_, ?_⟩⟩
  · intro m N B C cL cR k _ hN hBC hcL hCR hk
    have hdiv : Estudio53.perdidaPorCiudadano C N ≤ cR :=
      div_le_of_le_mul_v54 C N cR hN hCR
    have hloss : k * B < k * C := Nat.mul_lt_mul_of_pos_left hBC hk
    refine ⟨?_, ?_, ?_⟩
    · simp [grupoPresionMoviliza, hcL]
    · simp [Estudio53.ciudadanoMoviliza]
      omega
    · unfold perdidaNetaPrivilegios
      exact Nat.sub_pos_of_lt hloss
  · intro N bU cU _ hlt
    have hbc : bU < cU := Nat.lt_of_mul_lt_mul_left hlt
    exact ⟨hbc, Nat.not_lt.mpr (Nat.le_of_lt hbc)⟩
  · intro m B C hm hBC
    refine ⟨div_le_div_right_aux B C m hm (Nat.le_of_lt hBC), ?_⟩
    intro hgap
    have hadd : B + m ≤ C := by omega
    have hdiv1 : (B + m) / m ≤ C / m := div_le_div_right_aux (B + m) C m hm hadd
    rw [Nat.add_div_right B hm] at hdiv1
    omega
  · intro C N m a hmn ha
    unfold costeUniformeExtendido
    have hpos : 0 < (N - m) * a := Nat.mul_pos (Nat.sub_pos_of_lt hmn) ha
    exact Nat.lt_add_of_pos_right hpos
  · intro B C vf umb hCB hlt
    refine ⟨hCB, ?_⟩
    simp [apruebaSupermayoria]
    omega

end Estudio54
