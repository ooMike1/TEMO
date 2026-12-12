"""Estudio v0.19 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Un cambio de población da a cada ser que ya existe su nivel antes y después, y a cada ser que
llega si siente y su nivel. 0 es una vida neutra. La media se calcula con fracciones exactas,
no con el producto cruzado de Estudio_v19/Poblacion.lean.
"""
from fractions import Fraction
from itertools import product
from math import comb


def miles(n):
    return f'{n:,}'.replace(',', '.')


def personal(e, n):
    return all(a <= d for a, d in e) and any(a < d for a, d in e) and all(c > 0 for s, c in n if s)


def suma_sube(e, n):
    return sum(a for a, _ in e) < sum(d for _, d in e) + sum(c for s, c in n if s)


def media_sube(e, n):
    sienten = [c for s, c in n if s]
    if not e:
        return False
    return Fraction(sum(d for _, d in e) + sum(sienten), len(e) + len(sienten)) > Fraction(sum(a for a, _ in e), len(e))


def listas(elementos, hasta):
    for k in range(hasta + 1):
        yield from product(elementos, repeat=k)


def cooperacion(E=2, N=2, niveles=range(-2, 4)):
    existentes = list(listas(list(product(niveles, repeat=2)), E))
    nuevos = list(listas(list(product((False, True), niveles)), N))
    total = aprueba = media_no = suma_si = maquinas = sin_valor = 0
    for e in existentes:
        nadie_pierde = all(a <= d for a, d in e)
        alguien_gana = any(a < d for a, d in e)
        for n in nuevos:
            total += 1
            p = personal(e, n)
            if p:
                assert suma_sube(e, n)
                aprueba += 1
                media_no += not media_sube(e, n)
            suma_si += suma_sube(e, n) and not p
            if all(not s for s, _ in n):
                maquinas += 1
                assert p == (nadie_pierde and alguien_gana)
            if not nadie_pierde:
                assert not p
            if e and all(0 < a == d for a, d in e) and any(s for s, _ in n) and all(c <= 0 for s, c in n if s):
                sin_valor += 1
                assert not p and not suma_sube(e, n) and not media_sube(e, n)
    assert personal([(10, 11)], [(False, 0)]) and not personal([(10, 11)], [(True, -5)])
    assert not personal([(10, 9)], [(True, 8)]) and suma_sube([(10, 9)], [(True, 8)])
    peor = [(5, 5)], [(True, -3)]
    assert not personal(*peor) and not suma_sube(*peor) and not media_sube(*peor)
    print(f'Cooperación: en {miles(total)} cambios con hasta {E} seres que ya existen y {N} que llegan, niveles de '
          f'{niveles.start} a {niveles.stop - 1}, la vía personal aprueba {miles(aprueba)} y la suma aprueba todos '
          f'ellos. La media condena {miles(media_no)} de esos cambios. La suma aprueba otros {miles(suma_si)} en los '
          f'que alguien pierde o nadie gana.')
    print(f'  En los {miles(maquinas)} cambios en que los que llegan no sienten, la vía personal sólo mira a los '
          f'que ya existen. Si alguien pierde, no aprueba nada. En los {miles(sin_valor)} cambios en que las vidas '
          f'que ya existen merecen vivirse y no cambian, y llegan vidas que no lo merecen, ningún criterio aprueba.')


def crecer(f, t, u=None):
    u = t + 1 if u is None else u
    return [(f[t], f[u])] * t, [(True, f[u])] * (u - t)


def hasta_donde(f, criterio):
    t = 1
    while t + 1 in f and criterio(*crecer(f, t)):
        t += 1
    return t


NIVEL = dict(enumerate([5, 8, 9, 9, 8, 7, 6, 5, 4, 3], start=1))


def limite(T=5, niveles=range(-1, 6)):
    curvas = montes = mas_lejos = 0
    for valores in product(niveles, repeat=T):
        f = dict(enumerate(valores, start=1))
        curvas += 1
        for t in range(1, T):
            e, n = crecer(f, t)
            assert personal(e, n) == (f[t] < f[t + 1] and f[t + 1] > 0)
            assert suma_sube(e, n) == (t * (f[t] - f[t + 1]) < f[t + 1])
            for u in range(t + 1, T + 1):
                assert not personal(*crecer(f, t, u)) or suma_sube(*crecer(f, t, u))
        cima = min(t for t in f if f[t] == max(valores))
        if f[cima] > 0:
            assert all(t >= cima for t in f if t * f[t] == max(s * f[s] for s in f))
        if min(valores) > 0 and any(all(f[t] < f[t + 1] for t in range(1, k)) and
                                    all(f[t] > f[t + 1] for t in range(k, T)) for k in range(1, T + 1)):
            montes += 1
            p, s = hasta_donde(f, personal), hasta_donde(f, suma_sube)
            assert p == cima <= s
            if s > p:
                mas_lejos += 1
                assert f[s] < f[p]
    tramos = [(personal(*crecer(NIVEL, t)), suma_sube(*crecer(NIVEL, t))) for t in range(1, 10)]
    assert tramos == [(True, True)] * 2 + [(False, True)] * 3 + [(False, False)] * 4
    assert [t * NIVEL[t] for t in NIVEL] == [5, 16, 27, 36, 40, 42, 42, 40, 36, 30]
    assert (hasta_donde(NIVEL, personal), hasta_donde(NIVEL, suma_sube)) == (3, 6)
    print(f'Límite: en {miles(curvas)} curvas de nivel para poblaciones de 1 a {T} seres, crecer de uno en uno lo '
          f'aprueba la vía personal si el nivel sube y la vida del nuevo merece vivirse, y la suma si lo que pierde '
          f'cada uno, por el número de los que ya existían, es menor que el nivel del nuevo. Todo crecimiento que '
          f'aprueba la vía personal lo aprueba la suma, y si el nivel más alto merece vivirse, la suma nunca prefiere '
          f'una población menor que la primera que lo alcanza.')
    print(f'  En las {miles(montes)} curvas que suben y después bajan con vidas que merecen vivirse, la vía '
          f'personal se detiene en la cima. La suma sigue creciendo en {miles(mas_lejos)} de ellas, y en todas cada '
          f'uno acaba viviendo peor. En la curva de Smith y Malthus, la vía personal se detiene en 3 seres con '
          f'nivel 9 y la suma en 6 con nivel 7.')


def parfit(L=8, N=8):
    pares = 0
    for j in range(1, L):
        for l in range(j + 1, L + 1):
            for n in range(1, N + 1):
                m = n * l // j + 1
                assert m * j > n * l and (m - 1) * j <= n * l
                pares += 1
    for k in range(1, L + 1):
        for n in range(1, N + 1):
            assert n * (k + 1) < (n * (k + 1) + 1) * k
            for nuevos in listas(list(product((False, True), range(-1, 3))), 1):
                assert not personal([(k + 1, k)] * n, list(nuevos))
    print(f'Parfit: en {miles(pares)} comparaciones con niveles de 1 a {L} y hasta {N} seres, Python halla el menor '
          f'número de vidas de nivel bajo cuya suma supera a la de vidas de nivel alto. Cada paso de la v0.10 lo '
          f'cumple la suma, y la vía personal no da ninguno.')


def neutralidad():
    pares = [(x, y) for x in range(3) for y in range(3)]
    A, B, C = range(3)
    validas = 0
    for bits_m in product((False, True), repeat=9):
        mejor = {p for p, b in zip(pares, bits_m) if b}
        if (B, C) not in mejor:
            continue
        for bits_i in product((False, True), repeat=9):
            igual = {p for p, b in zip(pares, bits_i) if b}
            if any((y, x) not in igual for x, y in igual):
                continue
            if any((x, z) not in igual for x, y in igual for y2, z in igual if y == y2):
                continue
            if igual & mejor:
                continue
            validas += 1
            assert not ((B, A) in igual and (C, A) in igual)
    tres = [(10, 10)] * 3
    assert personal(tres + [(1, 10)], []) and not personal(tres, [(True, 10)]) and not personal(tres, [(True, 1)])
    print(f'Neutralidad: en las {miles(validas)} parejas de relaciones sobre tres opciones en que «igual de buena» es '
          f'simétrica, transitiva y excluye «mejor», y B es mejor que C, nunca son B y C igual de buenas que A.')


def probable(N=15):
    filas = {}
    for p in (Fraction(1, 4), Fraction(1, 2), Fraction(3, 4)):
        serie = [sum(comb(n, k) * p ** k * (1 - p) ** (n - k) for k in range(n // 2 + 1, n + 1))
                 for n in range(1, N + 1, 2)]
        pares = list(zip(serie, serie[1:]))
        if p > Fraction(1, 2):
            assert all(a < b for a, b in pares)
        elif p < Fraction(1, 2):
            assert all(a > b for a, b in pares)
        else:
            assert all(x == Fraction(1, 2) for x in serie)
        filas[p] = serie
    print(f'Probable: con vidas independientes, cada una buena con probabilidad p, la probabilidad de que haya más '
          f'vidas buenas que malas crece con el número de vidas si p > 1/2, baja si p < 1/2 y no cambia si p = 1/2 '
          f'(números impares de 1 a {N}). Con p = 3/4 pasa de {float(filas[Fraction(3, 4)][0]):.2f} a '
          f'{float(filas[Fraction(3, 4)][-1]):.2f}; con p = 1/4, de {float(filas[Fraction(1, 4)][0]):.2f} a '
          f'{float(filas[Fraction(1, 4)][-1]):.2f}.')


if __name__ == '__main__':
    cooperacion()
    limite()
    parfit()
    neutralidad()
    probable()
