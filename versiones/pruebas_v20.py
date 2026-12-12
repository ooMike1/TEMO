"""Estudio v0.20 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Quien elige tiene varias opciones. De cada una cree un efecto sobre otro, y cada una tiene un
efecto real. Su fin puntúa los efectos: quien quiere el bien prefiere el mayor y quien quiere
dañar, el menor. Elige cualquier opción que, según lo que cree, ninguna otra supera. Aquí la
elección se calcula con el máximo, no con la relación de Estudio_v20/Saber.lean.
"""
from fractions import Fraction
from itertools import product
from math import comb

BIEN = lambda e: e
DANO = lambda e: -e
IGUAL = lambda e: 0


def miles(n):
    return f'{n:,}'.replace(',', '.')


def resultados(fin, ops):
    mejor = max(fin(c) for c, _ in ops)
    return {r for c, r in ops if fin(c) == mejor}


def verdad(ops):
    return [(r, r) for _, r in ops]


def listas(elementos, desde, hasta):
    for k in range(desde, hasta + 1):
        yield from product(elementos, repeat=k)


def personal(e, n=()):
    return all(a <= d for a, d in e) and any(a < d for a, d in e) and all(c > 0 for s, c in n if s)


def suma_sube(e, n=()):
    return sum(a for a, _ in e) < sum(d for _, d in e) + sum(c for s, c in n if s)


def saber(K=3, valores=range(-2, 3)):
    problemas = errores = frenos = 0
    for ops in listas(list(product(valores, repeat=2)), 1, K):
        problemas += 1
        for fin in (BIEN, DANO):
            sabiendo = resultados(fin, verdad(ops))
            assert all(fin(z) <= fin(x) for x in sabiendo for _, z in ops)
        sin, con = resultados(BIEN, ops), resultados(BIEN, verdad(ops))
        assert min(con) >= max(sin)
        errores += min(sin) < min(con)
        sin, con = resultados(DANO, ops), resultados(DANO, verdad(ops))
        assert max(con) <= min(sin)
        frenos += max(sin) > max(con)
    assert resultados(BIEN, [(0, -5), (-1, 0)]) == {-5} and resultados(BIEN, verdad([(0, -5), (-1, 0)])) == {0}
    assert resultados(DANO, [(-5, 0), (0, -5)]) == {0} and resultados(DANO, verdad([(-5, 0), (0, -5)])) == {-5}
    print(f'Saber: en {miles(problemas)} problemas con hasta {K} opciones y efectos de {valores.start} a '
          f'{valores.stop - 1}, saberlo todo nunca lleva a nadie a algo peor para su fin. Para el otro es un bien si '
          f'quien elige quiere el bien y un daño si quiere dañar. Sin saber, quien quiere el bien puede acabar, por '
          f'error, en algo peor para el otro en {miles(errores)} problemas, y quien quiere dañar, en algo mejor '
          f'para el otro, en {miles(frenos)}.')


def suelta(K=3, valores=range(-2, 3)):
    correcciones = empeoran = frenan = 0
    for ops in listas(list(product(valores, repeat=2)), 2, K):
        for i, (c, r) in enumerate(ops):
            if c == r:
                continue
            nuevas = list(ops)
            nuevas[i] = (r, r)
            correcciones += 1
            antes, despues = resultados(BIEN, ops), resultados(BIEN, nuevas)
            if max(despues) < min(antes):
                empeoran += 1
                assert any(c2 != r2 for c2, r2 in nuevas)
            if all(c2 == r2 for c2, r2 in nuevas):
                assert min(despues) >= max(antes)
            frenan += min(resultados(DANO, nuevas)) > max(resultados(DANO, ops))
    assert resultados(BIEN, [(10, 5), (8, -10)]) == {5} and resultados(BIEN, [(5, 5), (8, -10)]) == {-10}
    assert resultados(BIEN, verdad([(10, 5), (8, -10)])) == {5}
    print(f'Verdad suelta: de {miles(correcciones)} maneras de corregir una sola creencia falsa en problemas de 2 a '
          f'{K} opciones, {miles(empeoran)} empeoran con seguridad la elección de quien quiere el bien, y en todas '
          f'queda otra creencia falsa. Corregirlas todas nunca la empeora. Una sola corrección frena con seguridad a '
          f'quien quiere dañar en {miles(frenan)} casos.')


def mentira(K=4, valores=range(-2, 3)):
    casos = 0
    for reales in listas(valores, 1, K):
        for t in set(reales):
            for fin, a, b in ((BIEN, 1, 0), (DANO, 0, 1)):
                assert fin(b) < fin(a)
                ops = [(a if r == t else b, r) for r in reales]
                assert resultados(fin, ops) == {t}
                assert all(fin(t) <= fin(x) for x in resultados(fin, verdad(ops)))
                casos += 1
            assert resultados(IGUAL, [(1 if r == t else 0, r) for r in reales]) == set(reales)
    print(f'Mentira: en {miles(casos)} casos con hasta {K} opciones, para cada opción hay una mentira con la que '
          f'quien quiere el bien, o quien quiere dañar, la elige a ella sola, y con toda la verdad no acaba en nada '
          f'peor para su fin. A quien le da igual el efecto, ninguna mentira le hace elegir.')


def agresor():
    con_mentira = [(0, -10), (-10, 0)]
    assert resultados(DANO, verdad(con_mentira)) == {-10}
    assert resultados(DANO, con_mentira) == {0}
    assert resultados(DANO, [(-5, -10), (-5, 0)]) == {-10, 0}
    assert personal([(-10, 0), (0, 0)])
    print('Agresor: con la verdad, quien quiere dañar encuentra a la víctima; con la mentira, no; con el silencio, '
          'puede encontrarla o no. Frente a la verdad, la mentira es mejor para la víctima y no peor para nadie.')


def efectos(g, h, r):
    return [(0, g if b else -h) for b in r]


def difusion(N=6, G=range(1, 4), H=range(0, 4)):
    casos = 0
    for r in listas((True, False), 0, N):
        for g, h in product(G, H):
            e = efectos(g, h, r)
            assert personal(e) == (True in r and (h == 0 or False not in r))
            assert suma_sube(e) == (r.count(False) * h < r.count(True) * g)
            casos += 1
    print(f'Difusión: en {miles(casos)} casos con hasta {N} receptores, la vía personal aprueba transmitir un saber '
          f'que no sirve para dañar si lo recibe alguien que quiere el bien, y uno de doble uso sólo si no lo recibe '
          f'nadie que quiera dañar. La suma lo aprueba si el bien que hacen unos supera el daño de los otros.')


def transmitir(regla, g, h, r):
    return [(0, (g if b else -h) if regla[s] else 0) for s, b in r]


def voluntad(N=4, senales=(0, 1), g=1, h=1):
    reglas = [dict(zip(senales, v)) for v in product((False, True), repeat=len(senales))]
    parecidos = separados = 0
    for r in listas(list(product(senales, (True, False))), 0, N):
        buenas = {s for s, b in r if b}
        malas = {s for s, b in r if not b}
        if all(s in malas for s in buenas):
            parecidos += bool(buenas)
            assert not any(personal(transmitir(regla, g, h, r)) for regla in reglas)
        if buenas and not buenas & malas:
            separados += 1
            assert personal(transmitir({s: s in buenas for s in senales}, g, h, r))
    print(f'Voluntad: en {miles(parecidos)} grupos de hasta {N} receptores en que cada uno que quiere el bien se ve '
          f'igual que alguno que quiere dañar, ninguna de las {len(reglas)} reglas que dependen de lo que se ve es '
          f'aprobada por la vía personal para un saber de doble uso. En los {miles(separados)} grupos en que lo que '
          f'se ve separa las voluntades, dar el saber a quien se ve que quiere el bien es aprobado.')


def probable(n_max=60, p=Fraction(3, 4), g=1, h=2):
    def suma(n, q):
        return sum(comb(n, k) * q ** k * (1 - q) ** (n - k) for k in range(n + 1) if (n - k) * h < k * g)
    filas = {}
    for q in (p, Fraction(1, 2)):
        filas[q] = [(q ** n, 1 - (1 - q) ** n, suma(n, q)) for n in (1, 10, n_max)]
    assert p * g > (1 - p) * h and Fraction(1, 2) * g < Fraction(1, 2) * h
    doble, sin, sumap = zip(*filas[p])
    assert doble[0] > doble[1] > doble[2] and sin[0] < sin[1] < sin[2] and sumap[0] < sumap[2]
    assert filas[Fraction(1, 2)][0][2] > filas[Fraction(1, 2)][2][2]
    f = lambda x: f'{float(x):.2f}'.replace('.', ',')
    print(f'Probable: si cada receptor quiere el bien con probabilidad {p.numerator}/{p.denominator}, cada uno que '
          f'lo usa bien hace un bien {g} y cada uno que lo usa mal un daño {h}, la probabilidad de que la vía '
          f'personal apruebe publicar un saber de doble uso pasa de {f(doble[0])} con un receptor a {f(doble[1])} '
          f'con 10 y {f(doble[2])} con {n_max}; la de uno que no sirve para dañar, de {f(sin[0])} a {f(sin[2])}. '
          f'La suma aprueba el de doble uso con probabilidad {f(sumap[0])}, {f(sumap[1])} y {f(sumap[2])}. Si la '
          f'probabilidad es 1/2, la de la suma baja de {f(filas[Fraction(1, 2)][0][2])} a '
          f'{f(filas[Fraction(1, 2)][2][2])}.')


if __name__ == '__main__':
    saber()
    suelta()
    mentira()
    agresor()
    difusion()
    voluntad()
    probable()
