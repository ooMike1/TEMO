-- Estudio v0.28 · Válido no es verdadero.
-- Aristóteles definió la deducción como un razonamiento en el que, supuestas unas cosas, otra
-- distinta se sigue por necesidad. Aquí un razonamiento es válido si su conclusión se cumple en
-- todos los modelos en que se cumplen sus premisas. Que sea válido no dice que la conclusión sea
-- verdadera: para eso hace falta además que las premisas lo sean en el modelo real.

namespace Estudio28

def Valido {M : Type} (premisas conclusion : M → Prop) : Prop :=
  ∀ m, premisas m → conclusion m

-- El silogismo de los peces. Cada mundo dice qué seres son peces y cuáles vuelan.
inductive Ser where
  | atun
  | gaviota

structure Mundo where
  pez : Ser → Bool
  vuela : Ser → Bool

def todosLosPecesVuelan (m : Mundo) : Prop := ∀ x, m.pez x = true → m.vuela x = true
def atunEsPez (m : Mundo) : Prop := m.pez .atun = true
def atunVuela (m : Mundo) : Prop := m.vuela .atun = true

-- En el mundo real, el atún es un pez y no vuela, y la gaviota vuela y no es un pez.
def esPez : Ser → Bool
  | .atun => true
  | .gaviota => false

def vuelaDe : Ser → Bool
  | .atun => false
  | .gaviota => true

def mundoReal : Mundo := ⟨esPez, vuelaDe⟩

-- Afirmar el consecuente. Cada mundo dice si llueve y si el suelo está mojado.
def siLlueveSeMoja (m : Bool × Bool) : Prop := m.1 = true → m.2 = true
def sueloMojado (m : Bool × Bool) : Prop := m.2 = true
def llueve (m : Bool × Bool) : Prop := m.1 = true

/-- (1) Un razonamiento válido con premisas verdaderas tiene la conclusión verdadera.
(2) «Todos los peces vuelan; el atún es un pez; luego el atún vuela» es válido, y en el mundo
real su primera premisa y su conclusión son falsas. (3) «Si llueve, el suelo se moja; el suelo
está mojado; luego llueve» tiene premisas y conclusión verdaderas cuando llueve, y no es válido.
(4) Sin premisas sólo se deduce lo que se cumple en todos los modelos. -/
theorem valido_no_es_verdadero :
    (∀ {M : Type} (premisas conclusion : M → Prop) (real : M),
      Valido premisas conclusion → premisas real → conclusion real) ∧
    (Valido (fun m => todosLosPecesVuelan m ∧ atunEsPez m) atunVuela ∧
      ¬ todosLosPecesVuelan mundoReal ∧ atunEsPez mundoReal ∧ ¬ atunVuela mundoReal) ∧
    ((siLlueveSeMoja (true, true) ∧ sueloMojado (true, true)) ∧ llueve (true, true) ∧
      ¬ Valido (fun m => siLlueveSeMoja m ∧ sueloMojado m) llueve) ∧
    (∀ {M : Type} (conclusion : M → Prop),
      Valido (fun _ => True) conclusion ↔ ∀ m, conclusion m) :=
  ⟨fun _ _ real valido h => valido real h,
    ⟨fun _ ⟨todos, pez⟩ => todos .atun pez, fun todos => Bool.noConfusion (todos .atun rfl), rfl,
      fun h => Bool.noConfusion h⟩,
    ⟨⟨fun _ => rfl, rfl⟩, rfl,
      fun valido => Bool.noConfusion (valido (false, true) ⟨fun _ => rfl, rfl⟩)⟩,
    fun _ => ⟨fun h m => h m trivial, fun h m _ => h m⟩⟩

end Estudio28
