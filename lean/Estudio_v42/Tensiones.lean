import Estudio_v42.Mundo

/-!
# Estudio v0.42 · Pluralismo razonable y límites que permanecen

Demuestra que la consistencia conjunta del estudio no convierte la teoría en una
receta rígida única:
1. La moral vacía sigue cumpliendo todo el núcleo lógico (v0.34), marcando la
   brecha irreductible entre lógica pura y propuestas sustantivas.
2. Existen al menos dos sociedades Estudio **genuinamente distintas**
   (`sociedadBase` y `sociedadAlternativa`) que cumplen a la vez `CumpleMarco`
   pero discrepan legítimamente en su umbral de urgencia, su cuota de fondo y
   su presupuesto de vigilancia (pluralismo razonable, Rawls 1993).
3. En empates estrictamente simétricos, el núcleo anónimo sigue absteniéndose y
   prohibiendo forzar (v0.34).
-/

namespace Estudio42

/-- Segunda sociedad Estudio válida, con parámetros distintos en la zona de
    solapamiento: cuota `3` (beneficio `4`), sanción recíproca `6`, coste de
    control `3` y umbral de urgencia más exigente (`3`). -/
def sociedadAlternativa : SociedadModelo :=
  { tiempos := tiemposNoEmpate
  , cuotaFondo := 3
  , beneficioActividad := 4
  , transparente := true
  , revocable := true
  , sancionReciproca := 6
  , capasControl := 1
  , costeCapa := 3
  , umbralUrgencia := 3 }

/-- Escenario intermedio de ayuda (v0.41): cercano a salvo (`nivelC = 5`),
    desconocido con necesidad moderada (`nivelA = 2`). -/
def casoIntermedio : Estudio41.EscenarioAyuda := ⟨5, 2, 2, 3⟩

/-- Perfil de empate simétrico en el puente estrecho (v0.34). -/
def empateSimetrico : Bool → Nat := fun _ => 1

/-- (1) Brecha núcleo/propuesta: la moral vacía cumple todo el núcleo lógico
        (v0.34), mientras `sociedadBase` incluye deberes efectivos no vacíos.
    (2) Pluralismo razonable: tanto `sociedadBase` como `sociedadAlternativa`
        cumplen íntegramente `CumpleMarco`, difieren en sus parámetros y deciden
        al revés en `casoIntermedio` (`true` frente a `false`) sin contradecir
        ningún principio objetivo.
    (3) Persistencia de empates simétricos: ante `empateSimetrico`, la regla
        anónima del núcleo se abstiene de mandar y prohíbe forzar. -/
theorem pluralidad_y_fronteras :
    ((Estudio33.Coherente (@Estudio34.moralVacia Bool Bool) (!·) ∧
        Estudio34.Composible Estudio34.cumplePuente (@Estudio34.moralVacia Bool Bool)) ∧
      Estudio34.reglaPuente sociedadBase.tiempos true true) ∧
    (CumpleMarco sociedadBase ∧
      CumpleMarco sociedadAlternativa ∧
      sociedadBase.umbralUrgencia ≠ sociedadAlternativa.umbralUrgencia ∧
      Estudio41.parcialidadAcotada sociedadBase.umbralUrgencia casoIntermedio = true ∧
      Estudio41.parcialidadAcotada sociedadAlternativa.umbralUrgencia casoIntermedio = false) ∧
    (¬ Estudio34.reglaPuente empateSimetrico true true ∧
      ¬ Estudio34.reglaPuente empateSimetrico false true ∧
      Estudio34.noForzarPuente empateSimetrico true false true ∧
      Estudio34.noForzarPuente empateSimetrico false true true) := by
  have halt : CumpleMarco sociedadAlternativa := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact consistencia_unificada.1.1
    · exact consistencia_unificada.1.2.1
    · exact consistencia_unificada.1.2.2.1
    · exact consistencia_unificada.1.2.2.2.1
    · exact ⟨⟨by decide, by decide, by decide⟩,
             (Estudio39.quien_responde_por_el_dano.2.2.1 3).1,
             (Estudio39.quien_responde_por_el_dano.2.2.1 3).2,
             Estudio39.limite_del_fondo_ante_imprudencia.2.2.1,
             (Estudio39.respaldo_sin_perdon.2.2.1 10 4 (by decide)).1⟩
    · exact ⟨(Estudio40.jerarquia_exige_reciprocidad.2.2 0).1,
             (Estudio40.jerarquia_exige_reciprocidad.2.2 0).2,
             (Estudio40.nadie_juez_en_propia_causa.2.1 3 6 (by decide)).1,
             (Estudio40.nadie_juez_en_propia_causa.2.1 3 6 (by decide)).2,
             Estudio40.contrapesos_y_colusion.2.2.2.2,
             Estudio40.reciprocidad_en_subsidiariedad.2.2.1 10 3 (by decide)⟩
    · exact ⟨(Estudio41.esfera_privada_y_nepotismo.2.2.1.2.2 1 4).1,
             (Estudio41.esfera_privada_y_nepotismo.2.2.1.2.2 1 4).2,
             Estudio41.limites_frente_a_terceros.1.2.2.2,
             rfl,
             rfl,
             Estudio41.origen_de_los_vinculos.2.2.1.2.1,
             Estudio41.origen_de_los_vinculos.2.2.1.1⟩
  have hvacia := Estudio34.limites_del_nucleo_ampliado.1 Estudio34.cumplePuente (!·) ⟨.nadie, trivial⟩
  refine ⟨⟨⟨hvacia.1, hvacia.2.2.2.1⟩, Or.inl ⟨by decide, rfl⟩⟩,
    ⟨consistencia_unificada.1, halt, by decide, rfl, rfl⟩,
    ⟨Estudio34.limites_del_nucleo_ampliado.2.2.2.2.2.1,
     Estudio34.limites_del_nucleo_ampliado.2.2.2.2.2.2.1,
     Estudio34.limites_del_nucleo_ampliado.2.2.2.2.2.2.2.1,
     Estudio34.limites_del_nucleo_ampliado.2.2.2.2.2.2.2.2⟩⟩

end Estudio42
