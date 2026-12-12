/- Estudio v0.22 · ¿Obliga lo mejor?
   Lo mejor y lo que se sabe. Diez mineros están atrapados en el pozo A o en el B, y no se sabe en
   cuál. Con los sacos que hay se puede tapar uno. Si se tapa aquel en el que están, se salvan
   todos; si se tapa el otro, el agua va a su pozo y se ahogan todos; si no se tapa ninguno, muere
   uno. Cada acto se describe por los mineros que salva si están en A y si están en B. -/
namespace Estudio22

abbrev Acto := Int × Int

def tapaA : Acto := (10, 0)
def tapaB : Acto := (0, 10)
def ninguno : Acto := (9, 9)
def mineros : List Acto := [tapaA, tapaB, ninguno]

-- Un acto es el mejor según una valoración si ningún otro disponible la supera.
abbrev Mejor (val : Acto → Int) (actos : List Acto) (x : Acto) : Prop :=
  x ∈ actos ∧ ∀ y ∈ actos, val y ≤ val x

-- Lo que el acto garantiza, estén donde estén, y su media si están en A con probabilidad k/n,
-- multiplicada por n.
abbrev garantia : Acto → Int := fun a => min a.1 a.2
abbrev media (k n : Int) : Acto → Int := fun a => k * a.1 + (n - k) * a.2

-- No tapar ninguno no es lo mejor ni si están en A ni si están en B, y ningún acto es el mejor en
-- los dos casos. Por lo que garantiza, lo mejor es no tapar ninguno, y sólo eso. Por la media, no
-- tapar ninguno supera a los otros dos actos si y sólo si la probabilidad de que estén en A está
-- entre 1/10 y 9/10.
theorem lo_debido_no_es_lo_mejor :
    (¬ Mejor Prod.fst mineros ninguno ∧ ¬ Mejor Prod.snd mineros ninguno) ∧
    (∀ x ∈ mineros, ¬ (Mejor Prod.fst mineros x ∧ Mejor Prod.snd mineros x)) ∧
    (Mejor garantia mineros ninguno ∧ ∀ x ∈ mineros, Mejor garantia mineros x → x = ninguno) ∧
    (∀ k n : Int, (media k n tapaA < media k n ninguno ∧ media k n tapaB < media k n ninguno) ↔
      n < 10 * k ∧ 10 * k < 9 * n) := by
  refine ⟨by decide, by decide, by decide, fun k n => ?_⟩
  simp only [media, tapaA, tapaB, ninguno]
  constructor
  · intro ⟨h1, h2⟩
    exact ⟨by omega, by omega⟩
  · intro ⟨h1, h2⟩
    exact ⟨by omega, by omega⟩

-- Lo que cada acto hace a cada persona según dónde estén: al minero más bajo y a cada uno de los
-- otros nueve, 1 si vive y 0 si muere; primero si están en A y después si están en B.
abbrev Efecto := (Int × Int) × (Int × Int)

def porPersona : List Efecto := [((1, 1), (0, 0)), ((0, 0), (1, 1)), ((0, 1), (0, 1))]

-- Según lo que se sabe, un acto desperdicia si otro no es peor para nadie en ningún caso posible
-- y es mejor para alguien en alguno.
abbrev DominaSabiendo (y x : Efecto) : Prop :=
  (x.1.1 ≤ y.1.1 ∧ x.1.2 ≤ y.1.2 ∧ x.2.1 ≤ y.2.1 ∧ x.2.2 ≤ y.2.2) ∧
    (x.1.1 < y.1.1 ∨ x.1.2 < y.1.2 ∨ x.2.1 < y.2.1 ∨ x.2.2 < y.2.2)

-- Ningún acto desperdicia: no desperdiciar permite los tres, y no decide qué hacer sin saber.
theorem no_desperdiciar_no_decide_los_mineros :
    ∀ x ∈ porPersona, ∀ y ∈ porPersona, ¬ DominaSabiendo y x := by
  decide

end Estudio22
