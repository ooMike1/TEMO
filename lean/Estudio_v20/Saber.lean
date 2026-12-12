/- Estudio v0.20 · ¿Transmitir lo sabido hace más probable el bien que el mal?
   Quien elige tiene varias opciones. De cada una cree un efecto sobre otro, y cada una tiene un
   efecto real. Los efectos son enteros: positivos si son un bien para el otro y negativos si son
   un daño. Su fin puntúa los efectos: quien quiere el bien prefiere el mayor y quien quiere
   dañar, el menor. Elige una opción que, según lo que cree, ninguna otra supera para su fin.
   Saberlo todo es creer de cada opción su efecto real. -/
namespace Estudio20

-- Una opción: lo que se cree de su efecto sobre otro y su efecto real.
abbrev Opcion := Int × Int

abbrev Elige (fin : Int → Int) (ops : List Opcion) (x : Opcion) : Prop :=
  x ∈ ops ∧ ∀ y ∈ ops, fin y.1 ≤ fin x.1

def verdad (ops : List Opcion) : List Opcion := ops.map fun o => (o.2, o.2)

-- Dos fines: querer el bien del otro y querer dañarlo.
abbrev quiereBien : Int → Int := id
abbrev quiereDanar : Int → Int := fun e => -e

-- El médico no sabe que, si no se lava las manos, la paciente enferma (−5), y cree que lavarse
-- la retrasa (−1). El envenenador confunde el azúcar (0) con el veneno (−5).
def medico : List Opcion := [(0, -5), (-1, 0)]
def envenenador : List Opcion := [(-5, 0), (0, -5)]

-- Saberlo todo acerca a cada uno a su fin: nunca elige algo peor para su fin que otra opción
-- disponible, tampoco que la que habría elegido sin saber. Para el otro, eso es un bien si
-- quien elige quiere el bien y un daño si quiere dañar. El médico deja de dañar por error, y el
-- envenenador, que por error no dañaba, daña.
theorem el_saber_sirve_a_quien_lo_tiene :
    (∀ (fin : Int → Int) (ops : List Opcion) x, Elige fin (verdad ops) x →
      ∀ z ∈ ops, fin z.2 ≤ fin x.2) ∧
    (∀ (ops : List Opcion) x, Elige quiereBien (verdad ops) x → ∀ z ∈ ops, z.2 ≤ x.2) ∧
    (∀ (ops : List Opcion) x, Elige quiereDanar (verdad ops) x → ∀ z ∈ ops, x.2 ≤ z.2) ∧
    (Elige quiereBien medico (0, -5) ∧ ¬ Elige quiereBien medico (-1, 0) ∧
      Elige quiereBien (verdad medico) (0, 0)) ∧
    (Elige quiereDanar envenenador (-5, 0) ∧ ¬ Elige quiereDanar envenenador (0, -5) ∧
      Elige quiereDanar (verdad envenenador) (-5, -5)) := by
  have general : ∀ (fin : Int → Int) (ops : List Opcion) x, Elige fin (verdad ops) x →
      ∀ z ∈ ops, fin z.2 ≤ fin x.2 := by
    intro fin ops x ⟨hx, hmax⟩ z hz
    obtain ⟨o, _, rfl⟩ := List.mem_map.mp hx
    exact hmax (z.2, z.2) (List.mem_map.mpr ⟨z, hz, rfl⟩)
  refine ⟨general, fun ops x h z hz => general _ ops x h z hz, fun ops x h z hz => ?_,
    by decide, by decide⟩
  have := general _ ops x h z hz
  simp only [quiereDanar] at this
  omega

-- Quien quiere el bien cree que A hará 10 y B, 8. En realidad A hace 5 y B daña 10. Si sólo se
-- le dice la verdad sobre A, elige B: una verdad suelta, entre creencias falsas, empeora su
-- elección. Toda la verdad no la empeora.
def creencias : List Opcion := [(10, 5), (8, -10)]
def suelta : List Opcion := [(5, 5), (8, -10)]

theorem una_verdad_suelta_puede_empeorar :
    (Elige quiereBien creencias (10, 5) ∧
      ∀ x ∈ creencias, Elige quiereBien creencias x → x.2 = 5) ∧
    (Elige quiereBien suelta (8, -10) ∧ ∀ x ∈ suelta, Elige quiereBien suelta x → x.2 = -10) ∧
    (Elige quiereBien (verdad creencias) (5, 5) ∧
      ∀ x ∈ verdad creencias, Elige quiereBien (verdad creencias) x → x.2 = 5) := by
  decide

end Estudio20
