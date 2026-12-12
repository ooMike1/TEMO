import TEMO_v35.Choque
import TEMO_v35.Tolerancia
import TEMO_v35.Acuerdo
import TEMO_v35.Inestable

-- Choque general entre libertad propia (N3) y «no desperdiciar»
#print axioms TEMO35.choque_libertad_y_pareto

-- Tolerancia: basta una persona no entrometida para conciliarlos
#print axioms TEMO35.tolerancia_concilia

-- Juego de derechos (Nozick) y pacto libre (N4)
#print axioms TEMO35.juego_y_pacto

-- Choque interno de N3 sin usar «no desperdiciar» (Gibbard)
#print axioms TEMO35.choque_sin_pareto
