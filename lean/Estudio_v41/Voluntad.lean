/-!
# Estudio v0.41 · Origen de los vínculos: aceptación, dependencia creada y pertenencia impuesta

Responde a la objeción voluntarista (Scheffler 1994; Jeske 2026) conectando con
la confianza y la dependencia de la v0.24 y los deberes aceptados de la v0.25:
1. Fundar deberes especiales en una mera etiqueta de grupo no elegida
   (`soloEtiqueta`, sin aceptación ni dependencia creada) impone obligaciones
   sin consentimiento ni vínculo causal (choca con N3).
2. El voluntarismo estricto (`soloAcuerdo`) evita las cargas impuestas por
   etiqueta, pero deja sin cubrir la **dependencia creada** por el propio acto
   del agente (como traer a un ser vulnerable al mundo o inducir confianza, v0.24).
3. El criterio fundado en **aceptación libre o dependencia creada**, acotado
   siempre por no dañar a terceros (N3), rechaza las lealtades impuestas por
   mera etiqueta, cubre tanto los pactos voluntarios como la dependencia creada,
   y bloquea cualquier «lealtad» que exija perjudicar a terceros inocentes.
-/

namespace Estudio41

/-- Perfil de origen de una supuesta obligación especial hacia un cercano. -/
structure PerfilVinculo where
  aceptado : Bool
  dependenciaCreada : Bool
  soloEtiqueta : Bool
  danaTerceros : Bool
  deriving DecidableEq, Repr

/-- Criterio 1: pertenencia impuesta por mera etiqueta grupal. -/
def porEtiqueta (p : PerfilVinculo) : Bool :=
  p.soloEtiqueta || p.aceptado || p.dependenciaCreada

/-- Criterio 2: voluntarismo estricto (sólo acuerdos expresos). -/
def soloAcuerdo (p : PerfilVinculo) : Bool :=
  p.aceptado && !p.danaTerceros

/-- Criterio 3: vínculo legítimo fundado en aceptación libre o dependencia
    creada, siempre subordinado a no dañar a terceros inocentes (N3). -/
def vinculoLegitimo (p : PerfilVinculo) : Bool :=
  (p.aceptado || p.dependenciaCreada) && !p.danaTerceros

/-- Casos testigo:
    - `lealtadImpuesta`: mera etiqueta sin aceptación ni dependencia.
    - `dependenciaSinContrato`: dependencia creada por el agente sin acuerdo previo.
    - `amistadAceptada`: vínculo libremente aceptado sin dañar a terceros.
    - `complicidadDanina`: vínculo aceptado que exige dañar a un tercero inocente. -/
def lealtadImpuesta : PerfilVinculo := ⟨false, false, true, false⟩
def dependenciaSinContrato : PerfilVinculo := ⟨false, true, false, false⟩
def amistadAceptada : PerfilVinculo := ⟨true, false, false, false⟩
def complicidadDanina : PerfilVinculo := ⟨true, false, false, true⟩

/-- (1) `porEtiqueta` impone deberes por mera etiqueta sin consentimiento ni
        dependencia creada, y además avala complicidades dañinas con terceros.
    (2) `soloAcuerdo` rechaza la etiqueta impuesta, pero deja desprotegida la
        dependencia creada sin contrato previo.
    (3) `vinculoLegitimo` rechaza toda obligación nacida sólo de etiqueta
        impuesta, cubre tanto la amistad aceptada como la dependencia creada,
        y nunca valida un vínculo que exija dañar a terceros inocentes. -/
theorem origen_de_los_vinculos :
    (porEtiqueta lealtadImpuesta = true ∧
      porEtiqueta complicidadDanina = true) ∧
    (soloAcuerdo lealtadImpuesta = false ∧
      soloAcuerdo dependenciaSinContrato = false) ∧
    (vinculoLegitimo lealtadImpuesta = false ∧
      vinculoLegitimo amistadAceptada = true ∧
      vinculoLegitimo dependenciaSinContrato = true ∧
      ∀ p : PerfilVinculo, p.danaTerceros = true → vinculoLegitimo p = false) ∧
    (∀ p : PerfilVinculo,
      p.aceptado = false → p.dependenciaCreada = false → vinculoLegitimo p = false) := by
  refine ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl, rfl, ?_⟩, ?_⟩
  · intro p hd
    unfold vinculoLegitimo
    rw [hd]
    cases p.aceptado <;> cases p.dependenciaCreada <;> rfl
  · intro p ha hdep
    unfold vinculoLegitimo
    rw [ha, hdep]
    rfl

end Estudio41
