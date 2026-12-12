/-!
# Estudio v0.46 · Desplazamiento moral por multas mal calibradas

Formaliza el efecto de desplazamiento motivacional («crowding out»; Gneezy y
Rustichini 2000 citado vía Herzog 2025; Bowles 1998 vía Bicchieri et al. 2023):
cuando una norma moral compartida ya logra el cumplimiento con coste
administrativo cero (`e < m`), sustituir el marco moral por una multa formal
produce dos efectos según su cuantía:
1. **Multa débil (`f ≤ e`):** cambia el marco de «esto está mal» a «si pago `f`,
   puedo hacerlo»; el cumplimiento cae de `true` a `false` y el coste social
   total sube de `0` a `d + a` (daño de la infracción más coste de gestión),
   empeorando estrictamente tanto respecto a la norma moral como respecto a no
   intervenir.
2. **Multa fuerte redundante (`e < f` cuando ya valía `e < m`):** recupera el
   cumplimiento, pero introduce un coste administrativo estricto (`0 < a`) que
   la moral informal evitaba por completo.
3. **Caso opuesto — ley necesaria (`m ≤ e`):** cuando el freno moral propio es
   insuficiente, no intervenir sufre el daño `d`; una norma bien calibrada
   (`e < f` y `a < d`) logra el cumplimiento y reduce estrictamente el coste
   social total (`a < d`).
-/

namespace Estudio46

/-- El agente cumple bajo norma moral informal si el peso moral/reputacional
    `m` de infringir supera estrictamente el esfuerzo `e` de cumplir. -/
def cumpleBajoMoral (m e : Nat) : Bool :=
  decide (e < m)

/-- El agente cumple bajo multa formal (que sustituye el marco moral por un
    precio explícito `f`) si la multa `f` supera estrictamente el esfuerzo `e`. -/
def cumpleBajoMulta (f e : Nat) : Bool :=
  decide (e < f)

/-- Coste social total de un régimen: suma el daño `d` si no se cumple más el
    coste administrativo y de vigilancia `a` (`0` bajo moral informal). -/
def costeSocialRegimen (cumple : Bool) (d a : Nat) : Nat :=
  (if cumple then 0 else d) + a

/-- (1) Moral suficiente (`e < m`): se cumple espontáneamente con coste social `0`.
    (2) Efecto contraproducente de la multa débil (`e < m`, `f ≤ e`, `0 < d`,
        `0 < a`): desplaza la moral, destruye el cumplimiento (`false`) y eleva
        el coste social de `0` a `d + a` (estrictamente mayor que `0` y que `d`).
    (3) Redundancia de la multa fuerte (`e < m`, `e < f`, `0 < a`): mantiene el
        cumplimiento pero añade un desperdicio administrativo estricto (`0 < a`).
    (4) Utilidad real cuando falta base moral (`m ≤ e`, `e < f`, `a < d`): la
        norma informal fracasa (coste `d`), mientras la norma legal bien
        calibrada restaura el cumplimiento y reduce el coste social (`a < d`). -/
theorem desplazamiento_moral_por_multa :
    (∀ m e d : Nat, e < m →
      cumpleBajoMoral m e = true ∧
      costeSocialRegimen (cumpleBajoMoral m e) d 0 = 0) ∧
    (∀ m e f d a : Nat, e < m → f ≤ e → 0 < d → 0 < a →
      cumpleBajoMoral m e = true ∧
      cumpleBajoMulta f e = false ∧
      costeSocialRegimen (cumpleBajoMoral m e) d 0 <
        costeSocialRegimen (cumpleBajoMulta f e) d a ∧
      d < costeSocialRegimen (cumpleBajoMulta f e) d a) ∧
    (∀ m e f d a : Nat, e < m → e < f → 0 < a →
      cumpleBajoMoral m e = true ∧
      cumpleBajoMulta f e = true ∧
      costeSocialRegimen (cumpleBajoMoral m e) d 0 <
        costeSocialRegimen (cumpleBajoMulta f e) d a) ∧
    (∀ m e f d a : Nat, m ≤ e → e < f → a < d →
      cumpleBajoMoral m e = false ∧
      cumpleBajoMulta f e = true ∧
      costeSocialRegimen (cumpleBajoMulta f e) d a <
        costeSocialRegimen (cumpleBajoMoral m e) d 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro m e d hem
    have hm : cumpleBajoMoral m e = true := by
      simp [cumpleBajoMoral, hem]
    refine ⟨hm, ?_⟩
    simp [hm, costeSocialRegimen]
  · intro m e f d a hem hfe hd ha
    have hm : cumpleBajoMoral m e = true := by
      simp [cumpleBajoMoral, hem]
    have hf : cumpleBajoMulta f e = false := by
      simp [cumpleBajoMulta]
      omega
    refine ⟨hm, hf, ?_, ?_⟩
    · simp [hm, hf, costeSocialRegimen]
      omega
    · simp [hf, costeSocialRegimen]
      omega
  · intro m e f d a hem hef ha
    have hm : cumpleBajoMoral m e = true := by
      simp [cumpleBajoMoral, hem]
    have hf : cumpleBajoMulta f e = true := by
      simp [cumpleBajoMulta, hef]
    refine ⟨hm, hf, ?_⟩
    simp [hm, hf, costeSocialRegimen]
    exact ha
  · intro m e f d a hme hef had
    have hm : cumpleBajoMoral m e = false := by
      simp [cumpleBajoMoral]
      omega
    have hf : cumpleBajoMulta f e = true := by
      simp [cumpleBajoMulta, hef]
    refine ⟨hm, hf, ?_⟩
    simp [hm, hf, costeSocialRegimen]
    exact had

end Estudio46
