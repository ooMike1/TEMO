import Estudio_v06.Razon
import Estudio_v06.Anticipacion
import Estudio_v06.Prudencia
import Estudio_v06.Juegos
import Estudio_v06.Justicia
import Estudio_v06.Acuerdos
import Estudio_v06.AutoridadMoral

/- Inventario de dependencias transitivas. Ejecutar también sobre los originales
   por separado para distinguir errores históricos de errores de integración. -/

#print axioms Estudio.grounded_iff_invariant
#print axioms Estudio.different_judgment_requires_different_profile
#print axioms Estudio.desire_not_complete
#print axioms Estudio.equal_profile_equal_weight
#print axioms Estudio.improves_irreflexive
#print axioms Estudio.improves_transitive
#print axioms Estudio.autonomous_application_needs_autonomy
#print axioms Estudio.contract_requires_refusal
#print axioms Estudio.no_contract_if_forced
#print axioms Estudio.no_contract_if_third_party_violation
#print axioms Estudio.defense_without_threat_forbidden_by_rule
#print axioms Estudio.disproportionate_defense_forbidden_by_rule
#print axioms Estudio.permission_not_claim
#print axioms Estudio.moral_duty_not_claim
#print axioms Estudio.claim_not_force
#print axioms Estudio.lower_suffering_not_necessarily_just
#print axioms Estudio.voluntary_is_constrained_optimum
#print axioms Estudio.facts_do_not_fix_duties
#print axioms Estudio.egoism_symmetric
#print axioms Estudio.egoism_not_impartial
#print axioms Estudio.knowledge_not_motivation

#print axioms Estudio05.will_requires_volitional_autonomy
#print axioms Estudio05.will_without_execution_or_right
#print axioms Estudio05.anticipation_consistent
#print axioms Estudio05.self_knowledge_fixes_authorship
#print axioms Estudio05.integration_not_necessarily_distress_or_motivation
#print axioms Estudio05.weak_trans
#print axioms Estudio05.better_irrefl
#print axioms Estudio05.better_trans
#print axioms Estudio05.no_known_dominated_choice
#print axioms Estudio05.tradeoff_incomparable
#print axioms Estudio05.dominance_allows_moral_tradeoff
#print axioms Estudio05.moral_choice_conditional
#print axioms Estudio05.optimum_is_legitimate
#print axioms Estudio05.empty_admissible_no_optimum
#print axioms Estudio05.unavoidable_loss_compatible_with_optimum
#print axioms Estudio05.need_does_not_determine_permission
#print axioms Estudio05.no_imposition_without_ground
#print axioms Estudio05.adversity_not_sufficient_in_bare_model

#print axioms Estudio06.cobertura_exacta
#print axioms Estudio06.integridad_por_reparacion
#print axioms Estudio06.informado_prefiere_ganancia
#print axioms Estudio06.dominancia_con_conocimiento_exacto
#print axioms Estudio06.umbral_integridad
#print axioms Estudio06.extiende_proteccion
#print axioms Estudio06.autonomia_sin_ancla
#print axioms Estudio06.interes_exclusivo_excluye_renuncia
#print axioms Estudio06.capacidad_sin_preferencia_constante
#print axioms Estudio06.coherencia_sin_capacidad_de_renuncia
#print axioms Estudio06.elegir_contra_juicio_vigente
#print axioms Estudio06.omitir_aviso_segun_el_juicio_actual
#print axioms Estudio06.coherencia_con_juicio_equivocado

#print axioms Estudio06.representa_sin_cometer
#print axioms Estudio06.objetos_del_miedo
#print axioms Estudio06.miedo_y_eleccion
#print axioms Estudio06.capacidad_y_ejercicio
#print axioms Estudio06.anticipacion_con_aviso_duplicado

#print axioms Estudio06.cota_en_el_mundo
#print axioms Estudio06.decision_y_resultado
#print axioms Estudio06.buena_intencion_y_dano_imprevisto
#print axioms Estudio06.informacion_gratuita
#print axioms Estudio06.umbral_investigar
#print axioms Estudio06.corregir_con_senal

#print axioms Estudio06.consistencia
#print axioms Estudio06.locales_incompatibles
#print axioms Estudio06.periodo_cuatro
#print axioms Estudio06.sin_estabilizacion
#print axioms Estudio06.equilibrio_con_veto
#print axioms Estudio06.inversion_temporal
#print axioms Estudio06.mejora_local_empeora_horizonte

#print axioms Estudio06.frontera_del_intercambio
#print axioms Estudio06.intercambio_sin_mayor
#print axioms Estudio06.progreso_sin_maximal
#print axioms Estudio06.necesidad_y_veto
#print axioms Estudio06.limites_del_acuerdo
#print axioms Estudio06.deber_dirigido_sin_fuerza
#print axioms Estudio06.no_agresion_desde_n3
#print axioms Estudio06.defensa_sujeta_a_n5
#print axioms Estudio06.permisos_del_pozo
#print axioms Estudio06.auxilio_en_el_pozo
#print axioms Estudio06.omision_sin_potestad
#print axioms Estudio06.titulo_no_decide_sancion
#print axioms Estudio06.razon_en_ambos_origenes
#print axioms Estudio06.reciprocidad_no_es_requisito
#print axioms Estudio06.razon_no_fija_deber
#print axioms Estudio06.aviso_obligatorio_sin_potestad

#print axioms Estudio06.Acuerdos.umbral_de_cumplimiento
#print axioms Estudio06.Acuerdos.interes_inicial_y_ruptura
#print axioms Estudio06.Acuerdos.falta_aceptacion_o_terceros
#print axioms Estudio06.Acuerdos.salida_y_deuda
#print axioms Estudio06.Acuerdos.desglose_del_juicio
#print axioms Estudio06.Acuerdos.revision_posible_y_preferencia
#print axioms Estudio06.Acuerdos.limites_de_la_ejecucion

#print axioms Estudio06.AutoridadMoral.atender_sin_potestad
#print axioms Estudio06.AutoridadMoral.criterio_de_credito
#print axioms Estudio06.AutoridadMoral.credito_revisable
#print axioms Estudio06.AutoridadMoral.integridad_sin_ventaja_informativa
