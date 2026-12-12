import TEMO_v39.Accidente
import TEMO_v39.QuienResponde
import TEMO_v39.Abuso
import TEMO_v39.Respaldo

-- Accidentes sin culpa y empate entre dos inocentes
#print axioms TEMO39.empate_entre_inocentes

-- Qué grupo responde legítimamente frente a terceros ajenos
#print axioms TEMO39.quien_responde_por_el_dano

-- Mala suerte bruta frente a imprudencia evitable (riesgo moral)
#print axioms TEMO39.limite_del_fondo_ante_imprudencia

-- Respaldo social con recobro y límite frente al daño moral
#print axioms TEMO39.respaldo_sin_perdon
