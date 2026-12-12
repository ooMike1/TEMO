"""Estudio v0.21 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Quien elige tiene varias opciones. De cada una cree un valor y cada una tiene un valor real; su fin
los puntúa. Elige cualquier opción que, según lo que cree, ninguna otra supera. Aquí la elección se
calcula con el máximo, no con la relación de Estudio_v20/Saber.lean.
"""
from fractions import Fraction
from itertools import product

BIEN = lambda e: e
DANO = lambda e: -e


def miles(n):
    return f'{n:,}'.replace(',', '.')


def listas(elementos, desde, hasta):
    for k in range(desde, hasta + 1):
        yield from product(elementos, repeat=k)


def elegidas(fin, ops):
    mejor = max(fin(c) for c, _ in ops)
    return [o for o in ops if fin(o[0]) == mejor]


def domina(e):
    return all(a <= d for a, d in e) and any(a < d for a, d in e)


def juicio(K=3, valores=range(-2, 3)):
    casos = pierde = 0
    for ops in listas(list(product(valores, repeat=2)), 1, K):
        for fin in (BIEN, DANO):
            verdad = [(r, r) for _, r in ops]
            mejor = max(fin(r) for _, r in ops)
            for _, r in ops:
                assert fin(r) <= mejor
                assert (fin(r) < mejor) == ((r, r) not in elegidas(fin, verdad))
                casos += 1
                pierde += fin(r) < mejor
    print(f'Juicio: en {miles(casos)} casos con hasta {K} opciones, quedarse con una opción sabiendo toda la verdad '
          f'nunca es mejor para el propio fin que lo que se juzga mejor, y es peor en los {miles(pierde)} en que '
          f'no es de las mejores.')


def aspectos(valores=range(-2, 3)):
    fines = [lambda o, a=a, b=b: a * o[0] + b * o[1] for a, b in product(range(4), repeat=2)]
    fines += [lambda o: min(o), lambda o: max(o)]
    pares = mixtos = 0
    for x, y in product(product(valores, repeat=2), repeat=2):
        todo = x[0] <= y[0] and x[1] <= y[1]
        assert all(f(x) <= f(y) for f in fines) == todo
        if y[0] > x[0] and y[1] < x[1]:
            mixtos += 1
            assert any(f(x) > f(y) for f in fines) and any(f(y) > f(x) for f in fines)
        pares += 1
    assert (2 + 3, 3 + 0) == (5, 3)
    print(f'Aspectos: en {miles(pares)} pares de opciones con dos aspectos, todos los {len(fines)} fines monótonos '
          f'probados prefieren o igualan la otra opción sólo si no es peor en ningún aspecto. En los '
          f'{miles(mixtos)} pares en que es mejor en el primero y peor en el segundo, unos fines prefieren cada una.')


def revision(K=3, valores=range(-2, 3)):
    cambios = 0
    for ops in listas(list(product(valores, repeat=2)), 1, K):
        for fin in (BIEN, DANO):
            for y in elegidas(fin, ops):
                for x in ops:
                    if fin(y[1]) < fin(x[1]):
                        assert fin(y[1]) < fin(y[0]) or fin(x[0]) < fin(x[1])
                        cambios += 1
    comunes = 0
    for reales in listas(valores, 1, K):
        for d in valores:
            for fin, signo in ((BIEN, 1), (DANO, -1)):
                ops = [(r + signo * d, r) for r in reales]
                assert all(fin(c) == fin(r) + d for c, r in ops)
                for x in elegidas(fin, ops):
                    assert all(fin(r) <= fin(x[1]) for _, r in ops)
                    assert all(fin(c) - (fin(x[0]) - fin(x[1])) <= fin(x[1]) for c, _ in ops)
                comunes += 1
    print(f'Revisión: en {miles(cambios)} casos en que lo que se elige vale de verdad menos que otra opción, la '
          f'elegida está sobrestimada o la otra, subestimada. En {miles(comunes)} problemas con un error común, '
          f'lo elegido es ya lo mejor de verdad, y descontar a todas el error de la elegida no cambia la elección.')


def reglas(reales=range(5), errores=range(4)):
    modelos = {
        'común': [(e, e) for e in errores],
        'propio': list(product(errores, repeat=2)),
        'exacta la nueva': [(e, 0) for e in errores],
    }
    filas = {}
    for nombre, pares in modelos.items():
        cambia = empeora = mejora = 0
        for (ra, rb), (ea, eb) in product(product(reales, repeat=2), pares):
            if ra + ea > rb + eb and rb + eb > ra:
                cambia += 1
                empeora += rb < ra
                mejora += rb > ra
        filas[nombre] = (cambia, Fraction(empeora, cambia), Fraction(mejora, cambia))
    assert filas['común'][1] == 1 and filas['exacta la nueva'][1] == 0 and filas['exacta la nueva'][2] == 1
    assert 0 < filas['propio'][1] < 1
    f = lambda q: f'{float(q) * 100:.0f} %'
    print(f'Reglas: con dos opciones, valores reales de {reales.start} a {reales.stop - 1} y errores de '
          f'{errores.start} a {errores.stop - 1}, se cuentan los casos en que quien elige A se entera de lo que vale '
          f'y B pasa a parecerle mejor. Si el error es común, cambiar empeora en el {f(filas["común"][1])} de '
          f'{miles(filas["común"][0])} casos. Si cada opción tiene su propio error, empeora en el '
          f'{f(filas["propio"][1])} y mejora en el {f(filas["propio"][2])} de {miles(filas["propio"][0])}. Si la '
          f'estimación de B era exacta, mejora en el {f(filas["exacta la nueva"][2])} de '
          f'{miles(filas["exacta la nueva"][0])}.')
    return filas


def transmitir(regla, G, L, r):
    return [(0, (G if b else -L) if regla[s] else 0) for s, b in r]


def tentacion(N=4, senales=(0, 1), valores=range(1, 4)):
    reglas_ = [dict(zip(senales, v)) for v in product((False, True), repeat=len(senales))]
    parecidos = calmas = sumas = 0
    for r in listas(list(product(senales, (True, False))), 0, N):
        cambios = {s for s, b in r if b}
        tentaciones = {s for s, b in r if not b}
        for G, L in product(valores, repeat=2):
            if cambios and all(s in tentaciones for s in cambios):
                assert not any(domina(transmitir(regla, G, L, r)) for regla in reglas_)
                parecidos += 1
            siempre = transmitir({s: True for s in senales}, G, L, r)
            assert (sum(d for _, d in siempre) > 0) == (sum(not b for _, b in r) * L < sum(b for _, b in r) * G)
            sumas += 1
            for w in range(G):
                calma = [(0, (G - w) if b else 0) for _, b in r]
                assert domina(calma) == any(b for _, b in r)
                calmas += 1
    print(f'Tentación: en {miles(parecidos)} casos de hasta {N} episodios en que cada cambio real se siente igual '
          f'que alguna tentación, ninguna de las {len(reglas_)} reglas que dependen de lo que se siente domina a '
          f'mantener la resolución. En {miles(sumas)} casos, seguir siempre lo que se siente gana en total sólo si G '
          f'por los cambios reales supera a L por las tentaciones. En {miles(calmas)}, esperar a la calma domina a '
          f'mantener si hay algún cambio real.')


def compromiso(G=range(1, 5), L=range(0, 5), C=range(-2, 7)):
    casos = 0
    for g, l in product(G, L):
        for c in C:
            e = [(0, g - c), (0, c - l)]
            assert domina(e) == (l <= c <= g and l < g)
            assert (0 < (g - c) + (c - l)) == (l < g)
            casos += 1
        assert any(domina([(0, g - c), (0, c - l)]) for c in C) == (l < g)
        assert domina([(0, g), (0, -l)]) == (l == 0)
    print(f'Compromiso: en {miles(casos)} casos, la vía personal aprueba romper una promesa sólo si la '
          f'compensación cubre el daño de quien confió y la ganancia lo supera; sin compensación, sólo si no le '
          f'quita nada. La suma lo aprueba si la ganancia supera al daño, pague o no.')


if __name__ == '__main__':
    juicio()
    aspectos()
    revision()
    reglas()
    tentacion()
    compromiso()
