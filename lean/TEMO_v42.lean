import TEMO_v42.Mundo
import TEMO_v42.Independencia
import TEMO_v42.Tensiones
import TEMO_v42.MapaFrontera

-- Consistencia conjunta no trivial de la arquitectura TEMO (v0.33 a v0.41)
#print axioms TEMO42.consistencia_unificada

-- Independencia y pruebas de estrés de los siete pilares (1 de 128)
#print axioms TEMO42.independencia_de_pilares

-- Pluralismo razonable, brecha núcleo/propuesta y empates simétricos
#print axioms TEMO42.pluralidad_y_fronteras

-- Separación formal de las tres zonas: objetiva, solapamiento y subjetiva
#print axioms TEMO42.mapa_de_las_tres_zonas
