"""Estudio v0.33 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran modelos pequeños de cada sección del tratado y se comprueban por fuerza bruta,
sin usar las definiciones ni las pruebas de Estudio_v33.
"""
from itertools import combinations, product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def subconjuntos(elementos):
    elementos = list(elementos)
    for c in range(1 << len(elementos)):
        yield {e for i, e in enumerate(elementos) if c >> i & 1}


def no_superados(conocidos, mejor):
    return [m for m in conocidos if not any(mejor(y, m) for y in conocidos)]


def sin_juez():
    reglas = list(product((False, True), repeat=3))  # estanque, granada, sin escalón

    def supera(x, y):
        return x != y and all(b <= a for a, b in zip(x, y))
    conjuntos = con_mejor = varios = 0
    for conocidas in subconjuntos(reglas):
        if not conocidas:
            continue
        conjuntos += 1
        con_mejor += any(all(supera(m, y) for y in conocidas if y != m) for m in conocidas)
        varios += len(no_superados(conocidas, supera)) > 1
        for p in conocidas:  # juzgada con su propio criterio, cada una gana
            mejor_p = (lambda p: lambda x, y: x == p and y != p)(p)
            assert all(mejor_p(p, y) for y in conocidas if y != p)
    tres = [(False, True, True), (True, False, True), (True, True, False)]
    assert not any(all(supera(m, y) for y in tres if y != m) for m in tres)
    assert no_superados(tres, supera) == tres
    print(f'Sin juez común: de {miles(conjuntos)} conjuntos de reglas de ayuda que aciertan o fallan '
          f'en el estanque, la granada y el escalón, sólo {miles(con_mejor)} tienen una regla mejor '
          f'que todas, y en {miles(varios)} hay varias que nada supera. Entre no desperdiciar, la '
          'suma y la regla de clases intermedias no hay una mejor, y ninguna supera a otra.')


def titulos():
    personas, actos = range(2), range(2)
    ternas = list(product(personas, personas, actos))
    pares = list(product(personas, actos))
    titulos_vistos = enfrentados = 0
    for t in subconjuntos(ternas):
        titulos_vistos += 1
        opuestos = any((k, j, 1 - x) in t for i, j, x in t for k in personas)
        enfrentados += opuestos
        hay_moral = any(all((j, x) in d for _, j, x in t) and
                        not any((j, 1 - x) in d for j, x in d) for d in subconjuntos(pares))
        assert hay_moral == (not opuestos)
        libres = {(i, j, x) for i, j, x in t if not any((k, j, 1 - x) in t for k in personas)}
        assert not any((k, j, 1 - x) in libres for _, j, x in libres for k in personas)
    tres = range(3)  # Ana, Bruno y Carla, que es la única a la que se manda
    asimetricas = []
    for elegidas in product(range(3), repeat=3):  # cada par: nada, uno antes o el otro antes
        antes = set()
        for (a, b), e in zip(combinations(tres, 2), elegidas):
            antes |= [set(), {(a, b)}, {(b, a)}][e]
        asimetricas.append(antes)
    casos = resueltos = abstenciones = 0
    for t in subconjuntos(product(tres, actos)):
        if not any((k, 1 - x) in t for _, x in t for k in tres):
            continue
        for antes in asimetricas:
            casos += 1
            prevalece = {(i, x) for i, x in t
                         if all((i, k) in antes for k in tres if (k, 1 - x) in t)}
            assert not any((k, 1 - x) in prevalece for _, x in prevalece for k in tres)
            resueltos += bool(prevalece)
            abstenciones += not prevalece
    print(f'Títulos que chocan: de {miles(titulos_vistos)} títulos posibles entre dos personas y '
          f'dos actos, en {miles(enfrentados)} alguien tiene el título sobre una persona para una cosa y '
          'alguien, el mismo u otro, para la contraria. Son exactamente los que no caben como autoridad en una moral coherente. Restringidos a '
          'los casos sin oposición, ninguno choca. Con tres personas, en '
          f'{miles(casos)} combinaciones de títulos enfrentados y órdenes de precedencia que no '
          'van en los dos sentidos, el título que prevalece nunca choca; manda alguien en '
          f'{miles(resueltos)} y no manda nadie en {miles(abstenciones)}.')


def acuerdos():
    secuencias = contrarios = 0
    for n in range(1, 4):
        for secuencia in product(product(range(2), range(2)), repeat=n):  # (con quién, qué)
            secuencias += 1
            hechos = {x for _, x in secuencia}
            contrarios += len(hechos) == 2
            prevalecen = {x for n, (_, x) in enumerate(secuencia)  # nada contrario va antes
                          if all(m > n for m, (_, y) in enumerate(secuencia) if y == 1 - x)}
            assert prevalecen == {secuencia[0][1]}
    print(f'Acuerdos: de {miles(secuencias)} series de uno a tres acuerdos de Carla con Ana o con '
          f'Bruno, en {miles(contrarios)} se compromete a cosas contrarias. Si todos valen, la '
          'moral se contradice; si prevalece el primero, nunca.')


def mal_menor():
    rejilla = list(product(range(3), repeat=2))

    def domina(x, y):
        return x != y and y[0] <= x[0] and y[1] <= x[1]
    conjuntos = con_varios = parejas = 0
    for c in range(1, 1 << 9):
        conocidas = [rejilla[i] for i in range(9) if c >> i & 1]
        conjuntos += 1
        k = len(no_superados(conocidas, domina))
        con_varios += k > 1
        parejas += k * (k - 1) // 2
    assert set(no_superados([(1, 2), (2, 1)], domina)) == {(1, 2), (2, 1)}
    print(f'Mal menor: de {miles(conjuntos)} conjuntos de opciones con autonomía y saber de 0 a 2, '
          f'juzgadas igual por todos, {miles(con_varios)} tienen varias que nada supera, con '
          f'{miles(parejas)} parejas de males menores que dos personas podrían querer imponer a la '
          'vez.')


def conceptos():
    elementos = range(2)
    predicados = list(subconjuntos(elementos))
    validas = con_desear = 0
    for imagina, aprueba, reprueba, desea in product(predicados, repeat=4):
        base = reprueba <= imagina and not aprueba & reprueba and reprueba
        assert not (base and imagina <= aprueba)
        validas += bool(base)
        con_desear += bool(base) and imagina <= desea
    actos = ['conocer', 'no conocer', 'cometer', 'abstenerse']
    contrario = dict(zip(actos, ['no conocer', 'conocer', 'abstenerse', 'cometer']))
    otras = [('abstenerse', 'no conocer'), ('cometer', 'conocer'), ('no conocer', 'abstenerse'),
             ('conocer', 'conocer')]
    morales = coherentes = prohiben_sin_conocer = 0
    for debe, extra in product(subconjuntos(actos), subconjuntos(otras)):
        exige = {('conocer', 'cometer')} | extra
        morales += 1
        if any(contrario[a] in debe for a in debe):
            continue
        if any(a in debe and b not in debe for a, b in exige):
            continue
        coherentes += 1
        if 'conocer' in debe:
            assert 'abstenerse' not in debe
        prohiben_sin_conocer += 'abstenerse' in debe
    print(f'Imaginar y conocer: de {miles(len(predicados) ** 4)} repartos de imaginar, aprobar, '
          f'reprobar y desear sobre dos cosas, {miles(validas)} reprueban algo sin aprobarlo y '
          'exigen imaginar lo que reprueban; en ninguno imaginar es aprobar, y en '
          f'{miles(con_desear)} imaginar va con desear. De {miles(morales)} combinaciones de lo que '
          'manda una moral sobre conocer y cometer el mal y de lo que exige cada acto, siempre con '
          f'que conocerlo exige cometerlo, {miles(coherentes)} son coherentes y '
          'mandan lo que exige lo que mandan; ninguna que mande conocer el mal manda abstenerse '
          f'de él, y {miles(prohiben_sin_conocer)} mandan abstenerse sin mandar conocerlo.')


def contenido():
    funciones = empates = 0
    for b in product(range(4), repeat=2):
        funciones += 1
        maximos = [x for x in range(2) if b[x] == max(b)]
        empates += len(maximos) > 1
    personas, actos = range(3), range(2)
    morales = coherentes = 0
    for d in subconjuntos(product(personas, actos)):
        morales += 1
        coherentes += not any((j, 1 - x) in d for j, x in d)
    for manda in subconjuntos(product(personas, actos)):  # privilegio de uno solo
        if any((j, 1 - x) in manda for j, x in manda):
            continue
        t = {(0, j, x) for j, x in manda}
        assert not any((k, j, 1 - x) in t for _, j, x in t for k in personas)
    print(f'Lo que la lógica no fija: de {miles(morales)} morales posibles sobre a quién da cada uno '
          f'el pan, {miles(coherentes)} son coherentes, y la coherencia no elige entre ellas. Un '
          'privilegio de uno solo que no se contradice nunca choca. De '
          f'{miles(funciones)} formas de medir el beneficio de dos opciones de 0 a 3, en '
          f'{miles(empates)} hay empate y «el máximo beneficio» choca; en las demás, no.')


if __name__ == '__main__':
    sin_juez()
    titulos()
    acuerdos()
    mal_menor()
    conceptos()
    contenido()
    print('Todas las comprobaciones de v0.33 terminaron correctamente.')
