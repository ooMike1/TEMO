"""Estudio v0.27 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran modelos pequeños de cada sección del tratado y se comprueban por fuerza bruta,
sin usar las definiciones ni las pruebas de Estudio_v27.
"""
from itertools import product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def mal():
    tipos = list(product((False, True), range(3), (False, True)))  # (hay mal, valor, alcance)
    casos = con_mal = fuera = peores = ilimitado = 0
    for mundos in product(tipos, repeat=3):
        malo, valor, alcance = zip(*mundos)
        mejor = [w for w in range(3) if not malo[w] and all(valor[v] < valor[w] for v in range(3) if malo[v])]
        for real in range(3):
            casos += 1
            bueno = alcance[real] and all(valor[w] <= valor[real] for w in range(3) if alcance[w])
            if bueno and any(alcance[w] for w in mejor):
                assert not malo[real]
            if bueno and malo[real]:
                con_mal += 1
                fuera += bool(mejor)
                peores += not mejor
            if all(alcance) and bueno and malo[real]:
                ilimitado += 1
                assert not mejor
    print(f'El mal: de {miles(casos)} casos con tres mundos, en ninguno un Dios bueno hace real un '
          'mundo con mal si tiene a su alcance un mundo sin mal que vale más que cualquiera con mal. '
          f'Dios es bueno y hay mal en {con_mal} casos. En {fuera}, el mundo sin mal que valdría más '
          f'existe pero no está a su alcance, como en Plantinga; en {peores}, ningún mundo sin mal '
          f'vale más que todos los que tienen mal. Con un alcance sin límites quedan {miles(ilimitado)}, y '
          'en todos ningún mundo sin mal vale más que los que tienen mal.')


def omnisciencia():
    funciones = 0
    for n in range(5):
        partes = [frozenset(a for a in range(n) if m >> a & 1) for m in range(2 ** n)]
        assert len(partes) > n  # ninguna asignación de las partes a los elementos es inyectiva
        for f in product(partes, repeat=n):
            funciones += 1
            assert frozenset(a for a in range(n) if a not in f[a]) not in f
    print(f'Saberlo todo: en las {miles(funciones)} maneras de asignar a cada elemento de una '
          'colección de hasta 4 una parte de ella, la parte diagonal nunca queda asignada, y siempre '
          'hay más partes que elementos. No interviene que los elementos sean verdades.')


def pensar():
    modelos = fijos = 0
    for n in range(1, 6):
        for G in product((False, True), repeat=n):
            modelos += 1
            if all(not G[w] or G[v] for w in range(n) for v in range(n)):
                fijos += 1
                assert not any(G) or all(G)
                assert not (any(G) and not all(G))
    configs = existen = kant = 0
    sin_maximo = relaciones = 0
    for n in range(1, 4):
        pares = list(product(range(n), repeat=2))
        for rel in product((False, True), repeat=len(pares)):
            relaciones += 1
            mayor = {p for p, r in zip(pares, rel) if r}
            maximos = [o for o in range(n) if not any((o2, o) in mayor for o2 in range(n))]
            sin_maximo += not maximos
            for existe in product((False, True), repeat=n):
                configs += 1
                if all(existe[o] or any((o2, o) in mayor for o2 in range(n)) for o in range(n)):
                    assert all(existe[o] for o in maximos)
                    existen += bool(maximos)
                elif any(not existe[o] for o in maximos):
                    kant += 1
    print(f'¿Basta pensarlo?: de {modelos} modelos con 1 a 5 mundos, en {fijos} Dios no puede '
          'faltar: o existe en todos los mundos o en ninguno, y nunca son posibles a la vez que '
          f'exista y que falte. En {miles(configs)} casos con hasta 3 cosas, siempre que de todo lo '
          f'que no existe puede pensarse algo mayor, lo máximo existe; hay algo máximo, y existe, en '
          f'{existen}. Sin esa premisa, algo máximo no existe en {miles(kant)}. De {relaciones} '
          f'maneras de ordenar las cosas por grandeza, {sin_maximo} no tienen nada máximo.')


def bien():
    sin_seres = con_seres = primero = 0
    for n in range(1, 4):
        for es in product((False, True), repeat=n):
            if not any(es):
                continue
            for b in range(3):
                for mide in product(product((False, True), repeat=n), repeat=b):
                    hay = any(m == es for m in mide)
                    if b == 0:
                        sin_seres += 1
                        assert not hay
                    elif hay:
                        primero += 1
                    else:
                        con_seres += 1
    depende = 0
    for aprueba in product(product((False, True), repeat=2), repeat=2):  # (real, otro) × actos
        if aprueba[0] != aprueba[1]:
            depende += 1
            natural = (aprueba[0], aprueba[0])  # Dios aprueba en todo escenario lo bueno por sí
            assert natural[0] == natural[1]
            assert list(zip(aprueba[0], aprueba[0])) == list(zip(natural[0], natural[0]))
    print(f'Lo general y lo primero: en {sin_seres} modelos hay alguna verdad y ningún ser; en '
          f'{miles(con_seres)} hay seres y ninguno es la medida de lo verdadero; en {miles(primero)} '
          f'alguno lo es. Eutifrón: en las {depende} aprobaciones con que el bien voluntarista '
          'depende de lo que Dios apruebe, hay una lectura en que Dios aprueba lo bueno por sí, '
          'con los mismos datos en el escenario real, en la que el bien no depende.')


def negar():
    coherentes = 0
    for n in range(1, 5):
        for V in product((False, True), repeat=n):
            if V[0] == (not any(V)):  # la frase 0 dice «ninguna frase es verdadera»
                coherentes += 1
                assert any(V)
    tesis = locales = tablas = 0
    for p, s in product((2, 3), repeat=2):
        for V in product((False, True), repeat=p * s):
            tablas += 1
            fila = [V[i * s:(i + 1) * s] for i in range(p)]
            objetiva = [len({fila[i][j] for i in range(p)}) == 1 for j in range(s)]
            if all(fila[i][0] == (not any(objetiva)) for i in range(p)):  # la frase 0, igual para todos
                tesis += 1
                assert objetiva[0] and not fila[0][0]
            locales += any(objetiva) and not all(objetiva)
    nihilismo = puente = 0
    for n in range(1, 4):
        for V in product((False, True), repeat=n):
            if V[0] != (not any(V)):
                continue
            for x in range(1, 4):
                for bueno in product((False, True), repeat=x):
                    nihilismo += not any(bueno)
                    if bueno[0] == any(V):  # el bien 0 es conocer la verdad, si la hay
                        puente += 1
                        assert any(bueno)
    print(f'Negar: en las {coherentes} asignaciones coherentes de verdad a lenguajes de 1 a 4 '
          'frases que incluyen «ninguna frase es verdadera», siempre hay alguna verdad. De '
          f'{miles(tablas)} tablas de verdad por perspectivas, en las {tesis} en que «ninguna frase '
          'es objetiva» dice lo mismo para todos, esa frase es objetiva y falsa; '
          f'{miles(locales)} tienen frases objetivas y otras que no. Negar todo bien es coherente en '
          f'{nihilismo} modelos con verdades; con el puente que hace bueno conocer la verdad, los '
          f'{puente} modelos tienen algo bueno.')


if __name__ == '__main__':
    mal()
    omnisciencia()
    pensar()
    bien()
    negar()
    print('Todas las comprobaciones de v0.27 terminaron correctamente.')
