import Estudio_v39.Accidente
import Estudio_v39.QuienResponde
import Estudio_v39.Abuso
import Estudio_v39.Respaldo

-- Accidentes sin culpa y empate entre dos inocentes
#print axioms Estudio39.empate_entre_inocentes

-- Qué grupo responde legítimamente frente a terceros ajenos
#print axioms Estudio39.quien_responde_por_el_dano

-- Mala suerte bruta frente a imprudencia evitable (riesgo moral)
#print axioms Estudio39.limite_del_fondo_ante_imprudencia

-- Respaldo social con recobro y límite frente al daño moral
#print axioms Estudio39.respaldo_sin_perdon
