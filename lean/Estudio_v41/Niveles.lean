/-!
# Estudio v0.41 · Parcialidad legítima bajo reglas anónimas (dos niveles de imparcialidad)

Separa el favoritismo por nombre propio (privilegio nominal, contrario al
anonimato de la v0.7 y v0.34) de la parcialidad relacional («cada persona
cuida especialmente de quienes tienen vínculo cercano con ella»). Para
cualquier conjunto de personas `P` y cualquier permutación de identidades `π`,
la regla relacional es estrictamente anónima (imparcialidad de segundo nivel,
Barry 1995; Hooker 2013), mientras que la imparcialidad estricta de primer
nivel prohíbe distinguir entre un ser querido y un desconocido.
-/

namespace Estudio41

/-- Regla de cuidado basada en la relación de vínculo cercano (segundo nivel):
    el agente `a` prioriza a `b` si `b` es cercano a `a`. -/
def reglaRelacional {P : Type} (vinc : P → P → Bool) (a b : P) : Bool :=
  vinc a b

/-- Regla de privilegio nominal: prioriza siempre a una persona fija `favorito`
    sin importar quién actúa ni qué vínculo exista. -/
def reglaNominal {P : Type} [DecidableEq P] (favorito : P) (_a b : P) : Bool :=
  b == favorito

/-- Imparcialidad estricta de primer nivel: un agente no puede priorizar a una
    persona sobre otra. -/
def ImparcialPrimerNivel {P : Type} (trato : P → P → Bool) : Prop :=
  ∀ a b1 b2 : P, trato a b1 = trato a b2

/-- Modelo finito de 3 personas: Ana (`0`) tiene vínculo cercano con su hija
    Clara (`1`) y no con el desconocido Diego (`2`). -/
inductive Persona3 where
  | ana | clara | diego
  deriving DecidableEq, Repr

def vinc3 : Persona3 → Persona3 → Bool
  | .ana,   .clara => true
  | .clara, .ana   => true
  | _,      _      => false

/-- Permutación que intercambia a Clara y Diego (cambiando los nombres). -/
def trocaCD : Persona3 → Persona3
  | .ana   => .ana
  | .clara => .diego
  | .diego => .clara

/-- (1) Anonimato general de segundo nivel: para cualquier tipo `P`, cualquier
        permutación `π` y cualquier relación de vínculo renombrada coherentemente
        (`vinc' (π x) (π y) = vinc x y`), la regla relacional da exactamente el
        mismo resultado tras renombrar las personas.
    (2) La regla relacional permite priorizar al ser querido frente al
        desconocido (viola la imparcialidad estricta de primer nivel, rompiendo
        el empate simétrico de la v0.36 sin dar privilegios por nombre).
    (3) En cambio, el privilegio nominal hacia Clara viola el anonimato al
        intercambiar a Clara y Diego. -/
theorem parcialidad_bajo_anonimato :
    (∀ {P : Type} (π : P → P) (vinc vinc' : P → P → Bool),
      (∀ x y : P, vinc' (π x) (π y) = vinc x y) →
      ∀ a b : P, reglaRelacional vinc' (π a) (π b) = reglaRelacional vinc a b) ∧
    (reglaRelacional vinc3 .ana .clara = true ∧
      reglaRelacional vinc3 .ana .diego = false ∧
      ¬ ImparcialPrimerNivel (reglaRelacional vinc3)) ∧
    (reglaNominal Persona3.clara .ana .clara = true ∧
      reglaNominal Persona3.clara (trocaCD .ana) (trocaCD .clara) = false) := by
  refine ⟨?_, ?_, ?_⟩
  · intro _ π vinc vinc' hren a b
    exact hren a b
  · refine ⟨rfl, rfl, ?_⟩
    intro himp
    have h := himp .ana .clara .diego
    exact absurd h (by decide)
  · exact ⟨rfl, rfl⟩

end Estudio41
