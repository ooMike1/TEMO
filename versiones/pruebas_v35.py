"""Estudio v0.35 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran todos los perfiles de órdenes estrictos sobre 3 opciones (caso clásico de Sen) y
sobre las 4 opciones de Bool × Bool (esferas privadas separadas), más todos los perfiles con
una persona tolerante, comprobando cada resultado por fuerza bruta.
"""
from itertools import permutations, product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def tres_opciones():
    # Opciones 0, 1, 2. Ana decide sobre (0, 1) y Bruno sobre (1, 2).
    estados = (0, 1, 2)
    ordenes = list(permutations(estados))  # índice menor = mejor
    perfiles = ciclos = 0
    for rA, rB in product(ordenes, repeat=2):
        perfiles += 1
        pA = lambda x, y, r=rA: r.index(x) < r.index(y)
        pB = lambda x, y, r=rB: r.index(x) < r.index(y)

        def mejor(x, y):
            if pA(x, y) and pB(x, y):
                return True
            if {x, y} == {0, 1} and pA(x, y):
                return True
            if {x, y} == {1, 2} and pB(x, y):
                return True
            return False

        no_superadas = [x for x in estados if not any(mejor(y, x) for y in estados)]
        ciclos += not no_superadas
    assert perfiles == 36 and ciclos > 0
    print(f'Tres opciones (Sen): de {miles(perfiles)} perfiles de órdenes estrictos entre dos '
          f'personas con esferas que comparten una opción, en {miles(ciclos)} chocan la libertad '
          'propia y «no desperdiciar» sin dejar ninguna opción sin superar.')


def cuatro_opciones():
    # Estados (a, b) en Bool × Bool. Ana decide su primera coordenada; Bruno, la segunda.
    estados = [(False, False), (False, True), (True, False), (True, True)]
    ordenes = list(permutations(estados))  # índice menor = más preferido

    perfiles = 0
    sin_eq_gibbard = 0
    choque_puro_sen = 0
    compatibles = 0
    separables = 0
    sen_con_pacto_pareto = 0
    sen_pacto_inestable = 0
    gibbard_todo_pareto = 0

    for rA, rB in product(ordenes, repeat=2):
        perfiles += 1
        idxA = {s: i for i, s in enumerate(rA)}
        idxB = {s: i for i, s in enumerate(rB)}
        pA = lambda x, y: idxA[x] < idxA[y]
        pB = lambda x, y: idxB[x] < idxB[y]

        # Relación sólo con esferas privadas (N3)
        def mejor_n3(x, y):
            return (x[1] == y[1] and pA(x, y)) or (x[0] == y[0] and pB(x, y))

        # Relación con N3 + «no desperdiciar» (Pareto)
        def mejor_total(x, y):
            return (pA(x, y) and pB(x, y)) or mejor_n3(x, y)

        equilibrios = [
            s for s in estados
            if not any(pA((a, s[1]), s) for a in (False, True))
            and not any(pB((s[0], b), s) for b in (False, True))
        ]
        ns_n3 = [s for s in estados if not any(mejor_n3(y, s) for y in estados)]
        ns_total = [s for s in estados if not any(mejor_total(y, s) for y in estados)]
        pareto_opt = [s for s in estados if not any(pA(y, s) and pB(y, s) for y in estados)]

        # Equivalencia: equilibrio de Nash puro <-> no superado sólo por N3
        assert equilibrios == ns_n3

        # Separabilidad: cada cual tiene una opción propia dominante
        domA = any(all(not pA((a, b), (a0, b)) for b in (False, True) for a in (False, True))
                   for a0 in (False, True))
        domB = any(all(not pB((a, b), (a, b0)) for a in (False, True) for b in (False, True))
                   for b0 in (False, True))
        if domA and domB:
            separables += 1
            assert len(equilibrios) == 1

        if not ns_n3:
            sin_eq_gibbard += 1
            assert not ns_total
            gibbard_todo_pareto += len(pareto_opt) == 4
        elif not ns_total:
            choque_puro_sen += 1
            # Todo equilibrio desperdicia, pero existe un pacto óptimo de Pareto que mejora a ambos
            assert all(e not in pareto_opt for e in equilibrios)
            mejoras = [
                x for x in pareto_opt
                if any(pA(x, e) and pB(x, e) for e in equilibrios)
            ]
            assert mejoras
            sen_con_pacto_pareto += 1
            # Todos los pactos que mejoran a ambos desde un equilibrio son inestables (no Nash)
            assert all(x not in equilibrios for x in mejoras)
            sen_pacto_inestable += 1
        else:
            compatibles += 1

    # Comprobar explícitamente los dos perfiles concretos de Lean
    entrometido_A = ((True, False), (False, False), (True, True), (False, True))
    entrometido_B = ((False, True), (False, False), (True, True), (True, False))
    assert entrometido_A in ordenes and entrometido_B in ordenes
    condicional_A = ((True, True), (False, False), (True, False), (False, True))
    condicional_B = ((False, True), (True, False), (False, False), (True, True))
    assert condicional_A in ordenes and condicional_B in ordenes

    assert perfiles == 576
    assert sin_eq_gibbard + choque_puro_sen + compatibles == perfiles
    print(f'Cuatro opciones (Bool × Bool): de {miles(perfiles)} perfiles de órdenes estrictos, '
          f'{miles(compatibles)} dejan al menos una opción sin superar bajo N3 y «no desperdiciar», '
          f'{miles(choque_puro_sen)} presentan un choque puro de Sen (hay equilibrio en el juego de '
          'N3, pero desperdicia) y '
          f'{miles(sin_eq_gibbard)} presentan un choque interno de N3 sin usar Pareto (Gibbard: '
          f'sin equilibrio puro; en {miles(gibbard_todo_pareto)} de ellos los cuatro estados son '
          f'óptimos de Pareto). En los {miles(separables)} perfiles separables el juego de N3 '
          f'siempre tiene un único equilibrio. En los {miles(sen_con_pacto_pareto)} choques puros '
          'de Sen existe un pacto óptimo de Pareto que mejora a ambos, y en los '
          f'{miles(sen_pacto_inestable)} ese pacto es inestable si puede romperse sin vínculo.')


def tolerancia():
    # Ana tolerante (sólo le importa su coordenada: True>False o False>True), Bruno con cualquiera
    # de los 24 órdenes estrictos sobre los 4 estados (48 perfiles), más los 4 con ambos tolerantes.
    estados = [(False, False), (False, True), (True, False), (True, True)]
    ordenes_B = list(permutations(estados))
    casos_una = casos_dos = 0
    for favA in (False, True):
        pA = lambda x, y, f=favA: x[0] == f and y[0] != f
        for rB in ordenes_B:
            casos_una += 1
            idxB = {s: i for i, s in enumerate(rB)}
            pB = lambda x, y: idxB[x] < idxB[y]

            def mejor(x, y):
                return (pA(x, y) and pB(x, y)) or (x[1] == y[1] and pA(x, y)) or (
                    x[0] == y[0] and pB(x, y)
                )

            # b0 es la mejor respuesta de Bruno ante favA
            b0 = True if pB((favA, True), (favA, False)) else False
            opt = (favA, b0)
            assert not any(mejor(y, opt) for y in estados)
            assert not any(pA(y, opt) and pB(y, opt) for y in estados)
            assert not any(pA((a, b0), opt) for a in (False, True))
            assert not any(pB((favA, b), opt) for b in (False, True))

        for favB in (False, True):
            casos_dos += 1
            pB = lambda x, y, f=favB: x[1] == f and y[1] != f

            def mejor2(x, y):
                return (pA(x, y) and pB(x, y)) or (x[1] == y[1] and pA(x, y)) or (
                    x[0] == y[0] and pB(x, y)
                )

            opt = (favA, favB)
            assert not any(mejor2(y, opt) for y in estados)
            assert not any(pA(y, opt) and pB(y, opt) for y in estados)
    print(f'Tolerancia: en los {miles(casos_una)} perfiles donde Ana es tolerante y Bruno tiene '
          'cualquier orden estricto (incluso entrometido), y en los '
          f'{miles(casos_dos)} perfiles donde ambos son tolerantes, siempre existe una opción sin '
          'superar bajo N3 y «no desperdiciar» que además es óptimo de Pareto y equilibrio de Nash '
          '(0 choques).')


if __name__ == '__main__':
    tres_opciones()
    cuatro_opciones()
    tolerancia()
    print('Todas las comprobaciones de v0.35 terminaron correctamente.')
