"""Estudio v0.16 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Daños de la v0.14: 'molestia', 'dolor' (intenso) y la muerte f, un entero, que quita f + 1
unidades de futuro. Una carga (n, d): n personas sufren cada una el daño d.
"""
from fractions import Fraction
from itertools import combinations, product
import math


def nivel(d, mol=1, dol=4):
    return mol if d == 'molestia' else dol if d == 'dolor' else 3 * (d + 1)


def grave(d, e, **k):
    return nivel(e, **k) < nivel(d, **k)


def clases(F=4, N=3, M=8, **k):
    """Clases que admiten un régimen sin exigir transitividad: sin ella basta que ningún par
    obligado (gravedad, pasos entre muertes) sea un par prohibido por la relevancia de clase."""
    tipos = ['molestia', 'dolor'] + list(range(F + 1))
    admiten, criterio = [], []
    for r in range(len(tipos) + 1):
        for alta in map(set, combinations(tipos, r)):
            def prohibido(x, y):
                return y[0] == 1 and y[1] in alta and x[1] not in alta
            if (all(not prohibido((n, d), (n, e)) for n in range(1, N + 1)
                    for d in tipos for e in tipos if grave(d, e, **k)) and
                    all(any(not prohibido((m, f), (n, f + 1)) for m in range(1, M + 1))
                        for f in range(F) for n in range(1, N + 1))):
                admiten.append(alta)
            muertes = {f for f in range(F + 1) if f in alta}
            separadas = not any(grave(e, d, **k) for d in alta for e in tipos if e not in alta)
            if separadas and muertes in (set(), set(range(F + 1))):
                criterio.append(alta)
    return tipos, admiten, criterio


def miles(n):
    return f'{n:,}'.replace(',', '.')


def cerca(a, b):
    return a <= 2 * b and b <= 2 * a


def local(x, y, **k):
    a, b = nivel(x[1], **k), nivel(y[1], **k)
    return x[0] > 0 and ((cerca(a, b) and y[0] * b < x[0] * a) or 2 * b < a)


def voorhoeve(menu):
    """Salva al grupo con más peso relevante; la relevancia se mide frente al daño más grave
    del menú: cuenta un daño si su nivel no queda por debajo de la mitad del más grave."""
    L = max(nivel(d) for _, d in menu)
    peso = {x: x[0] * nivel(x[1]) if 2 * nivel(x[1]) >= L else 0 for x in menu}
    return {x for x in menu if peso[x] == max(peso.values())}


def no_superadas(menu):
    return {x for x in menu if not any(local(y, x) for y in menu)}


def sin_transitividad():
    tipos, admiten, criterio = clases()
    con_muerte = [a for a in admiten if any(isinstance(d, int) for d in a)]
    assert set(map(frozenset, admiten)) == set(map(frozenset, criterio))
    print(f'Clase sin transitividad: de {2 ** len(tipos)} clases, {len(admiten)} admiten un régimen; '
          f'son las mismas que da el criterio de la v0.14. Con alguna muerte: {len(con_muerte)}.')
    tipos, admiten, _ = clases(mol=4, dol=5)
    con_muerte = [a for a in admiten if any(isinstance(d, int) for d in a)]
    assert con_muerte == [set(tipos)]
    print('Si la molestia es más grave que la muerte más corta, la única clase con alguna muerte '
          'que admite un régimen es la de todos los daños.')


def ejemplo_local(N=10, F=6, **k):
    """Comprueba las premisas en una ventana y devuelve, para la molestia y el dolor intenso, la
    muerte más corta que pasa delante de cualquier número de ellos."""
    tipos = ['molestia', 'dolor'] + list(range(F + 1))
    cargas = [(n, d) for n in range(1, N + 1) for d in tipos]
    peor = lambda x, y: local(x, y, **k)
    assert all(peor((m, d), (n, d)) for d in tipos for n in range(1, N + 1) for m in range(n + 1, N + 1))
    assert all(peor((n, d), (n, e)) for n in range(1, N + 1) for d in tipos for e in tipos if grave(d, e, **k))
    assert all(any(peor((m, f), (n, f + 1)) for m in range(1, 100)) for f in range(F) for n in range(1, N + 1))
    umbral = {}
    for e in ('molestia', 'dolor'):
        delante = [f for f in range(F + 1)
                   if all(peor((1, f), (m, e)) and not peor((m, e), (1, f)) for m in range(1, 1000))]
        assert delante and delante == list(range(delante[0], F + 1))
        umbral[e] = delante[0] + 1
    fallos = sum(1 for x in cargas for y in cargas for z in cargas if peor(x, y) and peor(y, z) and not peor(x, z))
    ciclos = [t for t in combinations(cargas, 3) if (peor(t[0], t[1]) and peor(t[1], t[2]) and peor(t[2], t[0]))
              or (peor(t[0], t[2]) and peor(t[2], t[1]) and peor(t[1], t[0]))]
    return umbral, fallos, ciclos


def relevancia_local():
    (u, fallos, ciclos), (v, _, ciclos_fina) = ejemplo_local(), ejemplo_local(mol=4, dol=5)
    con_molestia = lambda cs: sum(1 for t in cs if any(d == 'molestia' for _, d in t))
    assert con_molestia(ciclos) == 0 < con_molestia(ciclos_fina)
    print(f'Ejemplo local: con hasta 10 personas y 7 muertes se cumplen el número, la gravedad y los '
          f'pasos entre muertes. Las muertes de {u["dolor"]} unidades o más pasan delante de hasta 999 '
          f'dolores intensos, y todas las muertes, de hasta 999 molestias. Hay {fallos} fallos de '
          f'transitividad y {len(ciclos)} ciclos de tres cargas, ninguno con molestias.')
    print(f'Si la molestia es más grave que la muerte más corta, el mismo régimen cumple esas premisas, y '
          f'las muertes de {v["molestia"]} unidades o más pasan delante de hasta 999 molestias; '
          f'{con_molestia(ciclos_fina)} ciclos de tres cargas pasan por la molestia.')


def menus(N=6, F=4):
    cargas = [(n, d) for n in range(1, N + 1) for d in ['dolor'] + list(range(F + 1))]
    pares = list(combinations(cargas, 2))
    coinciden = sum(1 for x, y in pares
                    if voorhoeve([x, y]) == ({y} if local(y, x) else {x} if local(x, y) else {x, y}))
    ternas = list(combinations(cargas, 3))
    rompen = sum(1 for t in ternas
                 if any(x not in voorhoeve([x, y]) for x in voorhoeve(t) for y in t if y != x))
    vacios = sum(1 for t in ternas if not no_superadas(t))
    A, B, C = (4, 'dolor'), (2, 1), (1, 2)
    assert voorhoeve([A, B, C]) == {B} and voorhoeve([A, B]) == {A} and not no_superadas([A, B, C])
    print(f'Menús con {len(cargas)} cargas: la regla de Voorhoeve coincide con el ejemplo local en los '
          f'{coinciden} de {len(pares)} pares. Rompe alfa en {rompen} de {len(ternas)} menús de tres. '
          f'Elegir sólo lo no superado deja {vacios} menús sin elección.')
    print('Con cuatro en dolor intenso, dos ante una muerte de dos unidades y uno ante una de tres, la '
          'regla salva a los dos; si falta el último, salva a los cuatro.')


def probabilidad():
    seres = range(3)
    estados = [frozenset(c) for r in range(4) for c in combinations(seres, r)]
    modelos = list(product(estados, repeat=3))
    impone = siempre_otro = 0
    for ws in modelos:
        vacio_sigue = sum(1 for w in ws if not w)
        vacio_muere = sum(1 for w in ws if not w - {0})
        solo = sum(1 for w in ws if w == {0})
        assert vacio_muere - vacio_sigue == solo
        impone += solo > 0
        if all(1 in w for w in ws):
            siempre_otro += 1
            assert solo == 0
    print(f'Riesgo: en los {len(modelos)} modelos de tres seres y tres escenarios, morir aumenta los '
          f'escenarios sin nadie exactamente en aquellos en que el ser sería el único. La prima sin '
          f'límite impone seguir en {impone}; en los {siempre_otro} en que otro ser sigue siempre, en ninguno.')
    q = Fraction(1, 2)
    for n in (2, 10, 100, 8 * 10 ** 9):
        e = -math.log10(q) - (n - 1) * math.log10(1 - q)
        p = f'1 entre {1 / (q * (1 - q) ** (n - 1))}' if n < 20 else f'1 entre unos 10^{miles(round(e))}'
        print(f'  Con {miles(n)} seres que siguen cada uno con probabilidad 1/2, la de ser el último es {p}.')


if __name__ == '__main__':
    sin_transitividad()
    relevancia_local()
    menus()
    probabilidad()
