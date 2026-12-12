"""Estudio v0.32 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran modelos pequeños de cada sección del tratado y se comprueban por fuerza bruta,
sin usar las definiciones ni las pruebas de Estudio_v32.
"""
from itertools import product

N = range(3)
PARES = [(x, y) for x in N for y in N if x != y]
CONJUNTOS = [{x for x in N if c >> x & 1} for c in range(8)]
REJILLA = list(product(range(3), repeat=2))  # (autonomía, saber)
NEUTRO = (1, 1)


def miles(n):
    return f'{n:,}'.replace(',', '.')


def domina(x, y):
    # Dominancia entre pares (autonomía, saber): al menos igual en todo y distinto.
    return x != y and y[0] <= x[0] and y[1] <= x[1]


def relaciones():
    # Todas las relaciones «mejor» entre tres cosas: (x, y) quiere decir que x es mejor que y.
    for r in range(1 << len(PARES)):
        yield {par for i, par in enumerate(PARES) if r >> i & 1}


ORDENES = [R for R in relaciones()  # transitivas y sin círculos
           if not any(x == z or (x, z) not in R for x, y in R for u, z in R if y == u)]


def mejores_bienes(K, B, mejor):
    # Bienes conocidos mejores que todos los demás bienes conocidos.
    return [m for m in K if m in B and all(mejor(m, y) for y in K if y in B and y != m)]


def no_superados(K, mejor):
    # Lo mejor conocido: nada de lo conocido es mejor.
    return [m for m in K if not any(mejor(y, m) for y in K)]


def bien_conocido():
    combinaciones = con_bien = sin_mejor = 0
    for R, B, K in product(relaciones(), CONJUNTOS, CONJUNTOS):
        def mejor(x, y):
            return (x, y) in R
        combinaciones += 1
        mejores = mejores_bienes(K, B, mejor)
        assert all(m in B for m in mejores)
        if not K & B:
            assert not mejores
        if all(mejor(x, y) for x in B for y in N if y not in B):  # «bueno es mejor»
            assert all(mejor(m, y) for m in mejores for y in K if y != m)
    for R, B, K in product(ORDENES, CONJUNTOS, CONJUNTOS):
        def mejor(x, y):
            return (x, y) in R
        if not K & B:
            continue
        con_bien += 1
        ordenados = all(mejor(x, y) or mejor(y, x) for x in K & B for y in K & B if x != y)
        mejores = mejores_bienes(K, B, mejor)
        if ordenados:
            assert mejores
        sin_mejor += not mejores
    B = {x for x in REJILLA if domina(x, NEUTRO)}
    conjuntos = con_bienes = sin_rejilla = neutro_igual = 0
    for c in range(1, 1 << 9):
        K = [REJILLA[i] for i in range(9) if c >> i & 1]
        conjuntos += 1
        if not set(K) & B:
            continue
        con_bienes += 1
        mejores = mejores_bienes(K, B, domina)
        sin_rejilla += not mejores
        neutro_igual += any(not domina(m, y) for m in mejores for y in K if y != m)
    assert mejores_bienes([(2, 2), (0, 3)], B, domina) == [(2, 2)] and not domina((2, 2), (0, 3))
    assert not mejores_bienes([(1, 2), (2, 1)], B, domina)
    print(f'El mejor bien conocido: en {miles(combinaciones)} combinaciones de «mejor», bienes y '
          'conocimientos sobre tres cosas, lo mejor en términos objetivos siempre es bueno, no '
          'existe si no se conoce ningún bien y, con «bueno es mejor», supera a todo lo demás '
          f'conocido. Con órdenes sin círculos, de {miles(con_bien)} combinaciones con algún bien '
          'conocido, existe siempre que los bienes conocidos se puedan ordenar, y falta en '
          f'{miles(sin_mejor)}. Sin medida común entre autonomía y saber, de {miles(conjuntos)} '
          f'conjuntos de situaciones conocidas, {miles(con_bienes)} tienen algún bien; en '
          f'{miles(sin_rejilla)} no hay un mejor bien conocido, y en {miles(neutro_igual)} hay uno '
          'que no supera a algo conocido que no es bueno.')


def menos_malo():
    varios = perdido = compartido = sin_orden = difieren = 0
    for R, K in product(ORDENES, CONJUNTOS):
        def mejor(x, y):
            return (x, y) in R
        mejores = no_superados(K, mejor)
        assert mejores or not K
        varios += len(mejores) > 1
        for y, m in R:  # conocer algo mejor quita el puesto, también al saber más
            if y in K:
                assert all(m not in no_superados(K | extra, mejor) for extra in CONJUNTOS)
        for m, y in product(K, N):  # leído como «mejor que todo lo conocido»
            if y not in K and all(mejor(m, z) for z in K if z != m):
                perdido += not mejor(y, m) and not mejor(m, y)
        for M in CONJUNTOS:
            if K and K <= M:  # sólo males conocidos: el menos malo es lo mejor conocido
                assert [m for m in K if not any(mejor(y, m) for y in K if y in M)] == mejores
            compartido += any(m in M for m in mejores) and any(m not in M for m in mejores)
        for B in CONJUNTOS:
            if K & B and all(mejor(x, y) for x in B for y in N if y not in B):  # «bueno es mejor»
                bienes = mejores_bienes(K, B, mejor)
                assert all(m in B for m in mejores) and all(m in mejores for m in bienes)
                if all(mejor(x, y) or mejor(y, x) for x in B for y in B if x != y):
                    assert mejores == bienes
                else:
                    sin_orden += 1
                    difieren += mejores != bienes
            for M in CONJUNTOS:  # «bueno es mejor que malo»
                if K & B and all(mejor(x, y) for x in B for y in M):
                    assert not any(m in M for m in mejores)
    M = {x for x in REJILLA if domina(NEUTRO, x)}
    conjuntos = varios_rejilla = mal_y_neutro = 0
    for c in range(1, 1 << 9):
        K = [REJILLA[i] for i in range(9) if c >> i & 1]
        conjuntos += 1
        mejores = no_superados(K, domina)
        assert mejores
        varios_rejilla += len(mejores) > 1
        mal_y_neutro += any(m in M for m in mejores) and any(m not in M for m in mejores)
    assert no_superados([(1, 0), (0, 3)], domina) == [(1, 0), (0, 3)] and (1, 0) in M
    pares = len(ORDENES) * len(CONJUNTOS)
    print(f'El menos malo: en {miles(pares)} combinaciones de órdenes sin círculos y conocimientos '
          'sobre tres cosas, siempre hay algo mejor conocido si se conoce algo, y lo que deja de '
          f'serlo al conocer algo mejor no vuelve a serlo al saber más. Hay varios en {miles(varios)}. '
          f'Leído como «mejor que todo lo conocido», hay {miles(perdido)} casos en que el puesto se '
          'pierde al conocer algo que no se puede comparar. Con los males, en '
          f'{miles(pares * 8)} combinaciones, si sólo se conocen males, el menos malo es lo mejor '
          'conocido, y un mal comparte el puesto con algo que no es malo en '
          f'{miles(compartido)}. Con los bienes, en otras {miles(pares * 8)}, si vale «bueno es '
          'mejor» y se conoce algún bien, lo mejor conocido es bueno y el mejor bien conocido está '
          'entre lo mejor conocido; si además los bienes se pueden ordenar, coinciden, y si no, '
          f'difieren en {miles(difieren)} de {miles(sin_orden)}. Con bienes y males, en {miles(pares * 64)}, «bueno es mejor que malo» '
          'y un bien conocido bastan para que ningún mal sea lo mejor conocido. Sin medida común, de '
          f'{miles(conjuntos)} conjuntos de situaciones conocidas, todos tienen algo mejor '
          f'conocido; en {miles(varios_rejilla)} hay varios, y en {miles(mal_y_neutro)} un mal '
          'comparte el puesto con algo que no es malo.')


def objetivo():
    valores = range(4)  # 0 no es un bien; 1, 2 y 3 lo son, mejores cuanto mayores
    pares = distintos = 0
    conocimientos = [{v for v in valores if c >> v & 1} for c in range(1, 16)]
    for A, B in product(conocimientos, repeat=2):
        def mejor_de(K):
            return mejores_bienes(K, set(valores) - {0}, lambda x, y: x > y)
        pares += 1
        distintos += mejor_de(A) != mejor_de(B)
    assert mejores_bienes({1}, {1, 2}, lambda x, y: x > y) == [1]
    assert mejores_bienes({0, 1, 2}, {1, 2}, lambda x, y: x > y) == [2]
    for R, B, K in product(ORDENES, CONJUNTOS, CONJUNTOS):
        def mejor(x, y):
            return (x, y) in R
        for m in B & K:
            if all(mejor(m, y) for y in B if y != m):
                assert m in mejores_bienes(K, B, mejor)
        for m in mejores_bienes(K, B, mejor):
            for g in B:
                if mejor(g, m):
                    assert m not in mejores_bienes(K | {g}, B, mejor)
    for n in range(1, 60):  # bienes 0, …, n conocidos: lo mejor es siempre el último
        assert mejores_bienes(range(n + 1), set(range(n + 1)), lambda x, y: x > y) == [n]
    print(f'Objetivo y conocido: de {miles(pares)} pares de conocimientos sobre bienes que valen 1, '
          f'2 y 3, en {miles(distintos)} el mejor bien conocido cambia de uno a otro. El mejor bien, '
          'si se conoce, es siempre el mejor bien conocido, y conocer un bien mejor le quita el '
          'puesto al que lo tenía. Con bienes cada vez mejores, lo mejor conocido es siempre el '
          'último que se conoce.')


if __name__ == '__main__':
    bien_conocido()
    menos_malo()
    objetivo()
    print('Todas las comprobaciones de v0.32 terminaron correctamente.')
