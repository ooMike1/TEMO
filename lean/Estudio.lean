import Estudio_v06
import Estudio_v07
import Estudio_v08
import Estudio_v09
import Estudio_v10
import Estudio_v11
import Estudio_v12
import Estudio_v13
import Estudio_v14
import Estudio_v15
import Estudio_v16
import Estudio_v17
import Estudio_v18
import Estudio_v19
import Estudio_v20
import Estudio_v21
import Estudio_v22
import Estudio_v23
import Estudio_v24
import Estudio_v25
import Estudio_v26
import Estudio_v27
import Estudio_v28
import Estudio_v29
import Estudio_v30
import Estudio_v31
import Estudio_v32
import Estudio_v33
import Estudio_v34
import Estudio_v35
import Estudio_v36
import Estudio_v37
import Estudio_v38
import Estudio_v39
import Estudio_v40
import Estudio_v41
import Estudio_v42
import Estudio_v43
import Estudio_v44
import Estudio_v45
import Estudio_v46
import Estudio_v47
import Estudio_v48
import Estudio_v49
import Estudio_v50
import Estudio_v51
import Estudio_v52
import Estudio_v53
import Estudio_v54
import Estudio_v55
import Estudio_v56
import Estudio_v57
import Estudio_v58
import Estudio_v59
import Estudio_v60
import Estudio_v61
import Estudio_v62
import Estudio_v63

-- Ética comprobable · Dónde acaba la lógica y empieza la elección.
-- Punto de entrada: reúne todas las versiones y consulta los axiomas de los resultados principales.
-- Cada versión conserva su raíz, lean/Estudio_vX.lean, con la consulta de todos sus teoremas, y su
-- desarrollo, versiones/estudio_vX.md, explica qué dice cada uno y con qué premisas.

-- Punto de partida: objetividad, deber, justicia y consentimiento (v0.4 a v0.9)
#print axioms Estudio.grounded_iff_invariant
#print axioms Estudio.facts_do_not_fix_duties
#print axioms Estudio.claim_not_force
#print axioms Estudio.knowledge_not_motivation
#print axioms Estudio07.anonimato_iff_sin_arbitrariedad
#print axioms Estudio08.prudencia_y_altruismo_exigen_lo_mismo
#print axioms Estudio08.salvar_a_mas_es_mejor
#print axioms Estudio08.alcance_del_consentimiento_presunto
#print axioms Estudio08.cuando_el_silencio_acredita_acuerdo
#print axioms Estudio09.alcance_de_la_exigencia

-- Comparar daños de distinta gravedad sin sumar personas (v0.10 a v0.16)
#print axioms Estudio10.sin_intercambios_solo_dominancia
#print axioms Estudio10.trilema_de_la_gravedad
#print axioms Estudio11.alcance_de_la_clase
#print axioms Estudio12.alcance_de_la_compensacion
#print axioms Estudio13.pareto_ex_ante_y_clase
#print axioms Estudio14.la_clase_contiene_todas_las_muertes
#print axioms Estudio15.la_prima_depende_de_ajenos
#print axioms Estudio16.sin_maximo_no_hay_eleccion

-- Intercambios justos (v0.17)
#print axioms Estudio17.el_juego_limpio_depende_de_la_regla

-- Saber, transmitir lo sabido y cambiar de opinión (v0.18, v0.20 y v0.21)
#print axioms Estudio18.lo_no_refutado_admite_contrarios
#print axioms Estudio18.el_indicio_exige_diferencia
#print axioms Estudio18.la_precaucion_es_la_regla_segura_mas_estrecha
#print axioms Estudio20.una_verdad_suelta_puede_empeorar
#print axioms Estudio20.la_mentira_decide_por_el_otro
#print axioms Estudio20.la_voluntad_no_se_ve
#print axioms Estudio21.cambiar_a_peor_exige_un_error
#print axioms Estudio21.romper_pagando

-- Más vidas (v0.19)
#print axioms Estudio19.la_cooperacion_basta_sin_sumar
#print axioms Estudio19.la_suma_llega_a_la_conclusion_de_parfit
#print axioms Estudio19.la_neutralidad_no_es_igualdad

-- Lo mejor y lo debido (v0.22 a v0.25)
#print axioms Estudio22.lo_debido_no_es_lo_mejor
#print axioms Estudio22.tres_reglas_una_familia
#print axioms Estudio23.lo_mejor_sale_de_lo_debido
#print axioms Estudio23.lo_debido_sale_de_lo_mejor
#print axioms Estudio24.la_exigencia_callada
#print axioms Estudio24.cumplir_o_avisar
#print axioms Estudio25.hay_deberes_no_decide
#print axioms Estudio25.quien_puede_soltar

-- La intuición como indicio (v0.26)
#print axioms Estudio26.el_dilema_del_origen
#print axioms Estudio26.el_acuerdo_segun_el_origen

-- Dios, la verdad y el bien (v0.27 a v0.32)
#print axioms Estudio27.el_problema_del_mal
#print axioms Estudio27.basta_pensarlo
#print axioms Estudio27.la_isla_de_gaunilo
#print axioms Estudio27.eutifron
#print axioms Estudio27.negar_la_verdad
#print axioms Estudio27.negar_el_bien
#print axioms Estudio28.no_poder_negar
#print axioms Estudio28.del_bien_al_deber
#print axioms Estudio29.axiomas_de_la_verdad
#print axioms Estudio29.saber_no_empeora_en_promedio
#print axioms Estudio29.ninguna_explica_todo_mejor
#print axioms Estudio29.el_bien_y_el_mal_como_indicios
#print axioms Estudio29.imponer_la_verdad
#print axioms Estudio30.bueno_es_mejor
#print axioms Estudio30.mejor_que_su_ausencia
#print axioms Estudio30.mejor_que_lo_indiferente
#print axioms Estudio30.sin_bien_supremo
#print axioms Estudio31.lo_mejor_es_bueno
#print axioms Estudio31.bueno_mejor_que_malo
#print axioms Estudio31.lo_mejor_absoluto
#print axioms Estudio31.limites_de_lo_mejor_absoluto
#print axioms Estudio32.mejor_bien_conocido
#print axioms Estudio32.el_menos_malo
#print axioms Estudio32.objetivo_y_conocido

-- Qué premisas no pueden negarse (v0.33)
#print axioms Estudio33.titulos_enfrentados
#print axioms Estudio33.premisas_que_se_quedan
#print axioms Estudio33.imaginar_y_conocer
#print axioms Estudio33.lo_que_no_fija_la_logica

-- Frontera del núcleo lógico (v0.34)
#print axioms Estudio34.no_obedecer_no_prohibe_forzar
#print axioms Estudio34.simetria_bloquea_mandato
#print axioms Estudio34.tirano_y_desempate
#print axioms Estudio34.jerarquia_del_poder
#print axioms Estudio34.dilemas_y_promesas
#print axioms Estudio34.puente_y_titulos_interpersonales
#print axioms Estudio34.limites_del_nucleo_ampliado

-- Libertad propia (N3), «no desperdiciar» y pacto (v0.35)
#print axioms Estudio35.choque_libertad_y_pareto
#print axioms Estudio35.tolerancia_concilia
#print axioms Estudio35.juego_y_pacto
#print axioms Estudio35.choque_sin_pareto

-- El amor como propuesta de valor: alcance y límites (v0.36)
#print axioms Estudio36.alcance_del_cuidado
#print axioms Estudio36.selectivo_y_universal
#print axioms Estudio36.limites_del_amor
#print axioms Estudio36.amor_bajo_justicia

-- Decisiones en grupo: unanimidad, mayoría y descentralización (v0.37)
#print axioms Estudio37.unanimidad_y_mayoria
#print axioms Estudio37.ventaja_descentralizada
#print axioms Estudio37.limites_descentralizacion
#print axioms Estudio37.subsidiariedad_supera_extremos

-- Daño, reparación, previsibilidad y responsabilidad (v0.38)
#print axioms Estudio38.alcance_de_la_reparacion
#print axioms Estudio38.culpa_y_reparacion
#print axioms Estudio38.medio_y_colateral
#print axioms Estudio38.responsabilidad_en_cadena

-- Reparación social, accidentes sin culpa y riesgo compartido (v0.39)
#print axioms Estudio39.empate_entre_inocentes
#print axioms Estudio39.quien_responde_por_el_dano
#print axioms Estudio39.limite_del_fondo_ante_imprudencia
#print axioms Estudio39.respaldo_sin_perdon

-- Control del árbitro, contrapesos y reciprocidad de la responsabilidad (v0.40)
#print axioms Estudio40.jerarquia_exige_reciprocidad
#print axioms Estudio40.nadie_juez_en_propia_causa
#print axioms Estudio40.contrapesos_y_colusion
#print axioms Estudio40.reciprocidad_en_subsidiariedad

-- Vínculos cercanos frente a imparcialidad (v0.41)
#print axioms Estudio41.parcialidad_bajo_anonimato
#print axioms Estudio41.esfera_privada_y_nepotismo
#print axioms Estudio41.limites_frente_a_terceros
#print axioms Estudio41.origen_de_los_vinculos

-- Prueba conjunta unificada: consistencia global, independencia y mapa de zonas (v0.42)
#print axioms Estudio42.consistencia_unificada
#print axioms Estudio42.independencia_de_pilares
#print axioms Estudio42.pluralidad_y_fronteras
#print axioms Estudio42.mapa_de_las_tres_zonas

-- Dependencia, interdependencia y tradiciones no occidentales (v0.43)
#print axioms Estudio43.reciprocidad_entre_generaciones
#print axioms Estudio43.proteccion_de_no_cooperantes
#print axioms Estudio43.danos_por_interdependencia
#print axioms Estudio43.sintesis_mozi_y_mencio

-- Cálculo económico, dinero y sus límites morales (v0.44)
#print axioms Estudio44.ventaja_del_calculo_con_precios
#print axioms Estudio44.hecho_no_basta_sin_premisa
#print axioms Estudio44.cegueras_del_precio_solo
#print axioms Estudio44.limites_morales_del_mercado

-- Competencia, margen cero, monopolios y captura del árbitro (v0.45)
#print axioms Estudio45.erosion_del_margen_y_limite_de_la_media
#print axioms Estudio45.monopolios_sin_estado
#print axioms Estudio45.margen_temporal_e_innovacion
#print axioms Estudio45.captura_regulatoria_y_libre_entrada

-- Moral compartida, presión social y criterio de ley sobrante (v0.46)
#print axioms Estudio46.presion_social_y_sus_limites
#print axioms Estudio46.desplazamiento_moral_por_multa
#print axioms Estudio46.complejidad_legal_opacidad_y_barrera
#print axioms Estudio46.criterio_ley_sobrante_y_frontera

-- Paradoja de la tolerancia, corte de conducta y captura del censor (v0.47)
#print axioms Estudio47.asimetria_y_supervivencia_tolerancia
#print axioms Estudio47.corte_entre_ideas_y_fuerza
#print axioms Estudio47.captura_del_censor
#print axioms Estudio47.frontera_defensa_tolerancia

-- Experiencias místicas, testigos contradictorios y legitimación de gobiernos (v0.48)
#print axioms Estudio48.causa_y_estado_alterado
#print axioms Estudio48.testigos_contradictorios_y_autoridad
#print axioms Estudio48.legitimacion_mistica_rompe_control
#print axioms Estudio48.esfera_espiritual_y_frontera

-- Registros abiertos sin árbitro único y sus límites frente al mundo físico (v0.49)
#print axioms Estudio49.verificacion_abierta_sin_arbitro
#print axioms Estudio49.frontera_fisica_y_oraculo
#print axioms Estudio49.concentracion_y_bienes_comunes
#print axioms Estudio49.herramienta_digital_y_frontera

-- Huella vital, techo sostenible, necesidades desiguales y regeneración voluntaria (v0.50)
#print axioms Estudio50.limites_minimizacion_extrema
#print axioms Estudio50.cuotas_desiguales_y_regeneracion
#print axioms Estudio50.sobrecarga_reparacion_y_supererogacion
#print axioms Estudio50.sustitucion_limpia_y_frontera

-- Reforma prudente, caducidad normativa, portabilidad y segunda oportunidad (v0.51)
#print axioms Estudio51.reforma_gradual_y_reversibilidad
#print axioms Estudio51.caducidad_y_poda_normativa
#print axioms Estudio51.portabilidad_y_monopolio_de_red
#print axioms Estudio51.segunda_oportunidad_y_frontera

-- Sistemas autónomos de IA: responsabilidad del operador, creador y estatuto moral (v0.52)
#print axioms Estudio52.escudo_persona_juridica_y_operador
#print axioms Estudio52.creador_operador_y_tutela
#print axioms Estudio52.responsabilidad_civil_y_estatuto_moral
#print axioms Estudio52.encaje_marco_y_frontera_ia

-- Auditoría crítica y endurecimiento de supuestos (v0.53)
#print axioms Estudio53.control_parametrico_y_apatia
#print axioms Estudio53.cuidado_sin_sumar_personas
#print axioms Estudio53.precios_con_ruido_y_plan_adaptativo
#print axioms Estudio53.tension_entre_pilares_y_limites

-- Frenos mínimos al crecimiento del poder y sus límites (v0.54)
#print axioms Estudio54.efecto_trinquete_emergencias
#print axioms Estudio54.privilegios_concentrados_y_frenos
#print axioms Estudio54.rotacion_y_desgaste_del_poder
#print axioms Estudio54.presupuesto_y_franja_sana

-- Conciencia bajo incertidumbre: brecha de precaución, origen, marcadores y precaución escalonada (v0.55)
#print axioms Estudio55.brecha_precaucion_y_origenes
#print axioms Estudio55.pistas_independientes_del_sustrato
#print axioms Estudio55.precaucion_escalonada_y_capacidades
#print axioms Estudio55.estatuto_ia_y_tres_zonas

-- Propiedad privada originaria sobre recursos naturales: exclusión unilateral, escasez, valor añadido y pluralismo justo (v0.56)
#print axioms Estudio56.exclusion_unilateral_y_llegada
#print axioms Estudio56.provisos_escasez_y_subsistencia
#print axioms Estudio56.valor_anadido_renta_y_valuador
#print axioms Estudio56.regimenes_propiedad_y_tres_zonas

-- Contraste de las premisas con datos: fuerza de cada afirmación, vigilancia de todo el sistema, confianza sin promesa y daño gradual (v0.57)
#print axioms Estudio57.fuerza_de_la_afirmacion_y_datos
#print axioms Estudio57.vigilancia_de_todo_el_sistema
#print axioms Estudio57.confiar_sin_promesa
#print axioms Estudio57.dano_gradual_y_umbral

-- Cuándo hace falta un poder obligatorio: hueco, reputación y tamaño, bienes públicos, jueces sin Estado y control del poder (v0.58)
#print axioms Estudio58.hueco_y_poder_necesario
#print axioms Estudio58.reputacion_y_tamano
#print axioms Estudio58.bienes_publicos_voluntarios
#print axioms Estudio58.jueces_sin_estado
#print axioms Estudio58.poder_y_su_guardian

-- Qué Estado, según lo que se ponga primero: valores, quién paga, fuentes que no fuerzan, rivales y una ley con varias manos (v0.59)
#print axioms Estudio59.valores_y_frontera
#print axioms Estudio59.pagar_sin_saber
#print axioms Estudio59.fuentes_sin_forzar
#print axioms Estudio59.rivales_y_conducta
#print axioms Estudio59.una_ley_varias_manos

-- Qué tamaños de Estado se pueden descartar: fines, datos, funciones, gasto y límites (v0.60)
#print axioms Estudio60.fines_y_franja
#print axioms Estudio60.lo_que_descartan_los_datos
#print axioms Estudio60.cuantas_funciones
#print axioms Estudio60.poblacion_y_paquetes
#print axioms Estudio60.topes_y_salidas

-- Las premisas leídas con el diccionario de cada idioma (v0.61)
#print axioms Estudio61.palabras_con_varios_sentidos
#print axioms Estudio61.poder_por_sentido
#print axioms Estudio61.conciencia_por_sentido
#print axioms Estudio61.consentimiento_por_sentido
#print axioms Estudio61.autoridad_por_sentido

-- Una definición de sociedad justa, sus rivales, lo que decide cada sociedad y la sociedad modelo (v0.62)
#print axioms Estudio62.cuatro_puntos
#print axioms Estudio62.definiciones_y_casos
#print axioms Estudio62.minimo_de_oportunidades
#print axioms Estudio62.umbral_de_cada_sociedad
#print axioms Estudio62.respeto_entre_sociedades
#print axioms Estudio62.sociedad_modelo_y_justicia

-- El test de Turing y la conciencia: ni prueba ni descarta, cuándo es indicio y qué cuidado cambia (v0.63)
#print axioms Estudio63.superar_no_es_sentir
#print axioms Estudio63.cuando_es_indicio
#print axioms Estudio63.el_test_y_el_cuidado
