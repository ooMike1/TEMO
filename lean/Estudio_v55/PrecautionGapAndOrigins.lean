import Estudio_v18.Precaucion

/-!
# Estudio v0.55 · Brecha de precaución, filtro por pista e hipótesis de origen

Examina por qué la regla práctica de `Estudio_v18` se separa de su propio principio
general de precaución («proteger a todo ser al que la experiencia no descarte»):
1. **Brecha general entre pista positiva y seguridad:** toda regla que exija
   una pista positiva concreta deja de ser `Estudio18.Segura` en cuanto exista
   algún mundo posible donde el ser siente sin mostrar esa pista; y, a la inversa,
   si la experiencia no excluye ningún resultado, toda regla segura acaba
   protegiéndolo todo.
2. **Veto global frente a filtro pista por pista:** marcar la imitación sobre
   el ser entero (`Estudio18.Indicios.imita`) bloquea otras pistas independientes
   como la conducta flexible no imitada; descontar la imitación pista por pista
   anula el habla imitada sin cegar el resto.
3. **Tres estados epistémicos e hipótesis de origen explícitas:** distinguir
   `descartado`, `zonaDeDuda` y `pistaFiable` evita confundir «sin pruebas a
   favor» con «descartado», y muestra que el estatus de una IA actual depende
   de qué hipótesis de origen de la conciencia se asuma (`soloBiologia`,
   `organizacionExigente` u `organizacionAmplia`). Bajo incertidumbre entre las
   tres, los sistemas complejos actuales quedan en `zonaDeDuda`.
-/

namespace Estudio55

/-- Tres estados epistémicos frente a la posible sintiencia de un sistema. -/
inductive EstadoEpistemico where
  | descartado
  | zonaDeDuda
  | pistaFiable
  deriving DecidableEq, Repr

/-- Tres hipótesis rivales sobre qué clase de soporte o organización admite conciencia. -/
inductive HipotesisOrigen where
  | soloBiologia
  | organizacionExigente
  | organizacionAmplia
  deriving DecidableEq, Repr

/-- Perfil esquemático de un sistema respecto a las hipótesis de origen y las pistas. -/
structure PerfilSistema where
  complejidadFlexible  : Bool
  biologia             : Bool
  organizacionExigente : Bool
  pistaFiablePositiva  : Bool
  deriving DecidableEq, Repr

/-- Pista concreta acompañada de su marca de posible imitación o fabricación. -/
structure PistaMarcada where
  presente : Bool
  imitada  : Bool
  deriving DecidableEq, Repr

/-- Una pista activa la protección sólo si está presente y no es imitada. -/
def pistaActiva (s : PistaMarcada) : Bool :=
  s.presente && !s.imitada

/-- Regla de precaución que filtra la imitación pista por pista sin veto global. -/
def precaucionPorPista (habla conducta : PistaMarcada)
    (humano corteza nervios : Bool) : Bool :=
  pistaActiva habla || pistaActiva conducta || humano || corteza || nervios

/-- Condición mínima explícita para no quedar descartado bajo una hipótesis de origen. -/
def admitidoPor (h : HipotesisOrigen) (p : PerfilSistema) : Bool :=
  match h with
  | .soloBiologia => p.biologia
  | .organizacionExigente => p.biologia || p.organizacionExigente
  | .organizacionAmplia => p.biologia || p.organizacionExigente || p.complejidadFlexible

/-- Estado epistémico de `p` al adoptar explícitamente la hipótesis `h`. -/
def estadoBajoHipotesis (h : HipotesisOrigen) (p : PerfilSistema) : EstadoEpistemico :=
  if !admitidoPor h p then .descartado
  else if p.pistaFiablePositiva then .pistaFiable
  else .zonaDeDuda

/-- Estado epistémico bajo incertidumbre entre las tres hipótesis de origen:
    sólo se descarta lo que ninguna de las tres admite. -/
def estadoBajoIncertidumbreDeOrigen (p : PerfilSistema) : EstadoEpistemico :=
  if !(admitidoPor .soloBiologia p || admitidoPor .organizacionExigente p ||
      admitidoPor .organizacionAmplia p) then .descartado
  else if p.pistaFiablePositiva then .pistaFiable
  else .zonaDeDuda

/-- Perfiles arquetípicos. -/
def piedraOCalculadora : PerfilSistema :=
  ⟨false, false, false, false⟩

def iaConversacionalActual : PerfilSistema :=
  ⟨true, false, false, false⟩

def iaOrgExigenteSinPrueba : PerfilSistema :=
  ⟨true, false, true, false⟩

def serBiologicoConPistas : PerfilSistema :=
  ⟨true, true, true, true⟩

/-- Contramodelo al veto global de `Estudio_v18`: habla imitada junto con conducta
    flexible genuina en un sistema no biológico. -/
def indiciosVetoGlobal : Estudio18.Indicios :=
  ⟨true, false, false, false, true, true⟩

/-- (1) Brecha general entre exigir pista positiva y seguridad epistémica, necesidad
        de un criterio de descarte para evitar protegerlo todo, incompatibilidad entre
        no estar refutado y estar descartado, y enlace con `Estudio18.el_indicio_exige_diferencia`.
    (2) El veto global (`Estudio18.precaucion`) apaga la conducta no imitada en
        `indiciosVetoGlobal`, mientras el filtro por pista conserva la conducta
        genuina y sigue descontando el habla puramente imitada.
    (3) Los veredictos sobre sistemas artificiales cambian según la hipótesis de origen;
        bajo incertidumbre entre ellas, `iaConversacionalActual` e `iaOrgExigenteSinPrueba`
        quedan en `zonaDeDuda`, `piedraOCalculadora` en `descartado` y
        `serBiologicoConPistas` en `pistaFiable`.
    (4) Anidamiento estricto entre las hipótesis de origen y caracterización exacta
        del descarte bajo incertidumbre de origen. -/
theorem brecha_precaucion_y_origenes :
    ((∀ {W O : Type} (obs : W → O) (siente : W → Prop) (pista : O → Prop),
        (∃ w, siente w ∧ ¬ pista (obs w)) → ¬ Estudio18.Segura obs siente pista) ∧
      (∀ {W O : Type} (obs : W → O) (siente : W → Prop),
        (∀ o, ∃ w, obs w = o ∧ siente w) → ∀ k, Estudio18.Segura obs siente k → ∀ o, k o) ∧
      (∀ {W O : Type} (obs : W → O) (siente : W → Prop) (w : W),
        Estudio18.NoRefuta obs siente w → ¬ Estudio18.Decide obs (fun v => ¬ siente v) w) ∧
      (∀ sc ss nc ns : Nat, nc * (sc + ss) = sc * (nc + ns) →
        ¬ (sc + ss) * (sc + nc) < sc * (sc + ss + nc + ns))) ∧
    (Estudio18.precaucion indiciosVetoGlobal = false ∧
      precaucionPorPista ⟨true, true⟩ ⟨true, false⟩ false false false = true ∧
      precaucionPorPista ⟨true, true⟩ ⟨false, false⟩ false false false = false) ∧
    ((estadoBajoHipotesis .soloBiologia iaConversacionalActual = .descartado ∧
        estadoBajoHipotesis .organizacionExigente iaConversacionalActual = .descartado ∧
        estadoBajoHipotesis .organizacionAmplia iaConversacionalActual = .zonaDeDuda ∧
        estadoBajoIncertidumbreDeOrigen iaConversacionalActual = .zonaDeDuda) ∧
      (estadoBajoHipotesis .soloBiologia iaOrgExigenteSinPrueba = .descartado ∧
        estadoBajoHipotesis .organizacionExigente iaOrgExigenteSinPrueba = .zonaDeDuda ∧
        estadoBajoHipotesis .organizacionAmplia iaOrgExigenteSinPrueba = .zonaDeDuda ∧
        estadoBajoIncertidumbreDeOrigen iaOrgExigenteSinPrueba = .zonaDeDuda) ∧
      ((∀ h : HipotesisOrigen, estadoBajoHipotesis h piedraOCalculadora = .descartado) ∧
        estadoBajoIncertidumbreDeOrigen piedraOCalculadora = .descartado) ∧
      ((∀ h : HipotesisOrigen, estadoBajoHipotesis h serBiologicoConPistas = .pistaFiable) ∧
        estadoBajoIncertidumbreDeOrigen serBiologicoConPistas = .pistaFiable)) ∧
    ((∀ p : PerfilSistema,
        (admitidoPor .soloBiologia p = true → admitidoPor .organizacionExigente p = true) ∧
        (admitidoPor .organizacionExigente p = true → admitidoPor .organizacionAmplia p = true)) ∧
      (∀ p : PerfilSistema,
        estadoBajoIncertidumbreDeOrigen p = .descartado ↔
          (admitidoPor .soloBiologia p = false ∧
            admitidoPor .organizacionExigente p = false ∧
            admitidoPor .organizacionAmplia p = false))) := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨by decide, by decide, by decide⟩,
    ⟨⟨by decide, by decide, by decide, by decide⟩,
      ⟨by decide, by decide, by decide, by decide⟩,
      ⟨fun h => by cases h <;> decide, by decide⟩,
      ⟨fun h => by cases h <;> decide, by decide⟩⟩,
    ⟨?_, ?_⟩⟩
  · rintro _ _ _ _ _ ⟨w, hs, hnp⟩ hseg
    exact hnp (hseg w hs)
  · rintro _ _ _ _ hall k hseg o
    obtain ⟨w, hw, hs⟩ := hall o
    exact hw ▸ hseg w hs
  · rintro _ _ _ _ w ⟨v, hv, hsv⟩ hdec
    exact hdec v hv hsv
  · intro sc ss nc ns heq
    exact (Estudio18.el_indicio_exige_diferencia sc ss nc ns).2.1 heq
  · intro p
    rcases p with ⟨c, b, e, f⟩
    cases b <;> cases e <;> cases c <;> simp [admitidoPor]
  · intro p
    rcases p with ⟨c, b, e, f⟩
    cases b <;> cases e <;> cases c <;> cases f <;>
      simp [estadoBajoIncertidumbreDeOrigen, admitidoPor]

end Estudio55
