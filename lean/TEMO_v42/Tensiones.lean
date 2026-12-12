import TEMO_v42.Mundo

/-!
# TEMO v0.42 · Pluralismo razonable y límites que permanecen

Demuestra que la consistencia conjunta de la TEMO no convierte la teoría en una
receta rígida única:
1. La moral vacía sigue cumpliendo todo el núcleo lógico (v0.34), marcando la
   brecha irreductible entre lógica pura y propuestas sustantivas.
2. Existen al menos dos sociedades TEMO **genuinamente distintas**
   (`sociedadBase` y `sociedadAlternativa`) que cumplen a la vez `CumpleTEMO`
   pero discrepan legítimamente en su umbral de urgencia, su cuota de fondo y
   su presupuesto de vigilancia (pluralismo razonable, Rawls 1993).
3. En empates estrictamente simétricos, el núcleo anónimo sigue absteniéndose y
   prohibiendo forzar (v0.34).
-/

namespace TEMO42

/-- Segunda sociedad TEMO válida, con parámetros distintos en la zona de
    solapamiento: cuota `3` (beneficio `4`), sanción recíproca `6`, coste de
    control `3` y umbral de urgencia más exigente (`3`). -/
def sociedadAlternativa : SociedadTEMO :=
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
def casoIntermedio : TEMO41.EscenarioAyuda := ⟨5, 2, 2, 3⟩

/-- Perfil de empate simétrico en el puente estrecho (v0.34). -/
def empateSimetrico : Bool → Nat := fun _ => 1

/-- (1) Brecha núcleo/propuesta: la moral vacía cumple todo el núcleo lógico
        (v0.34), mientras `sociedadBase` incluye deberes efectivos no vacíos.
    (2) Pluralismo razonable: tanto `sociedadBase` como `sociedadAlternativa`
        cumplen íntegramente `CumpleTEMO`, difieren en sus parámetros y deciden
        al revés en `casoIntermedio` (`true` frente a `false`) sin contradecir
        ningún principio objetivo.
    (3) Persistencia de empates simétricos: ante `empateSimetrico`, la regla
        anónima del núcleo se abstiene de mandar y prohíbe forzar. -/
theorem pluralidad_y_fronteras :
    ((TEMO33.Coherente (@TEMO34.moralVacia Bool Bool) (!·) ∧
        TEMO34.Composible TEMO34.cumplePuente (@TEMO34.moralVacia Bool Bool)) ∧
      TEMO34.reglaPuente sociedadBase.tiempos true true) ∧
    (CumpleTEMO sociedadBase ∧
      CumpleTEMO sociedadAlternativa ∧
      sociedadBase.umbralUrgencia ≠ sociedadAlternativa.umbralUrgencia ∧
      TEMO41.parcialidadAcotada sociedadBase.umbralUrgencia casoIntermedio = true ∧
      TEMO41.parcialidadAcotada sociedadAlternativa.umbralUrgencia casoIntermedio = false) ∧
    (¬ TEMO34.reglaPuente empateSimetrico true true ∧
      ¬ TEMO34.reglaPuente empateSimetrico false true ∧
      TEMO34.noForzarPuente empateSimetrico true false true ∧
      TEMO34.noForzarPuente empateSimetrico false true true) := by
  have halt : CumpleTEMO sociedadAlternativa := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact consistencia_unificada.1.1
    · exact consistencia_unificada.1.2.1
    · exact consistencia_unificada.1.2.2.1
    · exact consistencia_unificada.1.2.2.2.1
    · exact ⟨⟨by decide, by decide, by decide⟩,
             (TEMO39.quien_responde_por_el_dano.2.2.1 3).1,
             (TEMO39.quien_responde_por_el_dano.2.2.1 3).2,
             TEMO39.limite_del_fondo_ante_imprudencia.2.2.1,
             (TEMO39.respaldo_sin_perdon.2.2.1 10 4 (by decide)).1⟩
    · exact ⟨(TEMO40.jerarquia_exige_reciprocidad.2.2 0).1,
             (TEMO40.jerarquia_exige_reciprocidad.2.2 0).2,
             (TEMO40.nadie_juez_en_propia_causa.2.1 3 6 (by decide)).1,
             (TEMO40.nadie_juez_en_propia_causa.2.1 3 6 (by decide)).2,
             TEMO40.contrapesos_y_colusion.2.2.2.2,
             TEMO40.reciprocidad_en_subsidiariedad.2.2.1 10 3 (by decide)⟩
    · exact ⟨(TEMO41.esfera_privada_y_nepotismo.2.2.1.2.2 1 4).1,
             (TEMO41.esfera_privada_y_nepotismo.2.2.1.2.2 1 4).2,
             TEMO41.limites_frente_a_terceros.1.2.2.2,
             rfl,
             rfl,
             TEMO41.origen_de_los_vinculos.2.2.1.2.1,
             TEMO41.origen_de_los_vinculos.2.2.1.1⟩
  have hvacia := TEMO34.limites_del_nucleo_ampliado.1 TEMO34.cumplePuente (!·) ⟨.nadie, trivial⟩
  refine ⟨⟨⟨hvacia.1, hvacia.2.2.2.1⟩, Or.inl ⟨by decide, rfl⟩⟩,
    ⟨consistencia_unificada.1, halt, by decide, rfl, rfl⟩,
    ⟨TEMO34.limites_del_nucleo_ampliado.2.2.2.2.2.1,
     TEMO34.limites_del_nucleo_ampliado.2.2.2.2.2.2.1,
     TEMO34.limites_del_nucleo_ampliado.2.2.2.2.2.2.2.1,
     TEMO34.limites_del_nucleo_ampliado.2.2.2.2.2.2.2.2⟩⟩

end TEMO42
