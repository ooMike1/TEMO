"""Estudio v0.31 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran modelos pequeños de cada sección del tratado y se comprueban por fuerza bruta,
sin usar las definiciones ni las pruebas de Estudio_v31.
"""
from itertools import combinations, product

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


def bueno_es_mejor(R, B):
    return all((x, y) in R for x in B for y in N if y not in B)


def mejor_que_malo(R, B, M):
    return all((x, y) in R for x in B for y in M)


def absolutos(K, comparable, M, mejor):
    # Lo conocido frente a lo cual todo lo demás conocido y comparable es malo o peor.
    return [m for m in K if all(y in M or mejor(m, y) for y in K if y != m and comparable(m, y))]


def lo_mejor():
    menus = [set(c) for k in range(1, 4) for c in combinations(N, k)]
    modelos = con_axioma = mal_menor = definicion = solo_dos = supremo = 0
    for R, B in product(relaciones(), CONJUNTOS):
        modelos += 1
        axioma = all(x in B for x, _ in R)
        menor = any(x not in B and y not in B for x, y in R)
        assert not (axioma and menor)
        con_axioma += axioma
        mal_menor += menor
        if axioma and (0, 1) in R:  # 0 conocer la verdad, 1 ignorarla
            assert 0 in B
        if axioma and bueno_es_mejor(R, B) and len(B) < 3:
            assert B == {x for x, _ in R}
            definicion += 1

        def vale(admitidos):
            return all(m in B for S in admitidos for m in S
                       if all((m, y) in R for y in S if y != m))
        assert vale(menus) == (B == set(N))
        assert vale([S for S in menus if len(S) > 1]) == axioma
        solo_dos += vale([S for S in menus if len(S) > 1]) and B != set(N)
        if bueno_es_mejor(R, B) and B and not any((y, x) in R for x, y in R):
            mejores = [m for m in N if all((m, y) in R for y in N if y != m)]
            assert all(m in B for m in mejores)
            supremo += bool(mejores)
    print(f'Lo mejor es bueno: de {miles(modelos)} modelos con tres cosas, en '
          f'{miles(con_axioma)} todo lo que es mejor que algo es bueno, y en ninguno de ellos hay un '
          'mal menor, algo que no es bueno y es mejor que otra cosa que tampoco lo es; lo hay en '
          f'{miles(mal_menor)} de los demás. Con «bueno es mejor» y algo '
          f'que no es bueno, en los {miles(definicion)} modelos con los dos axiomas «bueno» coincide '
          'con «mejor que algo». Si lo mejor de cada menú es bueno y hay menús de una sola opción, '
          'todo es bueno; con menús de al menos dos, equivale a la primera lectura, y en '
          f'{miles(solo_dos)} modelos vale sin que todo sea bueno. Con «bueno es mejor», asimetría '
          f'y algo bueno, lo mejor de todo es bueno en los {miles(supremo)} modelos que lo tienen.')


def bueno_malo():
    modelos = con_axioma = mas_debil = menor = con_neutro = verdad_mala = 0
    for R, B, M in product(relaciones(), CONJUNTOS, CONJUNTOS):
        modelos += 1
        axioma = mejor_que_malo(R, B, M)
        if bueno_es_mejor(R, B) and not (B & M):
            assert axioma
        if not axioma:
            continue
        con_axioma += 1
        assert not (B & M)
        mas_debil += not bueno_es_mejor(R, B)
        menor += any(x in M and y in M for x, y in R)
        con_neutro += len(B | M) < 3
        verdad_mala += (0, 1) in R and 0 in M and not B  # 0 conocer la verdad, 1 ignorarla
    for R, n in product(ORDENES, N):
        assert mejor_que_malo(R, {x for x in N if (x, n) in R}, {y for y in N if (n, y) in R})
    puntos = falla_bem = 0
    for n in REJILLA:
        B = {x for x in REJILLA if domina(x, n)}
        M = {y for y in REJILLA if domina(n, y)}
        assert all(domina(x, y) for x in B for y in M)
        puntos += 1
        falla_bem += any(not domina(x, y) for x in B for y in REJILLA if y not in B)
    falta = (1, 0, 3, 2)  # cada estado y su ausencia
    valoraciones = fallan = 0
    for valor in product(range(4), repeat=4):
        valoraciones += 1
        B = [x for x in range(4) if valor[x] > valor[falta[x]]]
        M = [x for x in range(4) if valor[x] < valor[falta[x]]]
        fallan += any(valor[x] <= valor[y] for x in B for y in M)
    valor = (5, 6, 1, 0)  # día bueno con dolor y sin él; día malo con café y sin él
    assert valor[2] > valor[3] and valor[0] < valor[1] and valor[2] < valor[0]
    print(f'Bueno es mejor que malo: de {miles(modelos)} modelos con tres cosas, el axioma vale en '
          f'{miles(con_axioma)}, y en ninguno hay algo bueno y malo a la vez. Siempre que vale '
          '«bueno es mejor» y lo malo no es bueno, vale también este; en '
          f'{miles(mas_debil)} vale este y no aquel. En {miles(menor)} hay un mal menor, en '
          f'{miles(con_neutro)} algo que no es bueno ni malo, y en {miles(verdad_mala)} conocer la '
          'verdad es mejor que ignorarla, es malo y nada es bueno. Con un punto neutro, el axioma '
          f'vale en los {len(ORDENES)} órdenes transitivos y, sin medida común entre autonomía y '
          f'saber, en los {puntos} puntos neutros posibles; en {falla_bem} de ellos falla «bueno es '
          f'mejor». Con la definición de Brogan, de {miles(valoraciones)} valoraciones, el axioma '
          f'falla en {miles(fallan)}.')


def absoluto():
    combinaciones = existe = sin_mejor = tragicos = fallos = 0
    for R, c, M, B in product(ORDENES, range(8), CONJUNTOS, CONJUNTOS):
        C = {p for i, p in enumerate(combinations(N, 2)) if c >> i & 1}

        def comparable(x, y):
            return (min(x, y), max(x, y)) in C

        def mejor(x, y):
            return (x, y) in R
        empates = any((x, y) not in R and (y, x) not in R for x, y in C)
        bmm, bem, excluye = mejor_que_malo(R, B, M), bueno_es_mejor(R, B), not (B & M)
        siempre = True
        for K in CONJUNTOS:
            combinaciones += 1
            mejores = absolutos(K, comparable, M, mejor)
            if K and not empates:
                assert mejores
                existe += 1
            sin_mejor += bool(K) and not mejores
            if K <= M:
                assert mejores == sorted(K)
                tragicos += bool(K)
            if bmm:
                for m in K & B:
                    estricto = all(mejor(m, y) for y in K if y != m and comparable(m, y))
                    assert (m in mejores) == estricto
            for m in mejores:
                if excluye and any(g == m or comparable(m, g) for g in K & B):
                    assert not bem or m in B
                    assert not bmm or m not in M
            falla = [m for m in mejores if m not in B]
            if bem and excluye and falla:
                assert not any(g == m or comparable(m, g) for m in falla for g in K & B)
                fallos += 1
            siempre &= not falla
        if siempre:
            assert B == set(N)
    muertes = {(x, y) for x in N for y in N if x < y}
    assert absolutos([0, 1, 2], lambda x, y: True, {1, 2}, lambda x, y: (x, y) in muertes) == [0]
    assert absolutos([1, 2], lambda x, y: True, {1, 2}, lambda x, y: (x, y) in muertes) == [1, 2]
    assert absolutos([1, 2], lambda x, y: True, set(), lambda x, y: (x, y) in muertes) == [1]
    valoraciones = empatadas = 0
    for valor in product(range(3), repeat=3):
        valoraciones += 1
        mejores = absolutos(N, lambda x, y: True, {x for x in N if valor[x] == 0},
                            lambda x, y: valor[x] > valor[y])
        arriba = max(valor)
        assert (not mejores) == (arriba > 0 and valor.count(arriba) > 1)
        empatadas += not mejores
    B = {x for x in REJILLA if domina(x, NEUTRO)}
    M = {x for x in REJILLA if domina(NEUTRO, x)}
    conjuntos = sin_comparar = vacio = no_bueno = malo = 0
    for c in range(1, 1 << 9):
        K = [REJILLA[i] for i in range(9) if c >> i & 1]
        conjuntos += 1
        todos = absolutos(K, lambda x, y: True, M, domina)
        comparables = absolutos(K, lambda x, y: domina(x, y) or domina(y, x), M, domina)
        assert comparables
        vacio += not todos
        no_bueno += any(m not in B for m in comparables)
        malo += any(m in M for m in comparables)
    assert not absolutos([(1, 2), (2, 1)], lambda x, y: True, M, domina)
    assert absolutos([(1, 0), (0, 3)], lambda x, y: domina(x, y) or domina(y, x), M,
                     domina) == [(1, 0), (0, 3)]
    assert (1, 0) in M and (1, 0) not in B and (0, 3) not in M | B
    print(f'Lo mejor en términos absolutos: en {miles(combinaciones)} combinaciones de órdenes, '
          'comparaciones, males, bienes y conocimientos sobre tres cosas, hay algo mejor en términos '
          f'absolutos en las {miles(existe)} que conocen algo y no tienen empates; con empates, falta '
          f'en {miles(sin_mejor)}. Si todo lo conocido es malo, lo es cualquiera, en '
          f'{miles(tragicos)}. Con «bueno es mejor», asimetría y nada bueno y malo a la vez, «lo mejor '
          f'es bueno» falla en {miles(fallos)}, y en todas ellas no se conoce nada bueno comparable. '
          'Si debe valer se sepa lo que se sepa, todo es bueno. Con una medida común, de '
          f'{miles(valoraciones)} valoraciones, en {miles(empatadas)} no hay nada mejor en términos '
          'absolutos, siempre por un empate arriba. Sin medida común entre autonomía y saber, de '
          f'{miles(conjuntos)} conjuntos de situaciones conocidas, si todo cuenta como comparable, '
          f'en {miles(vacio)} no hay nada mejor en términos absolutos; si sólo cuenta lo comparable, '
          f'siempre lo hay, pero en {miles(no_bueno)} algo así no es bueno y en {miles(malo)} es '
          'malo.')


if __name__ == '__main__':
    lo_mejor()
    bueno_malo()
    absoluto()
    print('Todas las comprobaciones de v0.31 terminaron correctamente.')
