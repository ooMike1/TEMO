"""Estudio v0.23 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Un deber da, para cada menú, el conjunto de opciones que lo cumplen. Un «mejor» R, conjunto de
pares (x, y) con «x es al menos tan buena como y», lo explica si en cada menú lo cumplen exactamente
las opciones que son al menos tan buenas como todas las del menú. Aquí los menús son conjuntos y
todo se calcula por enumeración, no con las listas ni las pruebas de Estudio_v23.
"""
from itertools import combinations, product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def menus(X):
    return [frozenset(c) for k in range(1, len(X) + 1) for c in combinations(sorted(X), k)]


def partes(M):
    return [frozenset(c) for k in range(len(M) + 1) for c in combinations(sorted(M), k)]


def mejores(R, M):
    return frozenset(x for x in M if all((x, y) in R for y in M))


def alfa(D):
    return all(D[T] & S <= D[S] for S in D for T in D if S <= T)


def beta(D):
    return all(not (D[S] & D[T]) or D[S] <= D[T] for S in D for T in D if S <= T)


def gamma(D):
    return all(x in D[M] for M in D for x in M
               if all(x in D[frozenset((x, y))] for y in M))


def revelado(D, X):
    return {(x, y) for x in X for y in X if x in D[frozenset((x, y))]}


def transitiva(R, X):
    return all((x, z) in R for x in X for y in X for z in X if (x, y) in R and (y, z) in R)


def total(R, X):
    return all((x, y) in R or (y, x) in R for x in X for y in X)


def deber_de(R, Ms):
    return {M: mejores(R, M) for M in Ms}


def clave(D, Ms):
    return tuple(D[M] for M in Ms)


def relaciones(X):
    pares = [(x, y) for x in X for y in X]
    for bits in product((0, 1), repeat=len(pares)):
        yield frozenset(p for p, b in zip(pares, bits) if b)


def preordenes_totales(X):
    """Cada preorden total sale de dar a cada opción un rango; se quitan los repetidos."""
    vistos = set()
    for rangos in product(range(len(X)), repeat=len(X)):
        r = dict(zip(X, rangos))
        R = frozenset((x, y) for x in X for y in X if r[x] <= r[y])
        if R not in vistos:
            vistos.add(R)
            yield R


def coherentes(X):
    """Deberes que pueden cumplirse y cumplen alfa y beta, por búsqueda con poda."""
    Ms = sorted(menus(X), key=len)
    menores = {T: [S for S in Ms if S < T] for T in Ms}
    D, salida = {}, []

    def paso(i):
        if i == len(Ms):
            salida.append(dict(D))
            return
        T = Ms[i]
        for C in partes(T):
            if C and all(C & S <= D[S] and (not (D[S] & C) or D[S] <= C) for S in menores[T]):
                D[T] = C
                paso(i + 1)
                del D[T]

    paso(0)
    return salida


def del_deber_a_lo_mejor():
    X = (0, 1, 2)
    Ms = menus(X)
    por_deber = {}
    for R in relaciones(X):
        por_deber.setdefault(clave(deber_de(R, Ms), Ms), []).append(R)
    todos = [dict(zip(Ms, Cs)) for Cs in product(*(partes(M) for M in Ms))]
    cumplibles = [D for D in todos if all(D[M] for M in Ms)]
    assert (len(todos), len(cumplibles)) == (4096, 189)
    explicables = 0
    for D in todos:
        hay = clave(D, Ms) in por_deber
        assert hay == (alfa(D) and gamma(D))
        explicables += hay
    coherentes3 = 0
    for D in cumplibles:
        Rs = por_deber.get(clave(D, Ms), [])
        con_transitiva = any(transitiva(R, X) for R in Rs)
        assert con_transitiva == (alfa(D) and beta(D))
        if Rs:
            assert Rs == [frozenset(revelado(D, X))]
        if con_transitiva:
            coherentes3 += 1
            assert total(Rs[0], X)
    no_unico = sum(1 for Rs in por_deber.values() if len(Rs) > 1)
    assert no_unico > 0
    ida_vuelta = 0
    for R in preordenes_totales(X):
        D = deber_de(R, Ms)
        assert all(D[M] for M in Ms) and alfa(D) and beta(D) and revelado(D, X) == R
        ida_vuelta += 1
    assert coherentes3 == ida_vuelta == 13
    print(f'Tres opciones: {miles(len(todos))} deberes, {explicables} explicados por algún «mejor», '
          f'justo los que cumplen alfa y gamma.')
    print(f'De los {len(cumplibles)} que pueden cumplirse, {coherentes3} tienen un «mejor» transitivo, '
          'justo los que cumplen alfa y beta; es único y es el de los pares.')
    print(f'Sin poder cumplirse, {no_unico} deberes tienen más de un «mejor»; '
          f'los {ida_vuelta} preórdenes totales vuelven a sí mismos.')
    for n, esperado in ((4, 75), (5, 541)):
        X = tuple(range(n))
        Ms = menus(X)
        a = {clave(D, Ms) for D in coherentes(X)}
        b = {clave(deber_de(R, Ms), Ms) for R in preordenes_totales(X)}
        assert a == b and len(a) == esperado
        print(f'{n} opciones: {len(a)} deberes coherentes que pueden cumplirse, '
              'los mismos que dan los preórdenes totales.')


def reglas():
    X = list(product(range(3), repeat=2))
    Ms = menus(X)
    domina = lambda y, x: x[0] <= y[0] and x[1] <= y[1] and x != y
    def maximiza(f):
        return {M: frozenset(x for x in M if f(x) == max(map(f, M))) for M in Ms}
    for nombre, f in (('la suma', sum), ('lo que se garantiza', min)):
        D = maximiza(f)
        assert all(D[M] for M in Ms) and alfa(D) and beta(D)
        assert revelado(D, X) == {(x, y) for x in X for y in X if f(y) <= f(x)}
        print(f'Con {nombre}, en {miles(len(Ms))} menús: alfa y beta; se lee la propia valoración.')
    P = {M: frozenset(x for x in M if not any(domina(y, x) for y in M)) for M in Ms}
    R = revelado(P, X)
    assert all(P[M] for M in Ms) and alfa(P) and gamma(P) and not beta(P)
    assert R == {(x, y) for x in X for y in X if not domina(y, x)}
    fallos = sum(1 for S in Ms for T in Ms if S <= T and P[S] & P[T] and not P[S] <= P[T])
    sin_trans = [(x, y, z) for x in X for y in X for z in X
                 if (x, y) in R and (y, z) in R and (x, z) not in R]
    incomparables = sum(1 for x, y in combinations(X, 2) if not domina(x, y) and not domina(y, x))
    assert fallos and sin_trans and incomparables
    print(f'No desperdiciar: alfa y gamma; beta falla en {miles(fallos)} pares de menús; '
          f'«no ser superada» falla la transitividad en {len(sin_trans)} ternas; '
          f'{incomparables} pares sin comparar.')


def sin_saber(n_max=100):
    casos = 0
    for N in range(2, 13):
        actos = {'A': (N, 0), 'B': (0, N), 'ninguno': (N - 1, N - 1)}
        orden = lambda v: {(a, b) for a in actos for b in actos if v(actos[b]) <= v(actos[a])}
        enA, enB = orden(lambda a: a[0]), orden(lambda a: a[1])
        assert orden(min) not in (enA, enB)
        for n in range(1, n_max + 1):
            for k in range(n + 1):
                media = orden(lambda a: k * a[0] + (n - k) * a[1])
                assert (media == enA) == (k * N > n * (N - 1))
                assert (media == enB) == ((n - k) * N > n * (N - 1))
                casos += 1
    print(f'Mineros: lo que se garantiza no coincide con lo mejor en ningún estado; en {miles(casos)} '
          'casos con 2 a 12 mineros, la media coincide con lo mejor en A si y sólo si la '
          'probabilidad de A pasa de (N-1)/N, y en B si no llega a 1/N.')


def cortesia():
    X = ('pera1', 'pera2', 'manzana1', 'manzana2')
    clase = lambda f: f[:-1]
    ultima = lambda M, x: not any(y != x and clase(y) == clase(x) for y in M)
    Ms = menus(X)
    D = {M: frozenset(x for x in M if not ultima(M, x) or all(ultima(M, y) for y in M)) for M in Ms}
    assert all(D[M] for M in Ms)
    fallos = sum(1 for S in Ms for T in Ms if S <= T and not D[T] & S <= D[S])
    ninguno = not any(deber_de(R, Ms) == D for R in relaciones(X))
    con_desc = all(D[M] == frozenset(x for x in M if all(not ultima(M, x) or ultima(M, y) for y in M))
                   for M in Ms)
    assert fallos and ninguno and con_desc
    print(f'Cortesía: puede cumplirse; alfa falla en {fallos} pares de bandejas; ninguna de las '
          f'{miles(2 ** 16)} relaciones entre frutas la explica; descrita la fruta por si es la '
          'última de su clase, sí.')


def ciclo_y_contexto():
    X = ('a', 'b', 'c')
    Ms = menus(X)
    gana = {frozenset('ab'): 'b', frozenset('bc'): 'c', frozenset('ac'): 'a'}
    por_deber = {clave(deber_de(R, Ms), Ms) for R in relaciones(X)}
    vistos = 0
    for Cs in product(*(partes(M) for M in Ms)):
        D = dict(zip(Ms, Cs))
        if all(D[M] for M in Ms) and all(D[M] == {g} for M, g in gana.items()):
            assert not alfa(D) and clave(D, Ms) not in por_deber
            vistos += 1
    assert vistos == 7
    contexto = 0
    for Cs in product(*(partes(M) for M in Ms)):
        D = dict(zip(Ms, Cs))
        R = lambda a, b: a[1] in D[a[0]]
        assert all(D[M] == frozenset(x for x in M if all(R((M, x), (M, y)) for y in M)) for M in Ms)
        contexto += 1
    print(f'Ciclo de la v0.10: los {vistos} deberes que respetan los pares incumplen alfa y '
          f'ningún «mejor» los explica. Con el menú en la descripción, los {miles(contexto)} '
          'deberes de tres opciones tienen un «mejor».')


if __name__ == '__main__':
    del_deber_a_lo_mejor()
    reglas()
    sin_saber()
    cortesia()
    ciclo_y_contexto()
    print('Todas las comprobaciones de v0.23 terminaron correctamente.')
