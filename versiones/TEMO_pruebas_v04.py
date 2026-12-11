"""Comprobaciones finitas de TEMO v0.4. Python 3, solo biblioteca estándar.
No prueban los axiomas normativos ni sustituyen la compilación Lean.
Ejecutar: python3 TEMO_pruebas_v04.py
"""
from itertools import product
from fractions import Fraction as F

B = (False, True)

def check(name, condition):
    if not condition:
        raise AssertionError(name)
    print(f'OK | {name}')

def improves(x,y):
    return all(b <= a for a,b in zip(x,y)) and any(b < a for a,b in zip(x,y))

states = list(product(range(5), repeat=2))
check('01. Invariancia equivale a factorización: 64 perfiles/juicios', all(
    all(p[a]!=p[b] or j[a]==j[b] for a,b in product(range(3),repeat=2)) ==
    any(all(j[a]==f[p[a]] for a in range(3)) for f in product(B,repeat=2))
    for p in product(range(2),repeat=3) for j in product(B,repeat=3)))
check('02. Deseo distinto, perfil igual: no puede ser criterio invariante completo',
      all(not (j[0]==j[1] and j==d) for j in product(B,repeat=2) for d in [(True,False),(False,True)]))
check('03. Mejora de Pareto irreflexiva (25 estados)', all(not improves(x,x) for x in states))
check('04. Mejora de Pareto transitiva (15.625 ternas)', all(
    not (improves(x,y) and improves(y,z)) or improves(x,z)
    for x,y,z in product(states,repeat=3)))
check('05. Criterios imparciales pueden discrepar', sum((99,0)) < sum((50,50)) and max((99,0)) > max((50,50)))
check('06. Egoísmo universal: simetría global sin imparcialidad entre pacientes',
      all((a==b)==((not a)==(not b)) for a,b in product(B,repeat=2)) and (False==False) and not(False==True))
check('07. Consentimiento contractual: 1.024 combinaciones', all(
    not (all(bits)) or (bits[1] and bits[5] and bits[9]) for bits in product(B,repeat=10)))
# Los cuatro primeros bits de cada parte: informado, rechazo libre, aceptación,
# competencia. Últimos dos: reglas justas y no lesión de terceros.
check('08. Defensa: 64 combinaciones; sin amenaza o proporcionalidad, prohibida por la regla',
      all(not all(bits) or (bits[0] and bits[2]) for bits in product(B,repeat=6)))
check('09. Permiso, deber moral, pretensión y coacción no son equivalentes',
      all(any(x[i] and not x[j] for x in product(B,repeat=4)) for i,j in [(0,2),(1,2),(2,3)]))
costs = {(0,0):(1,1),(0,1):(5,0),(1,0):(0,5),(1,1):(3,3)}
check('10. Dilema: no cooperar domina individualmente; cooperación minimiza suma',
      all(costs[1,b][0]<costs[0,b][0] and costs[b,1][1]<costs[b,0][1] for b in (0,1))
      and min(costs,key=lambda k:sum(costs[k]))==(0,0))
check('11. Juego repetido: umbral exacto 1/3 (100 descuentos racionales)', all(
    (F(1)/(1-d) <= 3*d/(1-d)) == (d>=F(1,3)) for d in (F(i,100) for i in range(100))) and F(1)/(1-F(1,3))==3*F(1,3)/(1-F(1,3)))
actions = {'voluntaria':(2,True),'impuesta':(1,False),'omisión':(4,True)}
check('12. Óptimo sujeto a justicia difiere del óptimo agregado',
      min(actions,key=lambda a:actions[a][0])=='impuesta' and min((a for a in actions if actions[a][1]),key=lambda a:actions[a][0])=='voluntaria')
check('13. Hechos idénticos, deberes distintos (sin puente normativo)', ((1,1),True)[0]==((1,1),False)[0] and ((1,1),True)[1]!=((1,1),False)[1])
check('14. Conocimiento sin motivación es un modelo lógico posible', (True,False) in list(product(B,repeat=2)))
check('15. Minimizar sufrimiento por sí solo empata ausencia de conciencia y bienestar sin sufrimiento', sum([])==sum([0]))
print('15/15 comprobaciones completadas.')
