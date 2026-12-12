import TEMO_v06
import TEMO_v07
import TEMO_v08
import TEMO_v09
import TEMO_v10
import TEMO_v11
import TEMO_v12
import TEMO_v13
import TEMO_v14
import TEMO_v15
import TEMO_v16
import TEMO_v17
import TEMO_v18
import TEMO_v19
import TEMO_v20
import TEMO_v21
import TEMO_v22
import TEMO_v23
import TEMO_v24
import TEMO_v25
import TEMO_v26
import TEMO_v27
import TEMO_v28
import TEMO_v29
import TEMO_v30
import TEMO_v31
import TEMO_v32
import TEMO_v33
import TEMO_v34
import TEMO_v35
import TEMO_v36
import TEMO_v37
import TEMO_v38
import TEMO_v39
import TEMO_v40
import TEMO_v41
import TEMO_v42
import TEMO_v43
import TEMO_v44

-- TEMO · Teoría Existencial de la Moral Objetiva.
-- Punto de entrada: reúne todas las versiones y consulta los axiomas de los resultados principales.
-- Cada versión conserva su raíz, lean/TEMO_vX.lean, con la consulta de todos sus teoremas, y su
-- tratado, versiones/TEMO_Tratado_vX.md, explica qué dice cada uno y con qué premisas.

-- Punto de partida: objetividad, deber, justicia y consentimiento (v0.4 a v0.9)
#print axioms TEMO.grounded_iff_invariant
#print axioms TEMO.facts_do_not_fix_duties
#print axioms TEMO.claim_not_force
#print axioms TEMO.knowledge_not_motivation
#print axioms TEMO07.anonimato_iff_sin_arbitrariedad
#print axioms TEMO08.prudencia_y_altruismo_exigen_lo_mismo
#print axioms TEMO08.salvar_a_mas_es_mejor
#print axioms TEMO08.alcance_del_consentimiento_presunto
#print axioms TEMO08.cuando_el_silencio_acredita_acuerdo
#print axioms TEMO09.alcance_de_la_exigencia

-- Comparar daños de distinta gravedad sin sumar personas (v0.10 a v0.16)
#print axioms TEMO10.sin_intercambios_solo_dominancia
#print axioms TEMO10.trilema_de_la_gravedad
#print axioms TEMO11.alcance_de_la_clase
#print axioms TEMO12.alcance_de_la_compensacion
#print axioms TEMO13.pareto_ex_ante_y_clase
#print axioms TEMO14.la_clase_contiene_todas_las_muertes
#print axioms TEMO15.la_prima_depende_de_ajenos
#print axioms TEMO16.sin_maximo_no_hay_eleccion

-- Intercambios justos (v0.17)
#print axioms TEMO17.el_juego_limpio_depende_de_la_regla

-- Saber, transmitir lo sabido y cambiar de opinión (v0.18, v0.20 y v0.21)
#print axioms TEMO18.lo_no_refutado_admite_contrarios
#print axioms TEMO18.el_indicio_exige_diferencia
#print axioms TEMO18.la_precaucion_es_la_regla_segura_mas_estrecha
#print axioms TEMO20.una_verdad_suelta_puede_empeorar
#print axioms TEMO20.la_mentira_decide_por_el_otro
#print axioms TEMO20.la_voluntad_no_se_ve
#print axioms TEMO21.cambiar_a_peor_exige_un_error
#print axioms TEMO21.romper_pagando

-- Más vidas (v0.19)
#print axioms TEMO19.la_cooperacion_basta_sin_sumar
#print axioms TEMO19.la_suma_llega_a_la_conclusion_de_parfit
#print axioms TEMO19.la_neutralidad_no_es_igualdad

-- Lo mejor y lo debido (v0.22 a v0.25)
#print axioms TEMO22.lo_debido_no_es_lo_mejor
#print axioms TEMO22.tres_reglas_una_familia
#print axioms TEMO23.lo_mejor_sale_de_lo_debido
#print axioms TEMO23.lo_debido_sale_de_lo_mejor
#print axioms TEMO24.la_exigencia_callada
#print axioms TEMO24.cumplir_o_avisar
#print axioms TEMO25.hay_deberes_no_decide
#print axioms TEMO25.quien_puede_soltar

-- La intuición como indicio (v0.26)
#print axioms TEMO26.el_dilema_del_origen
#print axioms TEMO26.el_acuerdo_segun_el_origen

-- Dios, la verdad y el bien (v0.27 a v0.32)
#print axioms TEMO27.el_problema_del_mal
#print axioms TEMO27.basta_pensarlo
#print axioms TEMO27.la_isla_de_gaunilo
#print axioms TEMO27.eutifron
#print axioms TEMO27.negar_la_verdad
#print axioms TEMO27.negar_el_bien
#print axioms TEMO28.no_poder_negar
#print axioms TEMO28.del_bien_al_deber
#print axioms TEMO29.axiomas_de_la_verdad
#print axioms TEMO29.saber_no_empeora_en_promedio
#print axioms TEMO29.ninguna_explica_todo_mejor
#print axioms TEMO29.el_bien_y_el_mal_como_indicios
#print axioms TEMO29.imponer_la_verdad
#print axioms TEMO30.bueno_es_mejor
#print axioms TEMO30.mejor_que_su_ausencia
#print axioms TEMO30.mejor_que_lo_indiferente
#print axioms TEMO30.sin_bien_supremo
#print axioms TEMO31.lo_mejor_es_bueno
#print axioms TEMO31.bueno_mejor_que_malo
#print axioms TEMO31.lo_mejor_absoluto
#print axioms TEMO31.limites_de_lo_mejor_absoluto
#print axioms TEMO32.mejor_bien_conocido
#print axioms TEMO32.el_menos_malo
#print axioms TEMO32.objetivo_y_conocido

-- Qué premisas no pueden negarse (v0.33)
#print axioms TEMO33.titulos_enfrentados
#print axioms TEMO33.premisas_que_se_quedan
#print axioms TEMO33.imaginar_y_conocer
#print axioms TEMO33.lo_que_no_fija_la_logica

-- Frontera del núcleo lógico (v0.34)
#print axioms TEMO34.no_obedecer_no_prohibe_forzar
#print axioms TEMO34.simetria_bloquea_mandato
#print axioms TEMO34.tirano_y_desempate
#print axioms TEMO34.jerarquia_del_poder
#print axioms TEMO34.dilemas_y_promesas
#print axioms TEMO34.puente_y_titulos_interpersonales
#print axioms TEMO34.limites_del_nucleo_ampliado

-- Libertad propia (N3), «no desperdiciar» y pacto (v0.35)
#print axioms TEMO35.choque_libertad_y_pareto
#print axioms TEMO35.tolerancia_concilia
#print axioms TEMO35.juego_y_pacto
#print axioms TEMO35.choque_sin_pareto

-- El amor como propuesta de valor: alcance y límites (v0.36)
#print axioms TEMO36.alcance_del_cuidado
#print axioms TEMO36.selectivo_y_universal
#print axioms TEMO36.limites_del_amor
#print axioms TEMO36.amor_bajo_justicia

-- Decisiones en grupo: unanimidad, mayoría y descentralización (v0.37)
#print axioms TEMO37.unanimidad_y_mayoria
#print axioms TEMO37.ventaja_descentralizada
#print axioms TEMO37.limites_descentralizacion
#print axioms TEMO37.subsidiariedad_supera_extremos

-- Daño, reparación, previsibilidad y responsabilidad (v0.38)
#print axioms TEMO38.alcance_de_la_reparacion
#print axioms TEMO38.culpa_y_reparacion
#print axioms TEMO38.medio_y_colateral
#print axioms TEMO38.responsabilidad_en_cadena

-- Reparación social, accidentes sin culpa y riesgo compartido (v0.39)
#print axioms TEMO39.empate_entre_inocentes
#print axioms TEMO39.quien_responde_por_el_dano
#print axioms TEMO39.limite_del_fondo_ante_imprudencia
#print axioms TEMO39.respaldo_sin_perdon

-- Control del árbitro, contrapesos y reciprocidad de la responsabilidad (v0.40)
#print axioms TEMO40.jerarquia_exige_reciprocidad
#print axioms TEMO40.nadie_juez_en_propia_causa
#print axioms TEMO40.contrapesos_y_colusion
#print axioms TEMO40.reciprocidad_en_subsidiariedad

-- Vínculos cercanos frente a imparcialidad (v0.41)
#print axioms TEMO41.parcialidad_bajo_anonimato
#print axioms TEMO41.esfera_privada_y_nepotismo
#print axioms TEMO41.limites_frente_a_terceros
#print axioms TEMO41.origen_de_los_vinculos

-- Prueba conjunta unificada: consistencia global, independencia y mapa de zonas (v0.42)
#print axioms TEMO42.consistencia_unificada
#print axioms TEMO42.independencia_de_pilares
#print axioms TEMO42.pluralidad_y_fronteras
#print axioms TEMO42.mapa_de_las_tres_zonas

-- Dependencia, interdependencia y tradiciones no occidentales (v0.43)
#print axioms TEMO43.reciprocidad_entre_generaciones
#print axioms TEMO43.proteccion_de_no_cooperantes
#print axioms TEMO43.danos_por_interdependencia
#print axioms TEMO43.sintesis_mozi_y_mencio

-- Cálculo económico, dinero y sus límites morales (v0.44)
#print axioms TEMO44.ventaja_del_calculo_con_precios
#print axioms TEMO44.hecho_no_basta_sin_premisa
#print axioms TEMO44.cegueras_del_precio_solo
#print axioms TEMO44.limites_morales_del_mercado
