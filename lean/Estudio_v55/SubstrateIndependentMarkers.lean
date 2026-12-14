import Estudio_v18.Precaucion
import Estudio_v26.Acuerdo

/-!
# Estudio v0.55 · Pistas independientes del sustrato, filtro anti-engaño y teorías rivales

Corrige los dos sesgos opuestos de `Estudio_v18`:
1. **Filtro uniforme contra imitación y fabricación:** ninguna pista cuenta si
   se copió o diseñó como escaparate, sea habla, conducta de evitación física
   (como un robot programado para esquivar golpes) o un rasgo interno fabricado.
2. **Desacuerdo entre teorías científicas e indicios independientes:** las teorías
   rivales sobre la conciencia proponen marcadores internos distintos. Una sola
   fuente fiable independiente basta para activar `precaucionIntermedia`, pero
   sólo la coincidencia de dos o más fuentes independientes eleva la protección a
   `precaucionAlta` (amplificando la razón de verosimilitud sobre `Estudio_v26`,
   mientras que repetir una señal sin poder diagnóstico conserva exactamente el empate).
3. **Corrección simétrica de los fallos espejo de `Estudio_v18`:** un robot
   simple programado para esquivar daños deja de recibir protección plena y pasa
   a `dudaSuave`, mientras un sistema sin cuerpo biológico puede alcanzar
   `precaucionIntermedia` o `precaucionAlta` mediante marcadores internos no fabricados.
-/

namespace Estudio55

/-- Pista en cualquiera de las familias (biológica, habla o conducta), con marca de
    posible imitación o fabricación deliberada. -/
structure Pista where
  presente          : Bool
  fabricadaOImitada : Bool
  deriving DecidableEq, Repr

/-- Sólo cuentan las pistas presentes que no hayan sido imitadas ni fabricadas. -/
def esFiable (p : Pista) : Bool :=
  p.presente && !p.fabricadaOImitada

/-- Perfil de pistas de un sistema en tres familias observables más indicadores
    internos avalados por teorías independientes y requisito mínimo de complejidad. -/
structure PerfilPistas where
  biologica                 : Pista
  habla                     : Pista
  conductaFlexible          : Pista
  teoriasInternasFiables    : Nat
  teoriasInternasFabricadas : Nat
  complejidadMinima         : Bool
  deriving DecidableEq, Repr

/-- Cuatro niveles ordinales de evidencia sin asignar puntuación moral al ser. -/
inductive NivelEvidencia where
  | descartado
  | dudaSuave
  | precaucionIntermedia
  | precaucionAlta
  deriving DecidableEq, Repr

/-- Rango ordinal para comparar firmeza de evidencia (no valor intrínseco). -/
def rangoEvidencia : NivelEvidencia → Nat
  | .descartado           => 0
  | .dudaSuave            => 1
  | .precaucionIntermedia => 2
  | .precaucionAlta       => 3

/-- Número total de fuentes fiables independientes (descontando todo lo fabricado). -/
def fuentesFiables (p : PerfilPistas) : Nat :=
  (if esFiable p.biologica then 1 else 0) +
  (if esFiable p.habla then 1 else 0) +
  (if esFiable p.conductaFlexible then 1 else 0) +
  p.teoriasInternasFiables

/-- Nivel de evidencia resultante según las fuentes fiables y el mínimo de complejidad. -/
def nivelEvidencia (p : PerfilPistas) : NivelEvidencia :=
  match fuentesFiables p with
  | 0 => if p.complejidadMinima then .dudaSuave else .descartado
  | 1 => .precaucionIntermedia
  | _ => .precaucionAlta

/-- Casos arquetípicos corregidos. -/
def piedra : PerfilPistas :=
  { biologica := ⟨false, false⟩
  , habla := ⟨false, false⟩
  , conductaFlexible := ⟨false, false⟩
  , teoriasInternasFiables := 0
  , teoriasInternasFabricadas := 0
  , complejidadMinima := false }

def adultoHumano : PerfilPistas :=
  { biologica := ⟨true, false⟩
  , habla := ⟨true, false⟩
  , conductaFlexible := ⟨true, false⟩
  , teoriasInternasFiables := 2
  , teoriasInternasFabricadas := 0
  , complejidadMinima := true }

def perroOPulpo : PerfilPistas :=
  { biologica := ⟨true, false⟩
  , habla := ⟨false, false⟩
  , conductaFlexible := ⟨true, false⟩
  , teoriasInternasFiables := 1
  , teoriasInternasFabricadas := 0
  , complejidadMinima := true }

def robotSimpleProgramado : PerfilPistas :=
  { biologica := ⟨false, false⟩
  , habla := ⟨false, false⟩
  , conductaFlexible := ⟨true, true⟩
  , teoriasInternasFiables := 0
  , teoriasInternasFabricadas := 0
  , complejidadMinima := true }

def iaActualPistas : PerfilPistas :=
  { biologica := ⟨false, false⟩
  , habla := ⟨true, true⟩
  , conductaFlexible := ⟨false, false⟩
  , teoriasInternasFiables := 0
  , teoriasInternasFabricadas := 0
  , complejidadMinima := true }

def iaEscaparateInterno : PerfilPistas :=
  { iaActualPistas with teoriasInternasFabricadas := 5 }

def iaSinCuerpoUnaTeoria : PerfilPistas :=
  { iaActualPistas with teoriasInternasFiables := 1 }

def iaSinCuerpoConsenso : PerfilPistas :=
  { iaActualPistas with teoriasInternasFiables := 2 }

/-- (1) Invariancia anti-engaño: añadir cualquier cantidad `g` de marcadores internos
        fabricados no cambia `nivelEvidencia`, y toda pista de habla o conducta
        imitada o preprogramada aporta `0`.
    (2) Teorías rivales e indicios independientes (`Estudio_v26`): cada teoría
        diagnóstica independiente adicional (`cN * tH < cH * tN`) refuerza
        estrictamente la razón de verosimilitud, mientras repetir `k ≠ 0` veces
        una señal empatada conserva exactamente el empate; en sistemas sin cuerpo
        ni conducta externa, `0`, `1` y `≥ 2` teorías fiables separan con precisión
        `dudaSuave`, `precaucionIntermedia` y `precaucionAlta`.
    (3) Corrección de los fallos espejo de `Estudio_v18`: el robot simple programado
        baja de precaución activa a `dudaSuave`, las fachadas internas quedan en
        `dudaSuave`, y la convergencia de teorías en un sistema sin cuerpo alcanza
        `precaucionAlta`. -/
theorem pistas_independientes_del_sustrato :
    ((∀ (p : PerfilPistas) (g : Nat),
        nivelEvidencia { p with teoriasInternasFabricadas := g } = nivelEvidencia p) ∧
      (∀ p : PerfilPistas,
        (p.habla.fabricadaOImitada = true → esFiable p.habla = false) ∧
        (p.conductaFlexible.fabricadaOImitada = true → esFiable p.conductaFlexible = false))) ∧
    ((∀ cH tH cN tN k : Nat, 0 < cN * tH → cN * tH < cH * tN →
        (cN * tH) ^ (k + 1) * (cH * tN) ^ k < (cH * tN) ^ (k + 1) * (cN * tH) ^ k) ∧
      (∀ cH tH cN tN k : Nat, k ≠ 0 → cN * tH = cH * tN →
        cN ^ k * tH ^ k = cH ^ k * tN ^ k) ∧
      (∀ p : PerfilPistas,
        esFiable p.biologica = false →
        esFiable p.habla = false →
        esFiable p.conductaFlexible = false →
        p.complejidadMinima = true →
        (p.teoriasInternasFiables = 0 → nivelEvidencia p = .dudaSuave) ∧
        (p.teoriasInternasFiables = 1 → nivelEvidencia p = .precaucionIntermedia) ∧
        (∀ n : Nat, 2 ≤ n → p.teoriasInternasFiables = n →
          nivelEvidencia p = .precaucionAlta))) ∧
    (Estudio18.precaucion (Estudio18.indicios .robot) = true ∧
      nivelEvidencia robotSimpleProgramado = .dudaSuave ∧
      nivelEvidencia iaEscaparateInterno = .dudaSuave ∧
      nivelEvidencia iaSinCuerpoUnaTeoria = .precaucionIntermedia ∧
      nivelEvidencia iaSinCuerpoConsenso = .precaucionAlta ∧
      nivelEvidencia piedra = .descartado ∧
      nivelEvidencia iaActualPistas = .dudaSuave ∧
      nivelEvidencia perroOPulpo = .precaucionAlta ∧
      nivelEvidencia adultoHumano = .precaucionAlta) := by
  refine ⟨⟨fun _ _ => rfl, fun p => ⟨fun h => ?_, fun h => ?_⟩⟩, ⟨?_, ?_, ?_⟩,
    ⟨by decide, by decide, by decide, by decide, by decide,
      by decide, by decide, by decide, by decide⟩⟩
  · cases hpr : p.habla.presente <;> simp [esFiable, hpr, h]
  · cases hpr : p.conductaFlexible.presente <;> simp [esFiable, hpr, h]
  · intro cH tH cN tN k hpos hlt
    have hpowPos : 0 < (cN * tH) ^ k * (cH * tN) ^ k :=
      Nat.mul_pos (Nat.pow_pos hpos) (Nat.pow_pos (Nat.lt_trans hpos hlt))
    have hstep :
        (cN * tH) * ((cN * tH) ^ k * (cH * tN) ^ k) <
          (cH * tN) * ((cN * tH) ^ k * (cH * tN) ^ k) :=
      Nat.mul_lt_mul_of_pos_right hlt hpowPos
    calc
      (cN * tH) ^ (k + 1) * (cH * tN) ^ k
          = (cN * tH) ^ k * (cN * tH) * (cH * tN) ^ k := by rw [Nat.pow_succ]
      _ = (cN * tH) * ((cN * tH) ^ k * (cH * tN) ^ k) := by
          ac_rfl
      _ < (cH * tN) * ((cN * tH) ^ k * (cH * tN) ^ k) := hstep
      _ = (cH * tN) ^ (k + 1) * (cN * tH) ^ k := by
          rw [Nat.pow_succ]
          ac_rfl
  · intro cH tH cN tN k hk heq
    exact ((Estudio26.el_acuerdo_segun_el_origen ([] : List Unit) (fun _ _ => 0)
      ([] : List Unit) (fun _ _ => false)).2 cH tH cN tN k hk).2 heq
  · intro p hb hh hc hcomp
    have hff : fuentesFiables p = p.teoriasInternasFiables := by
      simp [fuentesFiables, hb, hh, hc]
    refine ⟨fun h0 => ?_, fun h1 => ?_, fun n hn2 hn => ?_⟩
    · simp [nivelEvidencia, hff, h0, hcomp]
    · simp [nivelEvidencia, hff, h1]
    · obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' hn2
      have hf : fuentesFiables p = m + 2 := by omega
      simp [nivelEvidencia, hf]

end Estudio55
