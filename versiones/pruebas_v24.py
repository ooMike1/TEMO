"""Estudio v0.24 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Quien confía adelanta x; quien recibe gana v y devuelve r. Frente a no haber confiado, quien recibe
queda en v − r y quien confió, en r − x. Todo se calcula por enumeración sobre rejillas pequeñas,
con fracciones exactas donde hay probabilidades, no con las definiciones ni las pruebas de Estudio_v24.
"""
from fractions import Fraction
from itertools import combinations, product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def domina(y, x):
    return x[0] <= y[0] and x[1] <= y[1] and (x[0] < y[0] or x[1] < y[1])


def personal(cambios):
    """Vía personal sin nadie que llegue: nadie pierde y alguien gana."""
    return all(a <= d for a, d in cambios) and any(a < d for a, d in cambios)


def reglas():
    casos = aprobados = 0
    for x in range(0, 5):
        for v in range(1, 7):
            ops = [(v - r, r - x) for r in range(0, v + 1)]
            assert not any(domina(y, o) for o in ops for y in ops)
            assert len({a + b for a, b in ops}) == 1
            assert (ops[0][0] + ops[0][1] > 0) == (x < v)
            for r in range(-2, v + 3):
                p = personal([(0, r - x), (0, v - r)])
                assert p == (x <= r <= v and x < v)
                aprobados += p
                casos += 1
    print(f'Reglas: en {casos} pares de caso y devolución (lo adelantado de 0 a 4, lo ganado de 1 a 6), '
          'ninguna devolución domina a otra y todas suman lo mismo; la vía personal aprueba '
          f'{aprobados}, exactamente las que cubren lo adelantado sin pasar de lo ganado.')


def exigir():
    puntos = 0
    for k in range(1, 7):
        for S in combinations(range(0, 6), k):
            for c in range(-1, 7):
                assert all(c <= v for v in S) == (c <= min(S))
                puntos += 1
    X = range(0, 4)
    especie = especie_ok = 0
    for e in product(range(-2, 4), repeat=len(X)):
        ok = all(e[x] <= v for x in X for v in range(0, 7))
        assert ok == all(c <= 0 for c in e)
        especie += 1
        especie_ok += ok
    dinero = dinero_ok = 0
    for e in product(range(-2, 10), repeat=len(X)):
        ok = all(e[x] <= v for x in X for v in (3 * x,))
        dinero += 1
        dinero_ok += ok
    assert all(x <= 3 * x for x in X)
    assert not all(x <= v for x in X for v in range(0, 7))
    print(f'Exigir: {puntos} comprobaciones de que no imponer nunca equivale a no pasar del mínimo '
          f'compatible. En especie, {especie_ok} de {miles(especie)} exigencias no imponen, todas las '
          f'que no piden nada; con dinero a la vista, {miles(dinero_ok)} de {miles(dinero)}, entre '
          'ellas pedir lo adelantado.')


def callada():
    casos = repone = hueco = 0
    for x in range(0, 7):
        for v in range(0, 7):
            c = min(x, v)
            assert c <= v and (c == x) == (x <= v)
            assert max(r for r in range(-3, 10) if r <= v and r <= x) == c
            repone += c == x
            hueco += c > 0
            casos += 1
    print(f'Cuidar: en {casos} casos nunca impone y es lo más que se devuelve sin imponer ni hacer '
          f'ganar; repone todo en {repone}. En especie, en {hueco} casos pide algo que ninguna '
          'exigencia sin imponer puede pedir.')


def aceptar():
    total = sin_imponer = 0
    V = range(0, 9)
    for r in range(1, 6):
        for v in V:
            p = r if r <= v else 0
            assert p <= v and (r > v or p == r)
        for et, ef in product(range(-2, 7), repeat=2):
            ok = all((et if r <= v else ef) <= v for v in V)
            assert ok == (et <= r and ef <= 0)
            total += 1
            sin_imponer += ok
    for et, ef in product(range(-2, 7), repeat=2):
        assert all((et if 0 <= v else ef) <= v for v in V) == (et <= 0)
    print(f'Aceptar: lo pactado nunca impone; de {total} exigencias que usan la respuesta, '
          f'{sin_imponer} no imponen, exactamente las que no piden más de lo aceptado a quien acepta '
          'ni nada a quien rechaza.')


def aprovechar():
    casos = impone = 0
    for r in range(0, 6):
        for v in range(0, 9):
            assert (r if r <= v else 0) <= v
            pago = r if v > 0 else 0
            assert (pago > v) == (0 < v < r)
            impone += pago > v
            casos += 1
    print(f'Aprovechar: sabiendo el precio, ninguno de {casos} casos impone; sin saberlo, imponen '
          f'{impone}, los que ganan algo pero menos que el precio.')


def hume():
    casos = perdidos = ganan = 0
    for x in range(1, 6):
        for v in range(1, 9):
            exigible = max(c for c in range(-3, 9) if all(c <= w for w in range(0, 9)))
            assert exigible == 0
            devuelve = min(r for r in range(0, v + 1) if r >= exigible)
            assert devuelve - x < 0
            hay = any(personal([(0, r - x), (0, v - r)]) for r in range(0, v + 1))
            assert hay == (x < v)
            perdidos += hay
            pactos = [r for r in range(0, v + 1) if r - x > 0 and v - r > 0]
            assert bool(pactos) == (x + 1 < v)
            ganan += bool(pactos)
            assert min(x, v) - x <= 0
            assert (x < Fraction(x + v, 2) < v) == (x < v)
            casos += 1
    print(f'Hume: en {casos} casos, sin promesa nadie confía; en {perdidos} se pierde un cambio que '
          f'la vía personal aprueba, y en {ganan} una promesa previa haría ganar a los dos.')


def dependencia():
    salidas = ('cumplir', 'abandonar', 'avisar')

    def recibe(w, u, confio, a_tiempo, s):
        if s == 'cumplir':
            return u
        if not confio:
            return w
        if s == 'abandonar':
            return 0
        return w if a_tiempo else 0

    casos = 0
    for w in range(1, 5):
        for u in range(w, 7):
            for confio, a_tiempo in product((False, True), repeat=2):
                permitidas = {s for s in salidas if w <= recibe(w, u, confio, a_tiempo, s)}
                if not confio:
                    assert permitidas == set(salidas)
                elif a_tiempo:
                    assert permitidas == {'cumplir', 'avisar'}
                else:
                    assert permitidas == {'cumplir'}
                casos += 1
        for u in range(0, w):
            assert not any(w <= recibe(w, u, True, False, s) for s in salidas)
    print(f'Dependencia: en {casos} casos, con tiempo basta avisar, sin tiempo sólo cumplir y, si '
          'no hubo dependencia, ninguna salida deja peor.')


def urgencia():
    casos = ex_ante = pueden_fallar = 0
    for x in range(1, 5):
        for L in range(0, 9):
            for n in range(1, 5):
                for k in range(0, n + 1):
                    p = Fraction(k, n)
                    ok = p * (L - x) + (1 - p) * (-x) >= 0
                    assert ok == (n * x <= k * L)
                    assert min(L - x, -x) < 0
                    ex_ante += ok
                    pueden_fallar += ok and k < n
                    casos += 1
    print(f'Urgencia: de {casos} casos, reembolsar no deja peor según lo que se sabía en {ex_ante}; '
          f'en {pueden_fallar} de ellos puede salir mal y dejar peor después. Con la garantía, '
          'siempre deja peor.')


if __name__ == '__main__':
    reglas()
    exigir()
    callada()
    aceptar()
    aprovechar()
    hume()
    dependencia()
    urgencia()
    print('Todas las comprobaciones de v0.24 terminaron correctamente.')
