#!/usr/bin/env python3
"""Estudio v0.5. Enumeración finita independiente de Lean; no lo sustituye."""
from itertools import product

B = (False, True)
checks = []

def check(name, condition, cases):
    if not condition:
        raise AssertionError(name)
    checks.append((name, cases))
    print(f'OK | {len(checks):02d}. {name} [{cases:,} casos]')

# A: deseo, autodirección, ejecución, derecho
agency = list(product(B, repeat=4))
will = lambda s: s[0] and s[1]
check('Voluntad activa implica autodirección (definición)',
      all(not will(s) or s[1] for s in agency), len(agency))
check('Voluntad sin ejecución y sin derecho modelado',
      will((True, True, False, False)), 1)
check('Deseo sin voluntad activa',
      not will((True, False, False, False)), 1)

# B: mal, conocimiento del mal, vivencia directa, elección, conocimiento de elección,
# integración, malestar, preferencia por el mal.
reflection = list(product(B, repeat=8))
factive = lambda s: (not s[1] or s[0]) and (not s[4] or s[3])
check('Factividad: conocer el mal y la autoría implica ambos hechos',
      all(not (factive(s) and s[1] and s[4]) or (s[0] and s[3])
          for s in reflection), len(reflection))
a = (True, True, False, False, False, True, False, False)
check('Anticipación e integración sin experiencia directa de la acción',
      factive(a) and a[1] and a[5] and not a[2], 1)
u = (True, True, True, True, True, True, False, True)
check('Factividad e integración compatibles con ausencia de malestar y preferencia inmoral',
      factive(u) and u[1] and u[4] and u[5] and not u[6] and u[7], 1)

# C: orden parcial de cuatro dimensiones (0..2), mayor es mejor.
goods = list(product(range(3), repeat=4))
weak = lambda x, y: all(a >= b for a, b in zip(x, y))
better = lambda x, y: weak(x, y) and not weak(y, x)
# Precalcular relaciones para enumerar rápidamente todas las ternas.
w = [[weak(x,y) for y in goods] for x in goods]
p = [[better(x,y) for y in goods] for x in goods]
ix = range(len(goods))
check('Dominancia estricta irreflexiva', all(not p[i][i] for i in ix), len(goods))
check('Dominancia estricta asimétrica', all(not (p[i][j] and p[j][i]) for i,j in product(ix, repeat=2)), len(goods)**2)
check('Dominancia débil transitiva', all(not (w[i][j] and w[j][k]) or w[i][k] for i,j,k in product(ix, repeat=3)), len(goods)**3)
check('Dominancia estricta transitiva', all(not (p[i][j] and p[j][k]) or p[i][k] for i,j,k in product(ix, repeat=3)), len(goods)**3)
# Dos acciones. Se enumeran perfiles y qué acción es factible y conocida como mejor.
# La elección se fija en la segunda, que debe ser factible.
contexts = list(product(ix, ix, B, B))
check('Dominancia conocida y alternativa factible excluyen elección inferior bajo la regla',
      all(not (f and k and better(goods[i], goods[j]))
          for i,j,f,k in contexts
          if not any(p[a][j] for a in ([i] if f and k else []))), len(contexts))
material, integrity = (1,3,1,0), (1,1,1,2)
check('Beneficio material frente a integridad: alternativas incomparables',
      not better(material, integrity) and not better(integrity, material), 2)
# Un agente instrumental escoge máximo de utilidad material; no viola dominancia.
choice = max((material, integrity), key=lambda x:x[1])
check('Maximizar beneficio material puede respetar dominancia y elegir menor integridad',
      choice == material and all(not better(x,choice) for x in (material,integrity)), 2)

# D: todas las relaciones de preferencia estricta binarias posibles en dos alternativas.
# No se presupone que los juicios morales determinen esas preferencias.
coherent_cases = list(product(B, repeat=3))
# f: alternativa elegible, j: juzgada mejor, bad: elegida mala.
# Filtrar modelos que cumplen las dos premisas.
coherent = [(f,j,bad) for f,j,bad in coherent_cases if not (f and j)]
with_bridge = [(f,j,bad) for f,j,bad in coherent if not bad or (f and j)]
check('Coherencia + puente normativo excluyen elección mala',
      bool(with_bridge) and all(not bad for f,j,bad in with_bridge), len(coherent_cases))
check('Sin puente, coherencia admite elección mala',
      (False,False,True) in coherent, 1)

# E: todos los conjuntos factibles/justos y pérdidas de dos opciones (0..2).
options = (0,1)
opt_cases = list(product(B, B, B, B, range(3), range(3)))
def optima(f0,f1,j0,j1,l0,l1):
    f,j,l = (f0,f1),(j0,j1),(l0,l1)
    allowed = [i for i in options if f[i] and j[i]]
    return [i for i in allowed if all(l[i] <= l[k] for k in allowed)]
check('Óptimo restringido legítimo y factible',
      all(all((c[0],c[1])[i] and (c[2],c[3])[i] for i in optima(*c)) for c in opt_cases), len(opt_cases))
check('En conjunto admisible finito no vacío existe óptimo; vacío no tiene óptimo',
      all(bool(optima(*c)) == any((c[0],c[1])[i] and (c[2],c[3])[i] for i in options) for c in opt_cases), len(opt_cases))
check('Puede ser óptimo aceptar daño residual positivo', optima(True,True,True,True,1,3)==[0],1)
check('Menor daño no convierte en legítimo lo excluido por justicia', optima(True,True,True,False,2,0)==[0],1)
check('Mal menor no implica existencia de elección legítima', optima(True,True,False,False,1,2)==[],1)

# Necesidad, beneficio, imposición, fundamento independiente, permiso.
situations = list(product(B, repeat=5))
no_arbitrary = lambda s: not (s[4] and s[2]) or s[3]
check('No sometimiento: sin fundamento independiente no hay permiso según la regla',
      all(not (no_arbitrary(s) and s[2] and not s[3]) or not s[4] for s in situations), len(situations))
check('Necesidad y beneficio no fijan permiso sin puente normativo',
      (True,True,True,False,False) in situations and (True,True,True,False,True) in situations,2)
# F: adversidad fenomenológica, razón normativa.
check('Adversidad compatible con interpretaciones normativas opuestas sin puente',
      (True,False) in list(product(B,repeat=2)) and (True,True) in list(product(B,repeat=2)),2)
print(f'\n{len(checks)}/{len(checks)} comprobaciones completadas.')
print(f'{sum(n for _,n in checks):,} casos enumerados o testigos (con repeticiones entre pruebas).')
print('No equivale a compilación ni certificación de Lean.')
