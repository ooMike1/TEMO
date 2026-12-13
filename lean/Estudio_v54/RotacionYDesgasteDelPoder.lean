import Estudio_v40.JuezPropio

/-!
# Estudio v0.54 · Permanencia en el cargo, rotación y límite del último mandato

Examina el factor humano del poder prolongado (Lord Acton 1887; Madison 1788)
sin asumir que toda persona sea corrupta por naturaleza, modelando dos efectos
opuestos del tiempo en el cargo `t` y el hueco del último mandato:
1. **Desgaste o atrincheramiento sin límite de mandato:** si permanecer en el
   cargo permite acumular redes de dependencia o ventaja ilícita `t * rEntr`
   (`rEntr > 0`) frente a una sanción fija `s`, existe un tiempo finito `t` a
   partir del cual el abuso supera a la sanción (`s < t * rEntr`) y vuelve
   rentable abusar en `Estudio40.JuezPropio`.
2. **Protección con mandato acotado y responsabilidad recíproca:** si el límite
   de mandato `T` mantiene la tentación acumulada por debajo de la sanción
   (`gBase + T * rEntr < s`), durante todo el mandato `t ≤ T` cumplir domina
   estrictamente a abusar bajo `Estudio40.regimenReciproco s`.
3. **Contramodelo 1 (hiperrotación y pérdida de competencia):** si cada relevo
   exige una curva de aprendizaje de coste `cCurva > 0`, rotar cada `1` periodo
   en un horizonte de `k * T` periodos (`1 < T`, `0 < k`) cuesta estrictamente
   más en transición que rotar cada `T` periodos (`k * cCurva < k * T * cCurva`).
4. **Contramodelo 2 (efecto último mandato / *lame duck* sin responsabilidad
   posterior):** si la única sanción provenía de perder la reelección (luego cae
   a `0` en el último mandato, equivalente a `Estudio40.regimenAsimetrico s`),
   el límite de mandato solo incentiva abusar en el último periodo ante
   cualquier tentación `0 < g`; sólo combinar mandato acotado con
   responsabilidad recíproca posterior al cargo cierra ambos fallos.
-/

namespace Estudio54

/-- Tentación o ventaja acumulada tras `t` periodos en el cargo con base `gBase`
    y tasa de atrincheramiento `rEntr` por periodo. -/
def gananciaAtrincherada (gBase rEntr t : Nat) : Nat :=
  gBase + t * rEntr

/-- Coste acumulado de curva de aprendizaje tras `numRelevos` relevos de coste
    `cCurva` cada uno. -/
def costeTransiciones (numRelevos cCurva : Nat) : Nat :=
  numRelevos * cCurva

/-- (1) Atrincheramiento en tiempo finito sin límite de mandato: para toda
        sanción `s`, base `gBase` y tasa `rEntr > 0`, existe una permanencia
        finita `t` donde `s < gananciaAtrincherada gBase rEntr t` y abusar
        domina a cumplir incluso bajo sanción `s`.
    (2) Mandato acotado seguro: si `gananciaAtrincherada gBase rEntr T < s`,
        entonces en todo periodo `t ≤ T` del mandato cumplir domina
        estrictamente a abusar bajo `Estudio40.regimenReciproco s`.
    (3) Contramodelo de hiperrotación: en `k` mandatos de duración `T > 1`
        (`0 < k`, `0 < cCurva`), rotar cada periodo (`k * T` relevos) impone un
        coste de aprendizaje estrictamente mayor que rotar cada `T` periodos
        (`k` relevos).
    (4) Contramodelo del último mandato (*lame duck*): si al no haber reelección
        la sanción efectiva del árbitro cae a `0` (`regimenAsimetrico s`),
        toda tentación `0 < g` hace que abusar domine a cumplir; mantener la
        responsabilidad recíproca tras el cargo (`regimenReciproco s` con
        `gBase + T * rEntr < s`) preserva el cumplimiento hasta el final. -/
theorem rotacion_y_desgaste_del_poder :
    (∀ gBase rEntr s : Nat, 0 < rEntr →
      ∃ t : Nat,
        s < gananciaAtrincherada gBase rEntr t ∧
        Estudio40.beneficioNetoDominaAbusar
          (Estudio40.regimenReciproco s) .arbitro (gananciaAtrincherada gBase rEntr t)) ∧
    (∀ gBase rEntr T s : Nat, gananciaAtrincherada gBase rEntr T < s →
      ∀ t : Nat, t ≤ T →
        Estudio40.beneficioNetoDominaCumplir
          (Estudio40.regimenReciproco s) .arbitro (gananciaAtrincherada gBase rEntr t)) ∧
    (∀ k T cCurva : Nat, 0 < k → 1 < T → 0 < cCurva →
      costeTransiciones k cCurva < costeTransiciones (k * T) cCurva) ∧
    ((∀ g s : Nat, 0 < g →
        Estudio40.beneficioNetoDominaAbusar (Estudio40.regimenAsimetrico s) .arbitro g) ∧
      (∀ gBase rEntr T s : Nat, gananciaAtrincherada gBase rEntr T < s →
        Estudio40.EsReciproco (Estudio40.regimenReciproco s) ∧
        Estudio40.beneficioNetoDominaCumplir
          (Estudio40.regimenReciproco s) .arbitro (gananciaAtrincherada gBase rEntr T))) := by
  refine ⟨?_, ?_, ?_, ⟨?_, ?_⟩⟩
  · intro gBase rEntr s hr
    refine ⟨s + 1, ?_⟩
    have hmul : s + 1 ≤ (s + 1) * rEntr := Nat.le_mul_of_pos_right (s + 1) hr
    have hgt : s < gananciaAtrincherada gBase rEntr (s + 1) := by
      unfold gananciaAtrincherada
      omega
    refine ⟨hgt, ?_⟩
    unfold Estudio40.beneficioNetoDominaAbusar Estudio40.regimenReciproco
    dsimp only
    omega
  · intro gBase rEntr T s hlt t ht
    have hmono : t * rEntr ≤ T * rEntr := Nat.mul_le_mul_right rEntr ht
    have hgt : gananciaAtrincherada gBase rEntr t < s := by
      unfold gananciaAtrincherada at hlt ⊢
      omega
    exact (Estudio40.nadie_juez_en_propia_causa.2.1 _ s hgt).2 .arbitro
  · intro k T cCurva hk hT hc
    unfold costeTransiciones
    have hlt : k < k * T := by
      have h1 : k * 1 < k * T := Nat.mul_lt_mul_of_pos_left hT hk
      rwa [Nat.mul_one] at h1
    exact Nat.mul_lt_mul_of_pos_right hlt hc
  · intro g s hg
    unfold Estudio40.beneficioNetoDominaAbusar Estudio40.regimenAsimetrico
    dsimp only
    omega
  · intro gBase rEntr T s hlt
    have h40 := Estudio40.nadie_juez_en_propia_causa.2.1 _ s hlt
    exact ⟨h40.1, h40.2 .arbitro⟩

end Estudio54
