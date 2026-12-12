"""Estudio v0.15 · ¿Vale algo que haya conciencia? Comprobaciones finitas independientes.

Sólo usa la biblioteca estándar. Las enumeraciones no sustituyen a las pruebas de Lean."""
from itertools import product

# 1. Que haya conciencia. Tres seres y cuatro destinos con los niveles del ejemplo de Lean.
SERES = 'xwz'
DANO = {'sigue': 0, 'muere': 3, 'sufre': 7, 'agoniza': 10}
QUEDA = {'sigue', 'agoniza'}
OPCIONES = [dict(zip(SERES, d)) for d in product(DANO, repeat=3)]


def hay(o): return any(o[s] in QUEDA for s in SERES)
def total(o): return sum(DANO[o[s]] for s in SERES)
def indiv(a, b): return total(a) < total(b)
def con_prima(a, b): return (hay(a) and not hay(b)) or (hay(a) == hay(b) and indiv(a, b))


def dependen_de_z(mejor):
    """Casos en que z tiene el mismo destino en las dos opciones y cambiárselo en ambas cambia el veredicto."""
    return sum(mejor(a, b) != mejor({**a, 'z': f}, {**b, 'z': f})
               for a, b in product(OPCIONES, repeat=2) if a['z'] == b['z'] for f in DANO)


def contra_el_unico(mejor):
    """Pares que sólo difieren en un ser que prefiere su destino en la segunda opción, y la primera sale mejor."""
    return sum(mejor(a, b) for a, b in product(OPCIONES, repeat=2) for s in SERES
               if all(a[t] == b[t] for t in SERES if t != s) and DANO[b[s]] < DANO[a[s]])


def conciencia():
    pares = list(product(OPCIONES, repeat=2))
    assert all(con_prima(a, b) == indiv(a, b) for a, b in pares if hay(a) and hay(b))
    salva_x = lambda dz: {'x': 'sigue', 'w': 'sufre', 'z': dz}
    evita = lambda dz: {'x': 'muere', 'w': 'muere', 'z': dz}
    assert con_prima(evita('sigue'), salva_x('sigue')) and not con_prima(salva_x('sigue'), evita('sigue'))
    assert con_prima(salva_x('muere'), evita('muere'))
    d0, d1, u0, u1 = dependen_de_z(indiv), dependen_de_z(con_prima), contra_el_unico(indiv), contra_el_unico(con_prima)
    assert d0 == 0 < d1 and u0 == 0 < u1
    print(f'Que haya conciencia: {len(OPCIONES)} opciones y {len(pares)} pares. Cuando queda alguien en '
          f'las dos, la prima no cambia ningún veredicto. Sin prima, cambiar el destino de z, igual en las '
          f'dos opciones, cambia el veredicto en {d0} casos; con prima, en {d1}. Sin prima, ninguna opción '
          f'sale mejor contra el juicio del único afectado ({u0} casos); con prima, {u1}.')


# 2. El deseo y el tiempo: instantes 0..T-1; todo deseo sentido es una experiencia.
def deseo_y_tiempo(T=4):
    lineas = [(v, d) for v in product((0, 1), repeat=T) for d in product((0, 1), repeat=T)
              if all(v[t] or not d[t] for t in range(T))]
    con_deseo = [(v, d) for v, d in lineas if any(d)]
    assert all(v[t] for v, d in con_deseo for t in range(T) if d[t])
    tarde = sum(not v[0] for v, _ in con_deseo)
    acaba = sum(1 for v, d in con_deseo
                if (u := T - 1 - d[::-1].index(1)) < T - 1 and not any(v[u + 1:]))
    print(f'El deseo y el tiempo: {len(lineas)} historias de {T} instantes en las que todo deseo sentido '
          f'es una experiencia; {len(con_deseo)} tienen algún deseo, y en todas hay experiencia cuando '
          f'ocurre. En {tarde} no la había en el instante 0, y en {acaba} no la hay después del último deseo.')


# 3. Tender a infinito y ser infinito, con los niveles del ejemplo de la v0.14.
def nivel(d, nd):
    return 1 if d == 'molestia' else nd if d == 'dolor' else 3 * (d + 1)


def grave(nd): return lambda a, b: nivel(b, nd) < nivel(a, nd)
def por_suma(nd): return lambda x, y: y[0] * nivel(y[1], nd) < x[0] * nivel(x[1], nd)


def premisas(peor, g, danos, muertes, N=5, M=200):
    cargas = [(n, d) for n in range(1, N + 1) for d in danos]
    return {
        'transitividad': all(peor(a, c) for a, b, c in product(cargas, repeat=3) if peor(a, b) and peor(b, c)),
        'número': all(peor((m, d), (n, d)) for d in danos for n in range(1, N) for m in range(n + 1, N + 1)),
        'gravedad': all(peor((n, a), (n, b)) for a, b in product(danos, repeat=2) if g(a, b)
                        for n in range(1, N + 1)),
        'pasos': all(any(peor((m, f), (n, f + 1)) for m in range(1, M)) for f in muertes[:-1]
                     for n in range(1, N + 1)),
    }


def infinito():
    muertes = list(range(6))
    danos = ['molestia', 'dolor'] + muertes
    p = premisas(por_suma(4), grave(4), danos, muertes)
    assert all(p.values())
    minimo = lambda d, f: next(m for m in range(1, 10 ** 4) if por_suma(4)((m, d), (1, f)))
    molestias = [minimo('molestia', f) for f in range(10)]
    dolores = [minimo('dolor', f) for f in range(10)]
    assert all(any(not por_suma(4)((N, 'molestia'), (1, f)) for f in range(N + 1)) for N in range(1, 101))
    print(f'Tender a infinito: la suma de niveles cumple {", ".join(p)} en la ventana. Para superar a '
          f'una muerte de 1 a 10 unidades hacen falta {molestias} molestias o {dolores} dolores intensos; '
          f'ningún número fijo de molestias, hasta 100, supera a todas las muertes.')
    clase = lambda d: isinstance(d, int)
    for nd in (4, 2):
        separada = not any(grave(nd)(e, d) for d in danos if clase(d) for e in danos if not clase(e))
        cyn = lambda x, y: ((clase(x[1]) and not clase(y[1])) or
                            (clase(x[1]) == clase(y[1]) and (y[0] < x[0] or (y[0] == x[0] and grave(nd)(x[1], y[1])))))
        relevancia = all(not cyn((m, e), (1, d)) for d in danos if clase(d) for e in danos if not clase(e)
                         for m in range(1, 50))
        q = premisas(cyn, grave(nd), danos, muertes)
        fallan = [k for k, v in q.items() if not v]
        assert relevancia and (not fallan) == separada == (nd == 2)
        print(f'Ser infinito con el dolor intenso en el nivel {nd}: las muertes '
              f'{"están" if separada else "no están"} separadas de lo demás. El régimen que decide primero '
              f'si hay una muerte cumple la relevancia y '
              f'{"incumple: " + ", ".join(fallan) if fallan else "las demás premisas"}.')


if __name__ == '__main__':
    conciencia()
    deseo_y_tiempo()
    infinito()
