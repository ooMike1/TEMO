import TEMO_v06.Razon
import TEMO_v06.Anticipacion
import TEMO_v06.Prudencia
import TEMO_v06.Juegos
import TEMO_v06.Justicia
import TEMO_v06.Acuerdos
import TEMO_v06.AutoridadMoral

/- Inventario de dependencias transitivas. Ejecutar también sobre los originales
   por separado para distinguir errores históricos de errores de integración. -/

#print axioms TEMO.grounded_iff_invariant
#print axioms TEMO.different_judgment_requires_different_profile
#print axioms TEMO.desire_not_complete
#print axioms TEMO.equal_profile_equal_weight
#print axioms TEMO.improves_irreflexive
#print axioms TEMO.improves_transitive
#print axioms TEMO.autonomous_application_needs_autonomy
#print axioms TEMO.contract_requires_refusal
#print axioms TEMO.no_contract_if_forced
#print axioms TEMO.no_contract_if_third_party_violation
#print axioms TEMO.defense_without_threat_forbidden_by_rule
#print axioms TEMO.disproportionate_defense_forbidden_by_rule
#print axioms TEMO.permission_not_claim
#print axioms TEMO.moral_duty_not_claim
#print axioms TEMO.claim_not_force
#print axioms TEMO.lower_suffering_not_necessarily_just
#print axioms TEMO.voluntary_is_constrained_optimum
#print axioms TEMO.facts_do_not_fix_duties
#print axioms TEMO.egoism_symmetric
#print axioms TEMO.egoism_not_impartial
#print axioms TEMO.knowledge_not_motivation

#print axioms TEMO05.will_requires_volitional_autonomy
#print axioms TEMO05.will_without_execution_or_right
#print axioms TEMO05.anticipation_consistent
#print axioms TEMO05.self_knowledge_fixes_authorship
#print axioms TEMO05.integration_not_necessarily_distress_or_motivation
#print axioms TEMO05.weak_trans
#print axioms TEMO05.better_irrefl
#print axioms TEMO05.better_trans
#print axioms TEMO05.no_known_dominated_choice
#print axioms TEMO05.tradeoff_incomparable
#print axioms TEMO05.dominance_allows_moral_tradeoff
#print axioms TEMO05.moral_choice_conditional
#print axioms TEMO05.optimum_is_legitimate
#print axioms TEMO05.empty_admissible_no_optimum
#print axioms TEMO05.unavoidable_loss_compatible_with_optimum
#print axioms TEMO05.need_does_not_determine_permission
#print axioms TEMO05.no_imposition_without_ground
#print axioms TEMO05.adversity_not_sufficient_in_bare_model

#print axioms TEMO06.cobertura_exacta
#print axioms TEMO06.integridad_por_reparacion
#print axioms TEMO06.informado_prefiere_ganancia
#print axioms TEMO06.dominancia_con_conocimiento_exacto
#print axioms TEMO06.umbral_integridad
#print axioms TEMO06.extiende_proteccion
#print axioms TEMO06.autonomia_sin_ancla
#print axioms TEMO06.interes_exclusivo_excluye_renuncia
#print axioms TEMO06.capacidad_sin_preferencia_constante
#print axioms TEMO06.coherencia_sin_capacidad_de_renuncia
#print axioms TEMO06.elegir_contra_juicio_vigente
#print axioms TEMO06.omitir_aviso_segun_el_juicio_actual
#print axioms TEMO06.coherencia_con_juicio_equivocado

#print axioms TEMO06.representa_sin_cometer
#print axioms TEMO06.objetos_del_miedo
#print axioms TEMO06.miedo_y_eleccion
#print axioms TEMO06.capacidad_y_ejercicio
#print axioms TEMO06.anticipacion_con_aviso_duplicado

#print axioms TEMO06.cota_en_el_mundo
#print axioms TEMO06.decision_y_resultado
#print axioms TEMO06.buena_intencion_y_dano_imprevisto
#print axioms TEMO06.informacion_gratuita
#print axioms TEMO06.umbral_investigar
#print axioms TEMO06.corregir_con_senal

#print axioms TEMO06.consistencia
#print axioms TEMO06.locales_incompatibles
#print axioms TEMO06.periodo_cuatro
#print axioms TEMO06.sin_estabilizacion
#print axioms TEMO06.equilibrio_con_veto
#print axioms TEMO06.inversion_temporal
#print axioms TEMO06.mejora_local_empeora_horizonte

#print axioms TEMO06.frontera_del_intercambio
#print axioms TEMO06.intercambio_sin_mayor
#print axioms TEMO06.progreso_sin_maximal
#print axioms TEMO06.necesidad_y_veto
#print axioms TEMO06.limites_del_acuerdo
#print axioms TEMO06.deber_dirigido_sin_fuerza
#print axioms TEMO06.no_agresion_desde_n3
#print axioms TEMO06.defensa_sujeta_a_n5
#print axioms TEMO06.permisos_del_pozo
#print axioms TEMO06.auxilio_en_el_pozo
#print axioms TEMO06.omision_sin_potestad
#print axioms TEMO06.titulo_no_decide_sancion
#print axioms TEMO06.razon_en_ambos_origenes
#print axioms TEMO06.reciprocidad_no_es_requisito
#print axioms TEMO06.razon_no_fija_deber
#print axioms TEMO06.aviso_obligatorio_sin_potestad

#print axioms TEMO06.Acuerdos.umbral_de_cumplimiento
#print axioms TEMO06.Acuerdos.interes_inicial_y_ruptura
#print axioms TEMO06.Acuerdos.falta_aceptacion_o_terceros
#print axioms TEMO06.Acuerdos.salida_y_deuda
#print axioms TEMO06.Acuerdos.desglose_del_juicio
#print axioms TEMO06.Acuerdos.revision_posible_y_preferencia
#print axioms TEMO06.Acuerdos.limites_de_la_ejecucion

#print axioms TEMO06.AutoridadMoral.atender_sin_potestad
#print axioms TEMO06.AutoridadMoral.criterio_de_credito
#print axioms TEMO06.AutoridadMoral.credito_revisable
#print axioms TEMO06.AutoridadMoral.integridad_sin_ventaja_informativa
