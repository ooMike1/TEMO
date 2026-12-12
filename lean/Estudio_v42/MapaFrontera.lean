import Estudio_v42.Tensiones

/-!
# Estudio v0.42 · Mapa formal de las tres zonas (objetiva, solapamiento y subjetiva)

Formaliza directamente la tesis central de la investigación sobre qué pertenece
a cada zona dentro del universo de sociedades coherentes `CumpleMarco s`:
1. **Zona objetiva:** propiedades que se cumplen en **toda** sociedad Estudio
   válida (`∀ s, CumpleMarco s → ...`), incluidas la exigencia de transparencia
   y revocación ciudadana (`s.transparente = true ∧ s.revocable = true`), la
   separación culpa/reparación, el veto a dañar terceros (N3) y el veto al
   nepotismo en cargos comunes.
2. **Zona de solapamiento:** cuestiones que quedan fijadas con precisión una vez
   elegidos el umbral o el acuerdo de la sociedad, pero admiten decisiones
   opuestas entre dos sociedades Estudio igualmente válidas.
3. **Zona subjetiva:** elecciones personales en esfera privada sin daño a
   terceros, donde tanto una opción como su contraria son simultáneamente
   admisibles dentro de la **misma** sociedad.
-/

namespace Estudio42

/-- Elección privada libre sin daño a terceros: elegir `true` (dedicar el propio
    tiempo al proyecto o amistad A) o `false` (dedicarlo al proyecto B). -/
def opcionPrivada (eligeA : Bool) : Estudio41.CasoSeleccion :=
  { esfera := .privada, mCercano := 2, mAjeno := 2, eligeCercano := eligeA }

/-- Separación formal exacta de las tres zonas de la moral en el estudio:
    1. Zona objetiva (invariante en toda sociedad válida `s` con `CumpleMarco s`):
       - `s.transparente = true ∧ s.revocable = true` (deducido de cerrar la colusión),
       - no existe medida única que una control y daño efectivo,
       - ningún acto que dañe a terceros pasa N3 y el nepotismo viola el cargo común.
    2. Zona de solapamiento (plural entre sociedades válidas, fija dentro de cada una):
       existen dos sociedades válidas que deciden de forma opuesta en `casoIntermedio`.
    3. Zona subjetiva (libertad dentro de una misma sociedad válida):
       en `sociedadBase`, tanto `opcionPrivada true` como `opcionPrivada false`
       respetan la esfera privada sin nepotismo ni daño a terceros. -/
theorem mapa_de_las_tres_zonas :
    (∀ s : SociedadModelo, CumpleMarco s →
      s.transparente = true ∧
      s.revocable = true ∧
      (¬ ∃ j, Estudio38.DependeDeControl j ∧ Estudio38.MideDanoEfectivo j) ∧
      ¬ Estudio41.AdmisibleN3 ⟨100, 1⟩ ∧
      ¬ Estudio41.RespetaEsfera ⟨.comun, 1, 4, true⟩) ∧
    ((∃ s1 : SociedadModelo, CumpleMarco s1 ∧
        Estudio41.parcialidadAcotada s1.umbralUrgencia casoIntermedio = true) ∧
      (∃ s2 : SociedadModelo, CumpleMarco s2 ∧
        Estudio41.parcialidadAcotada s2.umbralUrgencia casoIntermedio = false)) ∧
    (CumpleMarco sociedadBase ∧
      Estudio41.RespetaEsfera (opcionPrivada true) ∧
      Estudio41.RespetaEsfera (opcionPrivada false) ∧
      ¬ Estudio41.HayNepotismo (opcionPrivada true) ∧
      ¬ Estudio41.HayNepotismo (opcionPrivada false) ∧
      Estudio41.AdmisibleN3 ⟨2, 0⟩) := by
  refine ⟨?_, ?_, ?_⟩
  · intro s hs
    have hsub := hs.2.2.1.1
    have ht : s.transparente = true := by
      cases hst : s.transparente
      · exfalso
        have hfalse : (s.transparente && s.revocable) = false := by rw [hst]; rfl
        exact (Estudio40.reciprocidad_en_subsidiariedad.2.1 s.transparente s.revocable hfalse).1 hsub
      · rfl
    have hr : s.revocable = true := by
      cases hsr : s.revocable
      · exfalso
        have hfalse : (s.transparente && s.revocable) = false := by rw [ht, hsr]; rfl
        exact (Estudio40.reciprocidad_en_subsidiariedad.2.1 s.transparente s.revocable hfalse).1 hsub
      · rfl
    exact ⟨ht, hr, Estudio38.culpa_y_reparacion.1,
           Estudio41.limites_frente_a_terceros.1.2.2.2,
           (Estudio41.esfera_privada_y_nepotismo.2.1 1 4 (by decide)).2⟩
  · exact ⟨⟨sociedadBase, pluralidad_y_fronteras.2.1.1, pluralidad_y_fronteras.2.1.2.2.2.1⟩,
           ⟨sociedadAlternativa, pluralidad_y_fronteras.2.1.2.1, pluralidad_y_fronteras.2.1.2.2.2.2⟩⟩
  · exact ⟨consistencia_unificada.1, trivial, trivial,
           fun ⟨h, _⟩ => (nomatch h), fun ⟨h, _⟩ => (nomatch h), rfl⟩

end Estudio42
