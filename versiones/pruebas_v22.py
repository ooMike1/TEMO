"""Estudio v0.22 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Una opción da un nivel a cada persona. La regla de no desperdiciar prohíbe una opción si otra no es
peor para nadie y es mejor para alguien. La suma pide una opción que ninguna otra supere en la suma
de los niveles. Aquí todo se calcula con listas, no con las relaciones de Estudio_v22.
"""
from fractions import Fraction
from itertools import product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def listas(elementos, desde, hasta):
    for k in range(desde, hasta + 1):
        yield from product(elementos, repeat=k)


def domina(y, x):
    return all(a <= b for a, b in zip(x, y)) and any(a < b for a, b in zip(x, y))


def permitidas(ops):
    return [x for x in ops if not any(domina(y, x) for y in ops)]


def debidas_suma(ops):
    mejor = max(sum(o) for o in ops)
    return [x for x in ops if sum(x) == mejor]


def mineros(N=10, n_max=100):
    actos = {'A': (N, 0), 'B': (0, N), 'ninguno': (N - 1, N - 1)}
    assert actos['ninguno'] not in [max(actos.values(), key=lambda a: a[i]) for i in (0, 1)]
    assert [n for n, a in actos.items() if min(a) == max(min(b) for b in actos.values())] == ['ninguno']
    casos = 0
    for n in range(1, n_max + 1):
        for k in range(n + 1):
            media = {nombre: k * a[0] + (n - k) * a[1] for nombre, a in actos.items()}
            gana = media['ninguno'] > media['A'] and media['ninguno'] > media['B']
            assert gana == (n < 10 * k < 9 * n)
            casos += 1
    ventanas = 0
    for T in range(1, 13):
        for M in range(T + 1):
            ventana = [Fraction(k, 100) for k in range(101) if k * T < 100 * M and (100 - k) * T < 100 * M]
            assert bool(ventana) == (2 * M > T)
            ventanas += 1
    print(f'Mineros: no tapar ninguno no es lo mejor si están en A ni si están en B, y es lo único que garantiza '
          f'salvar a {N - 1}. En {miles(casos)} probabilidades k/n con n hasta {n_max}, supera en la media a tapar '
          f'un pozo exactamente si la probabilidad de A está entre 1/10 y 9/10. En {ventanas} variantes con hasta '
          f'12 mineros y probabilidades en centésimas, no tapar ninguno gana en la media para alguna probabilidad si y '
          f'sólo si salva a más de la mitad.')


def sin_saber():
    efectos = [((1, 1), (0, 0)), ((0, 0), (1, 1)), ((0, 1), (0, 1))]
    plano = [a + b for a, b in efectos]
    assert permitidas(plano) == plano
    for abajo_b in range(10):
        diez = [(1,) * 10 + (0,) * 10, (0,) * 10 + (1,) * 10,
                tuple(int(i != 0) for i in range(10)) + tuple(int(i != abajo_b) for i in range(10))]
        assert permitidas(diez) == diez
    print('Sin saber: según lo que se sabe, ninguno de los tres actos es peor para alguien y mejor para nadie '
          'que otro; la regla de no desperdiciar los permite todos, también con los diez mineros por separado, '
          'sea o no el mismo el de más abajo en cada pozo.')


def desperdicio():
    menus = 0
    for personas, valores, K in ((2, range(-2, 3), 3), (3, range(-1, 2), 3)):
        for ops in listas(list(product(valores, repeat=personas)), 1, K):
            permit = permitidas(ops)
            assert permit and all(x in permit for x in debidas_suma(ops))
            menus += 1
    print(f'No desperdiciar: en {miles(menus)} menús de hasta tres opciones para dos y tres personas, siempre hay '
          f'una opción permitida, y lo que más suma siempre lo está.')


def ayudar(K=range(0, 6), B=range(-3, 7)):
    casos = meritos = 0
    for k, b in product(K, B):
        ops = [(0, 0), (-k, b)]
        assert ((0, 0) not in permitidas(ops)) == (k == 0 and b > 0)
        assert ((0, 0) not in debidas_suma(ops)) == (k < b)
        if 0 < k < b:
            assert permitidas(ops) == ops and debidas_suma(ops) == [(-k, b)]
            meritos += 1
        casos += 1
    for k, b in product(range(-3, 0), B):
        ops = [(0, 0), (-k, b)]
        assert ((0, 0) not in permitidas(ops)) == (b >= 0)
        assert ((0, 0) not in debidas_suma(ops)) == (k < b)
    print(f'Ayudar: en {casos} casos, la regla de no desperdiciar obliga a ayudar sólo si no cuesta nada y sirve '
          f'de algo, y la suma, si da más de lo que cuesta. En los {meritos} casos en que cuesta algo y da más, la '
          f'regla permite ayudar y no ayudar, y la suma obliga a ayudar. Si ayudar beneficia a quien ayuda, la '
          f'regla obliga siempre que el otro no pierda, y la suma, también si el otro pierde menos de lo que gana '
          f'quien ayuda.')


def merito(valores=range(-2, 3), K=3):
    menus = con_merito = 0
    for ops in listas(list(product(valores, repeat=2)), 1, K):
        assert len({sum(x) for x in debidas_suma(ops)}) == 1
        con_merito += len({sum(x) for x in permitidas(ops)}) > 1
        menus += 1
    print(f'Mérito: en {miles(menus)} menús, todo lo que permite la suma vale lo mismo. En {miles(con_merito)}, la '
          f'regla de no desperdiciar permite opciones que suman distinto: deja sitio a hacer más de lo debido.')


def clase3(d):
    return 0 if d <= 0 else 1 if d <= 5 else 2


def clases(K=range(0, 12), B=range(1, 12)):
    funciones = [clase3] + [lambda d, u=u: (d > 0) + (d > u) for u in range(1, 8)]
    casos = 0
    for clase in funciones:
        assert all(clase(a) <= clase(b) for a in range(-3, 12) for b in range(a, 12))
        for k, b in product(K, B):
            ops = [(0, 0), (-k, b)]
            obliga = clase(k) < clase(b)
            if obliga:
                assert (0, 0) not in debidas_suma(ops)
            if (0, 0) not in permitidas(ops):
                assert obliga
            casos += 1
    assert clase3(1) < clase3(100) and (0, 0) in permitidas([(0, 0), (-1, 100)])
    assert clase3(100) == clase3(300) and debidas_suma([(0, 0), (-100, 300)]) == [(-100, 300)]
    granada = [(0, 0, 0, 0), (-100, 100, 100, 100)]
    assert permitidas(granada) == granada and debidas_suma(granada) == granada[1:]
    assert [k for k in range(12) if clase3(k) < clase3(5)] == [0]
    assert [k for k in range(12) if clase3(k) < clase3(6)] == list(range(6))
    for k, b in product(K, range(-3, 12)):
        ops = [(0, 0), (-k, b)]
        assert ((0, 0) not in permitidas(ops)) == ((k > 0) < (b > 0))
        assert ((0, 0) not in debidas_suma(ops)) == (max(k, 0) < max(b, 0))
    print(f'Clases: en {miles(casos)} casos con {len(funciones)} reglas de clases monótonas, la regla de clases '
          f'sólo obliga donde obliga la suma y siempre que obliga la regla de no desperdiciar. En el estanque '
          f'obliga y la regla de no desperdiciar no; en la granada, la suma obliga y la regla de clases no, también '
          f'con los tres salvados como personas distintas. En el límite, evitar un daño de 5 sólo obliga a lo que '
          f'no cuesta nada, y evitar uno de 6 obliga a pagar hasta 5. Con dos clases, no perder nada y perder algo, '
          f'la regla de clases es la de no desperdiciar; con una clase para cada cantidad, es la suma.')


if __name__ == '__main__':
    mineros()
    sin_saber()
    desperdicio()
    ayudar()
    merito()
    clases()
