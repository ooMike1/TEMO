"""Estudio v0.29 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran modelos pequeños de cada sección del tratado y se comprueban por fuerza bruta,
sin usar las definiciones ni las pruebas de Estudio_v29.
"""
from itertools import product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def favorece(h, a, o):
    """El resultado o es más frecuente, en proporción, con la hipótesis h que con la a."""
    return a[o] * sum(h) < h[o] * sum(a)


def axiomas():
    # Dos perspectivas, dos frases y tres estados: conocer la frase 0, conocer la 1 e ignorar.
    pares = [(x, y) for x in range(3) for y in range(3) if x != y]
    conocer = [pares.index((s, 2)) for s in range(2)]  # par «conocer s, ignorar»
    modelos = primero = ambos = sin_bien = para_alguien = 0
    for verdad, mejor in product(range(16), range(1 << 12)):
        modelos += 1
        objetivas = [s for s in range(2) if verdad >> s & 1 and verdad >> (2 + s) & 1]
        if not objetivas:
            continue
        primero += 1
        es_mejor = [[mejor >> (6 * p + i) & 1 for i in range(6)] for p in range(2)]
        bien = any(es_mejor[0][i] and es_mejor[1][i] for i in range(6))
        if all(es_mejor[p][conocer[s]] for s in objetivas for p in range(2)):
            ambos += 1
            assert bien
        if not bien:
            sin_bien += 1
            para_alguien += any(es_mejor[p][conocer[s]] for s in objetivas for p in range(2))
    print(f'Los dos axiomas: de {miles(modelos)} modelos con dos perspectivas, dos frases y tres '
          f'estados, en {miles(primero)} hay una verdad para todos. En {miles(ambos)} vale además '
          f'el segundo axioma, y en todos ellos hay un bien objetivo. En {miles(sin_bien)} hay una '
          f'verdad para todos y ningún bien objetivo; en {miles(para_alguien)} de ellos, conocer esa '
          'verdad es mejor para alguien.')


def refina(a, b):
    return all(any(set(c) <= set(d) for d in b) for c in a)


def promedio():
    maneras = [[[0], [1], [2]], [[0, 1], [2]], [[0, 2], [1]], [[1, 2], [0]], [[0, 1, 2]]]
    casos = sube = empeora = 0
    for peso in product(range(3), repeat=3):
        for valor in product(product(range(3), repeat=3), repeat=2):
            def espera(a, celda):
                return sum(peso[w] * valor[a][w] for w in celda)
            sin_saber = max(range(2), key=lambda a: espera(a, range(3)))
            base = espera(sin_saber, range(3))
            totales = []
            for celdas in maneras:
                elige = [max(range(2), key=lambda a: espera(a, c)) for c in celdas]
                total = sum(espera(e, c) for e, c in zip(elige, celdas))
                assert total >= base
                casos += 1
                sube += total > base
                empeora += any(peso[w] and valor[e][w] < valor[sin_saber][w]
                               for e, c in zip(elige, celdas) for w in c)
                totales.append(total)
            for (a, ta), (b, tb) in product(zip(maneras, totales), repeat=2):
                assert not refina(a, b) or ta >= tb
    print(f'Qué significa «mejor»: en {miles(casos)} problemas con tres mundos, dos actos y cinco '
          'maneras de saber, saber nunca baja lo que se espera, y saber más nunca espera menos que '
          f'saber menos. En {miles(sube)} sube lo esperado. En {miles(empeora)}, saber empeora el '
          'resultado en algún mundo posible.')


def imponer():
    situaciones = list(product(range(1, 4), repeat=2))  # (autonomía, saber)
    cierre = {(x, y) for x in situaciones for y in situaciones
              if (x[1] == y[1] and y[0] < x[0]) or (x[0] == y[0] and y[1] < x[1])}
    while nuevos := {(x, z) for x, y in cierre for u, z in cierre if y == u} - cierre:
        cierre |= nuevos
    domina = {(x, y) for x in situaciones for y in situaciones
              if x != y and y[0] <= x[0] and y[1] <= x[1]}
    assert cierre == domina
    callar, imponer_, aceptar = (2, 1), (1, 2), (2, 2)
    assert (imponer_, callar) not in cierre and (callar, imponer_) not in cierre
    assert (aceptar, callar) in cierre and (aceptar, imponer_) in cierre
    mejor = peor = empate = 0
    for pa, ps in product(range(1, 5), repeat=2):
        def valor(x):
            return pa * x[0] + ps * x[1]
        mejor += valor(imponer_) > valor(callar)
        peor += valor(imponer_) < valor(callar)
        empate += valor(imponer_) == valor(callar)
        assert valor(aceptar) > max(valor(callar), valor(imponer_))
    print(f'Imponer la verdad: en {len(situaciones)} situaciones, lo que se sigue de las dos '
          f'premisas y la transitividad es exactamente la dominancia, {len(domina)} pares, y no '
          f'compara imponer con callar. Con {mejor + peor + empate} regímenes de pesos, imponer es '
          f'mejor en {mejor}, peor en {peor} e igual en {empate}; ofrecer la verdad y que se acepte '
          'es mejor que las dos en todos.')


def explicar():
    vectores = list(product(range(4), repeat=3))
    pares = con_favor = 0
    for h, a in product(vectores, repeat=2):
        pares += 1
        if all(a[o] * sum(h) <= h[o] * sum(a) for o in range(3)):
            assert all(a[o] * sum(h) == h[o] * sum(a) for o in range(3))
        if any(favorece(h, a, o) for o in range(3)):
            con_favor += 1
            assert any(favorece(a, h, o) for o in range(3))
    casos = 0
    for dios, realismo, nada in product(range(6), repeat=3):
        casos += 1
        assert favorece((dios, 0), (realismo, nada), 0) == (dios > 0 and nada > 0)
        assert not favorece((dios, 0), (realismo, 0), 0)
    indiferencia = (1, 2, 1)  # sólo bien, mezcla, sólo mal
    assert favorece(indiferencia, (3, 1, 0), 1) and favorece((3, 1, 0), indiferencia, 0)
    assert favorece((0, 1, 0), indiferencia, 1) and favorece(indiferencia, (0, 1, 0), 0)
    dioses = [d for d in vectores if sum(d)]
    a_favor = en_contra = a_la_vez = 0
    for d in dioses:
        if favorece(d, indiferencia, 1):
            a_favor += 1
            assert any(favorece(indiferencia, d, o) for o in (0, 2))
            a_la_vez += favorece(d, indiferencia, 0)
        en_contra += favorece(indiferencia, d, 1)
    print(f'El bien y el mal como indicios: en {miles(pares)} pares de hipótesis sobre tres '
          f'resultados, ninguna encaja mejor que otra con todos; en los {miles(con_favor)} en que '
          f'algún resultado favorece a una, otro favorece a la otra. En {casos} repartos de casos, que '
          'haya valores objetivos favorece a Dios frente a una teoría sin valores exactamente cuando '
          'hay casos de los dos, y nunca frente a un realismo sin Dios. '
          f'De {len(dioses)} maneras de repartir los mundos de Dios, el mundo mezclado lo favorece '
          f'frente a la indiferencia en {a_favor} y lo desfavorece en {en_contra}; en las {a_favor} '
          f'primeras, otro mundo lo desfavorece, y en {a_la_vez} un mundo sólo bueno también lo '
          'favorece, a costa de uno sólo malo.')


if __name__ == '__main__':
    axiomas()
    promedio()
    imponer()
    explicar()
    print('Todas las comprobaciones de v0.29 terminaron correctamente.')
