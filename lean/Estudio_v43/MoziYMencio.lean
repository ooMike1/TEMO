import Estudio_v41.Terceros
import Estudio_v41.Esferas

/-!
# Estudio v0.43 · El debate Mozi–Mencio y su síntesis con la v0.41

Formaliza el debate clásico chino de hace 2.500 años entre **Mozi** (cuidado
inclusivo universal y condena de la agresión entre clanes y del favoritismo en
cargos, citado en Fraser 2024) y **Mencio** (defensa del cuidado gradual con
raíz en la familia, *Mengzi* 3B9, citado en Van Norden 2024), conectándolo
directamente con la v0.41:
1. La **parcialidad tribal excluyente** (blanco de Mozi) prioriza a los suyos
   pero admite dañar a terceros y desatiende urgencias extremas ajenas.
2. El **cuidado plano sin gradación** (blanco de Mencio) rechaza dañar a
   terceros y atiende urgencias, pero borra toda prioridad familiar en casos
   comparables.
3. El **cuidado gradual acotado por justicia** (v0.41) supera ambas críticas a
   la vez: conserva la raíz familiar (Mencio), bloquea la agresión contra
   terceros y atiende urgencias extremas (Mozi), y exige mérito imparcial sin
   nepotismo en los cargos comunes (punto de encuentro entre Mozi y Confucio).
-/

namespace Estudio43

open Estudio41

/-- Una propuesta de cuidado se evalúa en tres pruebas:
    - `bloqueaAgresion`: rechaza dañar a un tercero inocente por ventaja propia;
    - `atiendeUrgencia`: atiende una urgencia extrema ajena (`casoUrgenciaAjena`);
    - `preservaRaizFamiliar`: permite priorizar a los propios en `casoComparable`. -/
structure PropuestaCuidado where
  admiteActo : ActoPrivado → Prop
  reglaAyuda : EscenarioAyuda → Bool

def PasaTresPruebas (p : PropuestaCuidado) : Prop :=
  ¬ p.admiteActo ⟨100, 1⟩ ∧
  RespetaUrgencia p.reglaAyuda ∧
  PreservaVinculos p.reglaAyuda

/-- 1. Parcialidad tribal excluyente: aprueba beneficiar al clan aunque dañe a
    un tercero (`dano < beneficio`) y ayuda siempre al cercano. -/
abbrev parcialidadTribal : PropuestaCuidado :=
  { admiteActo := fun a => a.danoTercero < a.beneficioCercano
  , reglaAyuda := parcialidadAbsoluta }

/-- 2. Cuidado plano sin gradación (lectura estricta de primer nivel): respeta
    N3 y urgencias, pero borra la preferencia familiar en casos comparables. -/
abbrev cuidadoPlano : PropuestaCuidado :=
  { admiteActo := AdmisibleN3
  , reglaAyuda := imparcialidadEstricta }

/-- 3. Cuidado gradual acotado por justicia (síntesis Mozi–Mencio–Estudio v0.41):
    muro negativo de N3 + parcialidad acotada por umbral de urgencia (`2`). -/
abbrev cuidadoGradualJusto : PropuestaCuidado :=
  { admiteActo := AdmisibleN3
  , reglaAyuda := parcialidadAcotada 2 }

/-- (1) La parcialidad tribal preserva el vínculo familiar, pero falla contra la
        agresión a terceros y contra las urgencias extremas ajenas (crítica de Mozi).
    (2) El cuidado plano evita la agresión y atiende urgencias, pero borra la
        raíz familiar en situaciones comparables (crítica de Mencio).
    (3) El cuidado gradual acotado por justicia pasa las tres pruebas a la vez,
        y en cargos comunes mantiene la selección imparcial por mérito sin
        nepotismo (v0.41). -/
theorem sintesis_mozi_y_mencio :
    (PreservaVinculos parcialidadTribal.reglaAyuda ∧
      parcialidadTribal.admiteActo ⟨100, 1⟩ ∧
      ¬ RespetaUrgencia parcialidadTribal.reglaAyuda ∧
      ¬ PasaTresPruebas parcialidadTribal) ∧
    (¬ cuidadoPlano.admiteActo ⟨100, 1⟩ ∧
      RespetaUrgencia cuidadoPlano.reglaAyuda ∧
      ¬ PreservaVinculos cuidadoPlano.reglaAyuda ∧
      ¬ PasaTresPruebas cuidadoPlano) ∧
    (PasaTresPruebas cuidadoGradualJusto ∧
      ∀ mC mA : Nat,
        RespetaEsfera (seleccionImparcial mC mA) ∧
        ¬ HayNepotismo (seleccionImparcial mC mA)) := by
  refine ⟨⟨rfl, by decide, by decide, fun ⟨hno, _, _⟩ => hno (by decide)⟩,
    ⟨by decide, rfl, by decide, fun ⟨_, _, hpres⟩ => absurd hpres (by decide)⟩,
    ⟨⟨by decide, rfl, rfl⟩, Estudio41.esfera_privada_y_nepotismo.2.2.1.2.2⟩⟩

end Estudio43
