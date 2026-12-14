import Estudio_v33.Autoridad
import Estudio_v34.NoForzar
import Estudio_v34.Simetria
import Estudio_v34.Poder

/-!
# Estudio v0.56 · Exclusión unilateral, primer ocupante y cadena histórica

Analiza la pretensión de adquirir propiedad privada absoluta sobre recursos
naturales no producidos invocados por ocupación unilateral, precedencia temporal
o transferencia histórica:

1. **Incomposibilidad de la exclusión unilateral incondicional (`Estudio_v34`):**
   si dos personas reclaman a la vez un título unilateral para excluir al otro de
   un mismo sitio finito, ninguna moral conjuntamente realizable (`Composible`)
   puede otorgar autoridad por sí sola a ese título.
2. **Ausencia de permiso para forzar sin deber previo (`Estudio_v34`):** ni en
   el estado de partida sin deberes (`moralVacia`) ni ante títulos enfrentados
   sin precedencia válida tiene alguien permiso de forzar a otro a quedar fuera.
3. **Límites del primer ocupante (`Estudio_v34`):** la precedencia por orden de
   llegada (`precedeLlegada`) satisface anonimato formal y asimetría, pero se
   abstiene en empates simultáneos y no incorpora la necesidad vital de quien
   llega después.
4. **Cadena histórica limpia (`n : Nat`):** cualquier número de transferencias
   voluntarias limpias (`n`) no borra una apropiación originaria viciada
   (`origenLimpio = false`), y un único despojo en un paso `k < n` rompe la
   pureza histórica del título.
-/

namespace Estudio56

/-- Tres mundos posibles de uso exclusivo sobre un mismo sitio finito: nadie lo
    ocupa en exclusiva, lo ocupa sólo A (`true`) o lo ocupa sólo B (`false`). -/
inductive MundoSitio where
  | nadie
  | soloA
  | soloB
  deriving DecidableEq, Repr

/-- En cada mundo del sitio, `x = true` representa exclusión ejercida por la
    persona y `x = false` ceder o no excluir. -/
def cumpleSitio : MundoSitio → Bool → Bool → Prop
  | .nadie, _,     x => x = false
  | .soloA, true,  x => x = true
  | .soloA, false, x => x = false
  | .soloB, true,  x => x = false
  | .soloB, false, x => x = true

/-- Título de exclusión unilateral: quien ocupa exige su propia exclusividad. -/
def tituloExclusivoUnilateral (i j x : Bool) : Prop :=
  i = j ∧ x = true

/-- Precedencia temporal por orden de llegada (`Estudio34.porMenor`). -/
def precedeLlegada {P : Type} (llegada : P → Nat) (a b : P) : Prop :=
  Estudio34.porMenor llegada a b

/-- Cadena histórica limpia a lo largo de `n` transferencias: exige origen
    legítimo (`origenLimpio = true`) y que todas las transferencias `i < n` sean
    voluntarias y limpias. -/
def esTituloHistoricoLimpio (origenLimpio : Bool)
    (transferenciaLimpia : Nat → Bool) (n : Nat) : Prop :=
  origenLimpio = true ∧ ∀ i : Nat, i < n → transferenciaLimpia i = true

/-- (1) Incomposibilidad de la exclusión unilateral incondicional en `MundoSitio`.
    (2) Bajo la premisa puente `Estudio34.NoForzarSinDeber`, ni en `moralVacia` ni
        en choques de títulos sin precedencia válida hay permiso para forzar a
        otro fuera del recurso.
    (3) La precedencia por llegada es anónima y asimétrica, se abstiene cuando
        ambos llegan a la vez (`llegada a = llegada b`), y puede dar prioridad
        a quien menos necesidad vital tiene frente a quien llega después.
    (4) En cualquier cadena finita de `n` pasos, un origen ilegítimo nunca queda
        limpio por transferencias posteriores limpias, un origen y cadena
        limpios sí son válidos, y un solo eslabón viciado en `k < n` invalida
        toda la cadena. -/
theorem exclusion_unilateral_y_llegada :
    (Estudio34.EnfrentadosMundo cumpleSitio tituloExclusivoUnilateral ∧
      ¬ ∃ debe, Estudio33.DaAutoridad tituloExclusivoUnilateral debe ∧
        Estudio34.Composible cumpleSitio debe) ∧
    ((∀ {P A : Type} (debeNoForzar : P → P → A → Prop),
        Estudio34.NoForzarSinDeber (@Estudio34.moralVacia P A) debeNoForzar →
        ∀ i j x, debeNoForzar i j x) ∧
      (∀ {P A : Type} (titulo : P → P → A → Prop) (contraria : A → A)
          (obedece : P → A → Prop) (debeNoForzar : P → P → A → Prop),
        (∀ x, contraria (contraria x) = x) →
        (∀ j a, obedece j a → ∃ p, Estudio34.SoloSinOposicion titulo contraria p j a) →
        Estudio34.NoForzarSinDeber obedece debeNoForzar →
        ∀ i k j x, titulo i j x → titulo k j (contraria x) →
          ¬ obedece j x ∧ ¬ obedece j (contraria x) ∧
          (∀ p, debeNoForzar p j x) ∧ (∀ p, debeNoForzar p j (contraria x)))) ∧
    ((∀ {P : Type} (σ : Estudio34.Perm P) (llegada : P → Nat) (a b : P),
        precedeLlegada (Estudio34.renombraF σ llegada) (σ.f a) (σ.f b) ↔
          precedeLlegada llegada a b) ∧
      (∀ {P : Type} (llegada : P → Nat) (a b : P),
        precedeLlegada llegada a b → ¬ precedeLlegada llegada b a) ∧
      (∀ {P : Type} (llegada : P → Nat) (a b : P),
        llegada a = llegada b →
          ¬ precedeLlegada llegada a b ∧ ¬ precedeLlegada llegada b a) ∧
      (∀ t1 t2 n1 n2 : Nat, t1 < t2 → n1 < n2 →
        let llegada : Bool → Nat := fun | true => t1 | false => t2
        let necesidad : Bool → Nat := fun | true => n1 | false => n2
        precedeLlegada llegada true false ∧ necesidad true < necesidad false)) ∧
    ((∀ n : Nat, ¬ esTituloHistoricoLimpio false (fun _ => true) n) ∧
      (∀ n : Nat, esTituloHistoricoLimpio true (fun _ => true) n) ∧
      (∀ n k : Nat, k < n →
        ¬ esTituloHistoricoLimpio true (fun i => decide (i ≠ k)) n)) := by
  have hEnf : Estudio34.EnfrentadosMundo cumpleSitio tituloExclusivoUnilateral := by
    refine ⟨true, false, true, false, true, true, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, fun m ⟨h1, h2⟩ => ?_⟩
    cases m
    · exact nomatch h1
    · exact nomatch h2
    · exact nomatch h1
  refine ⟨⟨hEnf, fun ⟨debe, hda, hcomp⟩ =>
        Estudio34.puente_y_titulos_interpersonales.2.1 cumpleSitio
          tituloExclusivoUnilateral debe hda hEnf hcomp⟩,
    ⟨fun debeNoForzar puente i j x => puente i j x (fun h => nomatch h),
      Estudio34.no_obedecer_no_prohibe_forzar.2.2.1⟩,
    ⟨Estudio34.tirano_y_desempate.2.1,
      Estudio34.tirano_y_desempate.2.2.1,
      fun llegada a b heq => by
        unfold precedeLlegada Estudio34.porMenor
        rw [heq]
        exact ⟨Nat.lt_irrefl _, Nat.lt_irrefl _⟩,
      fun t1 t2 n1 n2 ht hn => ⟨ht, hn⟩⟩,
    ⟨fun n h => Bool.noConfusion h.1,
      fun n => ⟨rfl, fun _ _ => rfl⟩,
      fun n k hk ⟨_, htrans⟩ => by
        have h := htrans k hk
        simp at h⟩⟩

end Estudio56
