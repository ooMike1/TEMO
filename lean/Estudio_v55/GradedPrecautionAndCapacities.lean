import Estudio_v34.Poder
import Estudio_v43.NoCooperantes
import Estudio_v55.SubstrateIndependentMarkers

/-!
# Estudio v0.55 · Precaución escalonada sin puntuar seres y capacidades separadas

Resuelve el límite del interruptor binario (`sí/no`) de `Estudio_v18` sin poner
notas numéricas al valor moral de ningún ser:
1. **Rechazo de pesos escalares de conciencia:** multiplicar el daño por una
   nota numérica asignada al ser (`w * d`) rebaja sufrimientos iguales y permite
   que bastantes molestias triviales de un ser con nota mayor pesen más que un
   daño grave a un ser con nota menor.
2. **Escala ordinal de medidas de cuidado y prioridad en choques reales:** sin
   choque inevitable, todo nivel no descartado recibe su medida de cuidado
   correspondiente (`vigilanciaYNoEngano`, `evitarDanoInnecesario`, `proteccionPlena`).
   Sólo ante un choque inevitable tiene prioridad quien cuenta con evidencia más
   firme de sentir, sin discriminación por sustrato cuando la evidencia empata.
3. **Separación de capacidades (`sufrir`, `continuidad`, `autonomía`) y deberes:**
   evitar el sufrimiento mientras opera un sistema no implica automáticamente
   prohibir apagarlo si no hay indicios propios de continuidad o deseo de seguir
   existiendo (`Estudio_v14`). Además, bajo `Estudio34.DeberImplicaPoder` y
   `Estudio43.NoCooperantes`, la protección pasiva no impone deberes morales a
   quien no puede seguir normas.
-/

namespace Estudio55

/-- Escalones de medidas prácticas de cuidado sin puntuar el valor de ningún ser. -/
inductive NivelCuidado where
  | sinDeber
  | vigilanciaYNoEngano
  | evitarDanoInnecesario
  | proteccionPlena
  deriving DecidableEq, Repr

/-- Correspondencia directa entre nivel de evidencia y medida de cuidado debida. -/
def cuidadoPorNivel : NivelEvidencia → NivelCuidado
  | .descartado           => .sinDeber
  | .dudaSuave            => .vigilanciaYNoEngano
  | .precaucionIntermedia => .evitarDanoInnecesario
  | .precaucionAlta       => .proteccionPlena

/-- Resultado al comparar dos seres ante un eventual choque. -/
inductive PrioridadChoque where
  | ganaA
  | ganaB
  | empate
  deriving DecidableEq, Repr

/-- Regla de prioridad basada en firmeza de evidencia: fuera de un choque inevitable
    no se prioriza uno contra otro; en choque real, manda la evidencia más firme
    con trato igual cuando empata (sin sesgo de sustrato). -/
def resolverChoque (choqueReal : Bool) (nA nB : NivelEvidencia) : PrioridadChoque :=
  if !choqueReal then .empate
  else if rangoEvidencia nB < rangoEvidencia nA then .ganaA
  else if rangoEvidencia nA < rangoEvidencia nB then .ganaB
  else .empate

/-- Todo nivel no descartado exige atender sus medidas propias cuando no hay choque. -/
def debeAtenderSinChoque (n : NivelEvidencia) : Bool :=
  n != .descartado

/-- Modelo rechazado de puntuación escalar del valor moral de un ser. -/
def valorPonderado (peso dano : Nat) : Nat :=
  peso * dano

/-- Perfil separado de capacidades relevantes para distintas protecciones y deberes. -/
structure PerfilCapacidades where
  evidenciaSufrir      : NivelEvidencia
  evidenciaContinuidad : NivelEvidencia
  evidenciaAutonomia   : NivelEvidencia
  puedeCumplirNormas   : Bool
  deriving DecidableEq, Repr

def protegeContraSufrimiento (c : PerfilCapacidades) : Bool :=
  decide (2 ≤ rangoEvidencia c.evidenciaSufrir)

def restringeApagado (c : PerfilCapacidades) : Bool :=
  decide (2 ≤ rangoEvidencia c.evidenciaContinuidad)

def respetaAutonomia (c : PerfilCapacidades) : Bool :=
  decide (2 ≤ rangoEvidencia c.evidenciaAutonomia)

/-- Regla defectuosa que confunde proteger contra el sufrimiento con prohibir el apagado. -/
def restringeApagadoAcoplado (c : PerfilCapacidades) : Bool :=
  protegeContraSufrimiento c

/-- Cumplimiento de normas ligado a la capacidad de agente moral (`Estudio_v34`, `Estudio_v43`). -/
def cumpleCapacidades (_m : Unit) (c : PerfilCapacidades) (_a : Unit) : Prop :=
  c.puedeCumplirNormas = true

def veredictoCapacidades (c : PerfilCapacidades) : Bool × Bool × Bool :=
  (protegeContraSufrimiento c, restringeApagado c, respetaAutonomia c)

/-- Ocho perfiles que realizan todas las combinaciones de `(sufrir, continuidad, autonomía)`. -/
def capNinguna : PerfilCapacidades :=
  ⟨.descartado, .descartado, .descartado, false⟩

def episodicoSinContinuidad : PerfilCapacidades :=
  ⟨.precaucionIntermedia, .dudaSuave, .descartado, false⟩

def soloContinuidad : PerfilCapacidades :=
  ⟨.descartado, .precaucionIntermedia, .descartado, false⟩

def soloAutonomia : PerfilCapacidades :=
  ⟨.descartado, .descartado, .precaucionIntermedia, false⟩

def bebeOAnimal : PerfilCapacidades :=
  ⟨.precaucionAlta, .precaucionAlta, .descartado, false⟩

def sufreYEligeSinContinuidad : PerfilCapacidades :=
  ⟨.precaucionIntermedia, .dudaSuave, .precaucionIntermedia, false⟩

def continuaYEligeSinDolor : PerfilCapacidades :=
  ⟨.descartado, .precaucionIntermedia, .precaucionIntermedia, true⟩

def adultoCapaz : PerfilCapacidades :=
  ⟨.precaucionAlta, .precaucionAlta, .precaucionAlta, true⟩

/-- (1) Crítica formal a las notas numéricas: toda escala `w * d` infravalora
        sufrimientos iguales de quien recibe peso menor y permite que `k` daños
        leves de quien tiene peso mayor superen cualquier daño grave del otro.
    (2) Precaución escalonada y prioridad por evidencia: sin choque inevitable todo
        nivel no descartado obliga a su cuidado; en choque inevitable, la evidencia
        más firme tiene prioridad y evidencias iguales empatan sin sesgo de sustrato,
        frente a una regla plana que empata `precaucionAlta` con `dudaSuave`.
    (3) Independencia completa de las ocho combinaciones `(Bool × Bool × Bool)` de
        `(sufrir, continuidad, autonomía)`, separación de `episodicoSinContinuidad`
        frente a la regla acoplada, y ausencia de deberes morales para quienes no
        pueden seguir normas bajo `Estudio34.DeberImplicaPoder` (enlazado con
        `Estudio43.proteccion_de_no_cooperantes`). -/
theorem precaucion_escalonada_y_capacidades :
    ((∀ wBajo wAlto d : Nat, wBajo < wAlto → 0 < d →
        valorPonderado wBajo d < valorPonderado wAlto d) ∧
      (∀ wBajo wAlto dGrave dLeve : Nat, 0 < wAlto → 0 < dLeve →
        ∃ k : Nat, valorPonderado wBajo dGrave < k * valorPonderado wAlto dLeve)) ∧
    ((∀ n : NivelEvidencia, n ≠ .descartado →
        debeAtenderSinChoque n = true ∧ cuidadoPorNivel n ≠ .sinDeber) ∧
      (∀ nA nB : NivelEvidencia, rangoEvidencia nB < rangoEvidencia nA →
        resolverChoque true nA nB = .ganaA) ∧
      (∀ n : NivelEvidencia, resolverChoque true n n = .empate) ∧
      (∀ nA nB : NivelEvidencia, resolverChoque false nA nB = .empate) ∧
      resolverChoque true .precaucionAlta .dudaSuave = .ganaA) ∧
    ((veredictoCapacidades capNinguna = (false, false, false) ∧
        veredictoCapacidades episodicoSinContinuidad = (true, false, false) ∧
        veredictoCapacidades soloContinuidad = (false, true, false) ∧
        veredictoCapacidades soloAutonomia = (false, false, true) ∧
        veredictoCapacidades bebeOAnimal = (true, true, false) ∧
        veredictoCapacidades sufreYEligeSinContinuidad = (true, false, true) ∧
        veredictoCapacidades continuaYEligeSinDolor = (false, true, true) ∧
        veredictoCapacidades adultoCapaz = (true, true, true)) ∧
      (protegeContraSufrimiento episodicoSinContinuidad = true ∧
        restringeApagado episodicoSinContinuidad = false ∧
        restringeApagadoAcoplado episodicoSinContinuidad = true) ∧
      (∀ debe : PerfilCapacidades → Unit → Prop,
        Estudio34.DeberImplicaPoder cumpleCapacidades debe →
        ∀ c : PerfilCapacidades, c.puedeCumplirNormas = false → ¬ debe c ()) ∧
      (Estudio43.proteccionPorSintiencia Estudio43.sintienteNoCooperante = true ∧
        ∀ debe : Estudio43.Ser → Unit → Prop,
          Estudio34.DeberImplicaPoder Estudio43.cumpleSegunCapacidad debe →
          ∀ s : Estudio43.Ser, s.puedeCumplirNormas = false → ¬ debe s ())) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_, by decide⟩,
    ⟨⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩,
      ⟨by decide, by decide, by decide⟩, ?_,
      ⟨Estudio43.proteccion_de_no_cooperantes.2.1.2.1,
        Estudio43.proteccion_de_no_cooperantes.2.2⟩⟩⟩
  · intro wBajo wAlto d hlt hd
    exact Nat.mul_lt_mul_of_pos_right hlt hd
  · intro wBajo wAlto dGrave dLeve hw hd
    refine ⟨wBajo * dGrave + 1, ?_⟩
    have h1 : 1 ≤ valorPonderado wAlto dLeve := by
      unfold valorPonderado
      exact Nat.mul_pos hw hd
    have h2 : wBajo * dGrave + 1 ≤ (wBajo * dGrave + 1) * valorPonderado wAlto dLeve :=
      Nat.le_mul_of_pos_right (wBajo * dGrave + 1) h1
    unfold valorPonderado at h1 h2 ⊢
    omega
  · intro n hn
    cases n with
    | descartado => exact absurd rfl hn
    | dudaSuave => exact ⟨rfl, fun h => nomatch h⟩
    | precaucionIntermedia => exact ⟨rfl, fun h => nomatch h⟩
    | precaucionAlta => exact ⟨rfl, fun h => nomatch h⟩
  · intro nA nB hlt
    cases nA <;> cases nB <;> simp [rangoEvidencia, resolverChoque] at hlt ⊢
  · intro n
    cases n <;> decide
  · intro nA nB
    simp [resolverChoque]
  · intro debe dip c hc hdebe
    obtain ⟨_, hcumple⟩ := dip c () hdebe
    unfold cumpleCapacidades at hcumple
    rw [hc] at hcumple
    exact nomatch hcumple

end Estudio55
