"""Estudio v0.25 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Una ética es el conjunto de pares de situación y acto que prohíbe. Todo se calcula por enumeración
sobre conjuntos pequeños, no con las definiciones ni las pruebas de Estudio_v25.
"""
from itertools import combinations, product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def partes(xs):
    xs = list(xs)
    return [frozenset(c) for k in range(len(xs) + 1) for c in combinations(xs, k)]


def neutral():
    for n in range(1, 6):
        con_deber = [T for T in partes(range(n)) if T]
        assert len(con_deber) == 2 ** n - 1
        for c in range(n):
            prohiben = sum(c in T for T in con_deber)
            assert prohiben == 2 ** (n - 1) and len(con_deber) - prohiben == 2 ** (n - 1) - 1
    print('Neutral: con n pares de situación y acto, de 1 a 5, hay 2^n − 1 éticas con algún deber, '
          'todas menos la vacía. Cada par lo prohíben 2^(n−1) y lo permiten 2^(n−1) − 1; con 4 '
          'pares, 8 y 7. Con un solo par, aceptar que hay deberes lo decide.')


def principio():
    O = range(3)
    menus = [M for M in partes(O) if M]
    transitivas = [R for R in partes(product(O, O))
                   if all((x, z) in R for x, y in R for w, z in R if y == w)]
    explicadas = set()
    for R in transitivas:
        D = tuple(frozenset(x for x in M if all((x, y) in R for y in M)) for M in menus)
        if all(D):
            explicadas.add(D)
    total = coherentes = 0
    pares = {}
    for eleccion in product(*[[S for S in partes(M) if S] for M in menus]):
        D = dict(zip(menus, eleccion))
        sub = [(S, T) for T in menus for S in menus if S <= T]
        alfa = all(x in D[S] for S, T in sub for x in S if x in D[T])
        beta = all(x not in D[T] or y in D[T] for S, T in sub for x in D[S] for y in D[S])
        assert (alfa and beta) == (eleccion in explicadas)
        total += 1
        if alfa and beta:
            coherentes += 1
            for x, y in combinations(O, 2):
                k = (x, y, D[frozenset((x, y))])
                pares[k] = pares.get(k, 0) + 1
    assert (total, coherentes, len(explicadas)) == (189, 13, 13)
    for x, y in combinations(O, 2):
        assert [pares[(x, y, s)] for s in (frozenset((x,)), frozenset((y,)), frozenset((x, y)))] \
            == [5, 5, 3]
    print(f'Primer principio: con 3 opciones, de {total} deberes que eligen dentro de cada menú, '
          f'{coherentes} cumplen alfa y beta, y son justo los que explica un «mejor» transitivo. '
          'En cada par, 5 de ellos eligen una opción, 5 la otra y 3 las dos.')


def atarse():
    personas, actos = ('yo', 'otro'), ('a', 'b')
    casos = sin_atar = 0
    for k in range(4):
        for ataduras in product(product(actos, ('yo', 'otro', None)), repeat=k):
            for solto in partes(product(personas, range(k))):
                def alcance(a):
                    return all(s is not None and (s == 'yo' or (s, i) in solto)
                               for i, (pro, s) in enumerate(ataduras) if pro == a)
                if all(s == 'yo' for _, s in ataduras):
                    assert all(alcance(a) for a in actos)
                    sin_atar += k > 0
                for i, (pro, s) in enumerate(ataduras):
                    if s is None or (s == 'otro' and ('otro', i) not in solto):
                        assert not alcance(pro)
                casos += 1
    print(f'Atarse: en {miles(casos)} casos con hasta 3 ataduras y 2 actos, quien sólo está atado '
          f'consigo mismo tiene todo a su alcance ({sin_atar} casos con ataduras). Lo que prohíbe '
          'una atadura de otro sin soltar, o de nadie, queda siempre fuera.')


def primero():
    cadenas = fijos = llegan = vueltas = 0
    for n in range(1, 5):
        for f in product(range(n), repeat=n):
            fijos += sum(f[d] == d for d in range(n))
            for d in range(n):
                c = [d]
                for _ in range(n):
                    c.append(f[c[-1]])
                i, j = next((i, j) for j in range(n + 1) for i in range(j) if c[i] == c[j])
                e = c[i]
                for _ in range(3 * (j - i)):
                    e2 = e
                    for _ in range(j - i):
                        e2 = f[e2]
                    assert e2 == e
                    e = f[e]
                cadenas += 1
        for f in product(list(range(n)) + [None], repeat=n):
            for d in range(n):
                c = [d]
                for _ in range(n + 1):
                    c.append(None if c[-1] is None else f[c[-1]])
                assert len(set(c)) < len(c)
                if None in c:
                    llegan += 1
                else:
                    vueltas += 1
    print(f'Primer deber: con hasta 4 deberes, las {miles(cadenas)} cadenas en que cada deber se '
          f'justifica con alguno repiten uno y desde ahí dan vueltas; en {fijos} pares de estructura '
          f'y deber, el deber se justifica a sí mismo. Con puntos de partida, {miles(llegan)} cadenas '
          f'llegan a uno y {miles(vueltas)} dan vueltas.')


def nihilismo():
    pesos, conductas = (1, 2), (0, 1)

    def puntos(lista, c):
        return sum(p for p, cumple in lista if cumple[c])

    def esperado(lista, c):
        if any(v[c] is None for _, v in lista):
            return None
        return sum(p * v[c] for p, v in lista)

    def razones(lista, c):
        return sum(p * v[c] for p, v in lista if v[c] is not None)

    def orden(f, lista):
        return f(lista, 0) <= f(lista, 1), f(lista, 1) <= f(lista, 0)

    uno = dos = cambia = parciales = 0
    for k in range(3):
        for L in product(product(pesos, product((False, True), repeat=2)), repeat=k):
            for p in pesos:
                assert orden(puntos, [(p, (True, True))] + list(L)) == orden(puntos, L)
                uno += 1
        for L in product(product(pesos, product((None, 0, 1, 2), repeat=2)), repeat=k):
            for p in pesos:
                L2 = [(p, (None, None))] + list(L)
                assert all(esperado(L2, c) is None for c in conductas)
                assert orden(razones, L2) == orden(razones, L)
                dos += 1
                for parcial in ((None, 1), (None, 2), (1, None), (2, None)):
                    cambia += orden(razones, [(p, parcial)] + list(L)) != orden(razones, L)
                    parciales += 1
    print(f'Nihilismo: en {miles(uno)} casos, añadir la ética uniforme no cambia qué conducta es '
          f'mejor. En {miles(dos)} casos con la vara del valor, la ética sin valores deja sin valor '
          'esperado toda conducta, y si no dar valor es no dar razón, no cambia nada. Una ética que '
          f'da valor a una conducta y no a la otra cambia el orden en {miles(cambia)} de '
          f'{miles(parciales)} casos.')


if __name__ == '__main__':
    neutral()
    principio()
    atarse()
    primero()
    nihilismo()
    print('Todas las comprobaciones de v0.25 terminaron correctamente.')
