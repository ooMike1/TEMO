/-!
# Estudio v0.43 · Dependencia inicial y reciprocidad entre generaciones

Responde a la crítica central desde las tradiciones confuciana (Mencio) y
comunitaria africana (Gyekye 2010): nadie empieza la vida como un adulto
autosuficiente firmando contratos. Todo ser humano nace vulnerable y depende
de generaciones anteriores antes de poder devolver nada.
1. Una ética reducida al intercambio simultáneo deja desprotegidos a los niños
   pequeños y rompe la continuidad de cualquier generación.
2. Una piedad filial convertida en obediencia ciega avala órdenes injustas que
   dañan a terceros (choca con N3).
3. La **reciprocidad diferida acotada por justicia** (cuidado hacia quien
   depende y gratitud hacia quien cuidó, siempre sin dañar a terceros) sostiene
   a todas las generaciones `k : Nat` sin exigir obediencia ciega.
-/

namespace Estudio43

/-- Etapa vital de una persona dentro de la cadena generacional. -/
inductive Etapa where
  | nino    -- vulnerable, no puede devolver nada hoy
  | adulto  -- capaz de cuidar
  | mayor   -- vulnerable, cuidó antes a la generación siguiente
  deriving DecidableEq, Repr

/-- Situación de cuidado hacia una persona en la cadena generacional. -/
structure SituacionGeneracional where
  etapa : Etapa
  puedeDevolverHoy : Bool
  cuidadoRecibidoAntes : Bool
  exigeDanarTerceros : Bool
  deriving DecidableEq, Repr

/-- 1. Intercambio simultáneo estricto: sólo cuida si el otro puede devolver hoy. -/
def intercambioSimultaneo (s : SituacionGeneracional) : Bool :=
  s.puedeDevolverHoy

/-- 2. Obediencia jerárquica ciega: obedece o atiende siempre a los mayores,
    incluso si piden dañar a un tercero inocente. -/
def obedienciaCiega (s : SituacionGeneracional) : Bool :=
  match s.etapa with
  | .nino   => true
  | .adulto => false
  | .mayor  => true

/-- 3. Reciprocidad diferida acotada por justicia: cuida a los niños (dependencia
    inicial) y corresponde a los mayores que cuidaron antes, pero rechaza toda
    orden que exija dañar a terceros inocentes. -/
def reciprocidadDiferida (s : SituacionGeneracional) : Bool :=
  (!s.exigeDanarTerceros) &&
    match s.etapa with
    | .nino   => true
    | .adulto => false
    | .mayor  => s.cuidadoRecibidoAntes

/-- Caso del niño pequeño (vulnerable, incapaz de devolver hoy, sin daño a terceros). -/
def casoNino : SituacionGeneracional := ⟨.nino, false, false, false⟩

/-- Caso del mayor que cuidó antes y ahora necesita cuidado justo. -/
def casoMayorJusto : SituacionGeneracional := ⟨.mayor, false, true, false⟩

/-- Caso de orden injusta de un mayor que exige dañar a un tercero inocente. -/
def casoOrdenInjusta : SituacionGeneracional := ⟨.mayor, false, true, true⟩

/-- En una cadena infinita de generaciones `k : Nat`, cada generación `k` pasa
    por la niñez (`casoNino`) y por la vejez tras haber cuidado (`casoMayorJusto`). -/
def sostenidaEnTodasGeneraciones (r : SituacionGeneracional → Bool) : Prop :=
  ∀ _k : Nat, r casoNino = true ∧ r casoMayorJusto = true

/-- (1) El intercambio simultáneo abandona tanto a los niños como a los mayores
        vulnerables y no sostiene ninguna generación.
    (2) La obediencia ciega sostiene el cuidado pero avala órdenes que dañan a
        terceros inocentes.
    (3) La reciprocidad diferida acotada por justicia sostiene a todas las
        generaciones `k : Nat` (niños y mayores) y bloquea toda exigencia que
        dañe a terceros inocentes. -/
theorem reciprocidad_entre_generaciones :
    (intercambioSimultaneo casoNino = false ∧
      intercambioSimultaneo casoMayorJusto = false ∧
      ¬ sostenidaEnTodasGeneraciones intercambioSimultaneo) ∧
    (obedienciaCiega casoOrdenInjusta = true) ∧
    (sostenidaEnTodasGeneraciones reciprocidadDiferida ∧
      ∀ s : SituacionGeneracional,
        s.exigeDanarTerceros = true → reciprocidadDiferida s = false) := by
  refine ⟨⟨rfl, rfl, ?_⟩, rfl, ⟨fun _ => ⟨rfl, rfl⟩, ?_⟩⟩
  · intro hs
    have h0 := (hs 0).1
    exact absurd h0 (by decide)
  · intro s hd
    unfold reciprocidadDiferida
    rw [hd]
    rfl

end Estudio43
