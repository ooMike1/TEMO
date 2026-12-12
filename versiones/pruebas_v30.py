"""Estudio v0.30 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran modelos pequeños de cada sección del tratado y se comprueban por fuerza bruta,
sin usar las definiciones ni las pruebas de Estudio_v30.
"""
from itertools import product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def domina(x, y):
    # Dominancia entre pares (autonomía, saber): al menos igual en todo y distinto.
    return x != y and y[0] <= x[0] and y[1] <= x[1]


def bueno():
    # Dos perspectivas y tres estados: 0 conocer la verdad, 1 ignorarla y 2 otro.
    pares = [(x, y) for x in range(3) for y in range(3) if x != y]
    una = []  # lo bueno y lo mejor para una perspectiva
    for b, m in product(range(8), range(64)):
        B = [b >> x & 1 for x in range(3)]
        M = {(x, y): m >> i & 1 for i, (x, y) in enumerate(pares)}
        una.append((B, M, all(M[x, y] for x, y in pares if B[x] and not B[y])))
    modelos = con_axioma = mal_menor = sin_nada = 0
    for (B0, M0, a0), (B1, M1, a1) in product(una, repeat=2):
        modelos += 1
        if not (a0 and a1):
            continue
        con_axioma += 1
        for x, y in pares:
            if B0[x] and B1[x] and not B0[y] and not B1[y]:
                assert M0[x, y] and M1[x, y]
        for B, M in ((B0, M0), (B1, M1)):
            if not any(M[x, y] and M[y, x] for x, y in pares):
                assert not any(M[y, x] for x, y in pares if B[x] and not B[y])
        mal_menor += any(M[x, y] and not B[x] and not B[y]
                         for B, M in ((B0, M0), (B1, M1)) for x, y in pares)
        sin_nada += not any(B0 + B1) and M0[0, 1] and M1[0, 1]
    print(f'Lo que da «bueno es mejor»: de {miles(modelos)} modelos con dos perspectivas y tres '
          f'estados, en {miles(con_axioma)} vale «bueno es mejor». En todos ellos, lo bueno para '
          'todos es mejor para todos que lo que no es bueno para nadie, y, si «mejor» no va en los '
          'dos sentidos, nada que no sea bueno supera a algo bueno. En '
          f'{miles(mal_menor)}, algo es mejor que otra cosa sin que ninguna de las dos sea buena; '
          f'en {miles(sin_nada)}, conocer la verdad es mejor que ignorarla para todos y nada es '
          'bueno.')


def ausencia():
    # Cuatro estados en dos parejas: 0 y 1 son un estado y su ausencia; 2 y 3, otro.
    falta = (1, 0, 3, 2)
    valoraciones = fuerte = menor = 0
    for valor in product(range(4), repeat=4):
        valoraciones += 1
        bueno = [valor[x] > valor[falta[x]] for x in range(4)]
        fuerte += all(valor[x] > valor[y] for x in range(4) for y in range(4)
                      if bueno[x] and not bueno[y])
        menor += any(valor[x] > valor[y] and not bueno[x] and not bueno[y]
                     for x in range(4) for y in range(4))
    valor = (5, 6, 1, 0)  # día bueno con dolor y sin él; día malo con café y sin él
    bueno = [valor[x] > valor[falta[x]] for x in range(4)]
    assert bueno[2] and not bueno[0] and valor[0] > valor[2]
    assert not bueno[3] and valor[0] > valor[3]
    print(f'Mejor que su ausencia: de {miles(valoraciones)} maneras de valorar dos estados y sus '
          f'ausencias, con la definición de Brogan lo bueno es mejor que todo lo que no es bueno en '
          f'{miles(fuerte)}, y no en las otras {miles(valoraciones - fuerte)}. En {miles(menor)} hay '
          'un mal menor: algo que no es bueno y es mejor que otra cosa que tampoco lo es.')


def indiferente():
    casos = 0
    for valor in product(range(4), repeat=4):
        for c in range(16):
            bueno = [any(valor[x] > valor[q] for q in range(4) if c >> q & 1) for x in range(4)]
            assert all(valor[x] > valor[y] for x in range(4) for y in range(4)
                       if bueno[x] and not bueno[y])
            casos += 1
    rejilla = list(product(range(3), repeat=2))  # (autonomía, saber)
    conjuntos = fallan = 0
    for c in range(1, 1 << 9):
        bueno = {x: any(domina(x, q) for i, q in enumerate(rejilla) if c >> i & 1)
                 for x in rejilla}
        conjuntos += 1
        fallan += any(bueno[x] and not bueno[y] and not domina(x, y)
                      for x in rejilla for y in rejilla)
    print(f'Mejor que lo indiferente: con una medida común, en {miles(casos)} combinaciones de '
          'valores y estados indiferentes, lo que es mejor que algún estado indiferente es mejor '
          'que todo lo que no lo es. Sin medida común entre autonomía y saber, de '
          f'{miles(conjuntos)} conjuntos de estados indiferentes, en {miles(fallan)} algo bueno no '
          'es mejor que algo que no lo es.')


def supremo():
    ordenes = con_mejor = varios = 0
    for n in range(1, 5):
        pares = [(x, y) for x in range(n) for y in range(n) if x != y]
        for r in range(1 << len(pares)):
            R = {par for i, par in enumerate(pares) if r >> i & 1}  # (x, y): x es mejor que y
            if any(x == z or (x, z) not in R for x, y in R for u, z in R if y == u):
                continue
            ordenes += 1
            sin_superar = [m for m in range(n) if not any((y, m) in R for y in range(n))]
            assert sin_superar
            con_mejor += any(all((m, y) in R for y in range(n) if y != m) for m in range(n))
            varios += len(sin_superar) > 1
    rejilla = list(product(range(1, 4), repeat=2))  # (autonomía, saber)
    conjuntos = sin_mejor = 0
    for c in range(1, 1 << 9):
        S = [rejilla[i] for i in range(9) if c >> i & 1]
        conjuntos += 1
        sin_superar = [m for m in S if not any(domina(y, m) for y in S)]
        assert sin_superar
        sin_mejor += len(sin_superar) > 1
    assert all(not domina(y, x) for x in ((1, 2), (2, 1)) for y in ((1, 2), (2, 1)))
    print(f'El bien supremo: de {miles(ordenes)} maneras de ordenar hasta 4 cosas sin círculos, '
          f'todas tienen algo que nada supera; en {miles(con_mejor)} hay algo mejor que todo lo '
          f'demás, y en {miles(varios)} hay varias cosas que nada supera y ninguna mejor que todas. '
          f'Con autonomía y saber sin medida común, de {miles(conjuntos)} conjuntos de situaciones, '
          f'en {miles(sin_mejor)} no hay ninguna mejor que todas.')


if __name__ == '__main__':
    bueno()
    ausencia()
    indiferente()
    supremo()
    print('Todas las comprobaciones de v0.30 terminaron correctamente.')
