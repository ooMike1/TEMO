import Estudio_v35.Choque
import Estudio_v35.Tolerancia
import Estudio_v35.Acuerdo
import Estudio_v35.Inestable

-- Choque general entre libertad propia (N3) y «no desperdiciar»
#print axioms Estudio35.choque_libertad_y_pareto

-- Tolerancia: basta una persona no entrometida para conciliarlos
#print axioms Estudio35.tolerancia_concilia

-- Juego de derechos (Nozick) y pacto libre (N4)
#print axioms Estudio35.juego_y_pacto

-- Choque interno de N3 sin usar «no desperdiciar» (Gibbard)
#print axioms Estudio35.choque_sin_pareto
