import TEMO_v42.Tensiones

/-!
# TEMO v0.42 · Mapa formal de las tres zonas (objetiva, solapamiento y subjetiva)

Formaliza directamente la tesis central de la investigación sobre qué pertenece
a cada zona dentro del universo de sociedades coherentes `CumpleTEMO s`:
1. **Zona objetiva:** propiedades que se cumplen en **toda** sociedad TEMO
   válida (`∀ s, CumpleTEMO s → ...`), incluidas la exigencia de transparencia
   y revocación ciudadana (`s.transparente = true ∧ s.revocable = true`), la
   separación culpa/reparación, el veto a dañar terceros (N3) y el veto al
   nepotismo en cargos comunes.
2. **Zona de solapamiento:** cuestiones que quedan fijadas con precisión una vez
   elegidos el umbral o el acuerdo de la sociedad, pero admiten decisiones
   opuestas entre dos sociedades TEMO igualmente válidas.
3. **Zona subjetiva:** elecciones personales en esfera privada sin daño a
   terceros, donde tanto una opción como su contraria son simultáneamente
   admisibles dentro de la **misma** sociedad.
-/

namespace TEMO42

/-- Elección privada libre sin daño a terceros: elegir `true` (dedicar el propio
    tiempo al proyecto o amistad A) o `false` (dedicarlo al proyecto B). -/
def opcionPrivada (eligeA : Bool) : TEMO41.CasoSeleccion :=
  { esfera := .privada, mCercano := 2, mAjeno := 2, eligeCercano := eligeA }

/-- Separación formal exacta de las tres zonas de la moral en la TEMO:
    1. Zona objetiva (invariante en toda sociedad válida `s` con `CumpleTEMO s`):
       - `s.transparente = true ∧ s.revocable = true` (deducido de cerrar la colusión),
       - no existe medida única que una control y daño efectivo,
       - ningún acto que dañe a terceros pasa N3 y el nepotismo viola el cargo común.
    2. Zona de solapamiento (plural entre sociedades válidas, fija dentro de cada una):
       existen dos sociedades válidas que deciden de forma opuesta en `casoIntermedio`.
    3. Zona subjetiva (libertad dentro de una misma sociedad válida):
       en `sociedadBase`, tanto `opcionPrivada true` como `opcionPrivada false`
       respetan la esfera privada sin nepotismo ni daño a terceros. -/
theorem mapa_de_las_tres_zonas :
    (∀ s : SociedadTEMO, CumpleTEMO s →
      s.transparente = true ∧
      s.revocable = true ∧
      (¬ ∃ j, TEMO38.DependeDeControl j ∧ TEMO38.MideDanoEfectivo j) ∧
      ¬ TEMO41.AdmisibleN3 ⟨100, 1⟩ ∧
      ¬ TEMO41.RespetaEsfera ⟨.comun, 1, 4, true⟩) ∧
    ((∃ s1 : SociedadTEMO, CumpleTEMO s1 ∧
        TEMO41.parcialidadAcotada s1.umbralUrgencia casoIntermedio = true) ∧
      (∃ s2 : SociedadTEMO, CumpleTEMO s2 ∧
        TEMO41.parcialidadAcotada s2.umbralUrgencia casoIntermedio = false)) ∧
    (CumpleTEMO sociedadBase ∧
      TEMO41.RespetaEsfera (opcionPrivada true) ∧
      TEMO41.RespetaEsfera (opcionPrivada false) ∧
      ¬ TEMO41.HayNepotismo (opcionPrivada true) ∧
      ¬ TEMO41.HayNepotismo (opcionPrivada false) ∧
      TEMO41.AdmisibleN3 ⟨2, 0⟩) := by
  refine ⟨?_, ?_, ?_⟩
  · intro s hs
    have hsub := hs.2.2.1.1
    have ht : s.transparente = true := by
      cases hst : s.transparente
      · exfalso
        have hfalse : (s.transparente && s.revocable) = false := by rw [hst]; rfl
        exact (TEMO40.reciprocidad_en_subsidiariedad.2.1 s.transparente s.revocable hfalse).1 hsub
      · rfl
    have hr : s.revocable = true := by
      cases hsr : s.revocable
      · exfalso
        have hfalse : (s.transparente && s.revocable) = false := by rw [ht, hsr]; rfl
        exact (TEMO40.reciprocidad_en_subsidiariedad.2.1 s.transparente s.revocable hfalse).1 hsub
      · rfl
    exact ⟨ht, hr, TEMO38.culpa_y_reparacion.1,
           TEMO41.limites_frente_a_terceros.1.2.2.2,
           (TEMO41.esfera_privada_y_nepotismo.2.1 1 4 (by decide)).2⟩
  · exact ⟨⟨sociedadBase, pluralidad_y_fronteras.2.1.1, pluralidad_y_fronteras.2.1.2.2.2.1⟩,
           ⟨sociedadAlternativa, pluralidad_y_fronteras.2.1.2.1, pluralidad_y_fronteras.2.1.2.2.2.2⟩⟩
  · exact ⟨consistencia_unificada.1, trivial, trivial,
           fun ⟨h, _⟩ => (nomatch h), fun ⟨h, _⟩ => (nomatch h), rfl⟩

end TEMO42
