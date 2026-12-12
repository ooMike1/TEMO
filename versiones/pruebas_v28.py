"""Estudio v0.28 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran modelos pequeños de cada sección del tratado y se comprueban por fuerza bruta,
sin usar las definiciones ni las pruebas de Estudio_v28.
"""
from itertools import product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def subconjuntos(n):
    return range(1 << n)


def dentro(a, conjunto):
    return conjunto >> a & 1


def validez():
    frases = list(product((False, True), repeat=4))  # verdad en las cuatro situaciones de A y B
    validos = falsos = invalidos = 0
    for p1, p2, c in product(frases, repeat=3):
        valido = all(c[i] for i in range(4) if p1[i] and p2[i])
        validos += valido
        for i in range(4):  # i es la situación real
            if valido:
                assert not (p1[i] and p2[i]) or c[i]
                falsos += not c[i]
            elif p1[i] and p2[i] and c[i]:
                invalidos += 1
    assert [c for c in frases if all(c)] == [(True,) * 4]
    print(f'Válido no es verdadero: de {miles(len(frases) ** 3)} razonamientos con dos premisas sobre '
          f'dos frases simples, {miles(validos)} son válidos. Ninguno de ellos tiene premisas verdaderas '
          f'y conclusión falsa en ninguna de las 4 situaciones posibles; pero en {miles(falsos)} pares de '
          f'razonamiento válido y situación la conclusión es falsa, porque alguna premisa lo es. En '
          f'{miles(invalidos)} pares, un razonamiento no válido tiene premisas y conclusión verdaderas. '
          'Sin premisas sólo se deduce lo que vale en todas las situaciones.')


def descarta(ve, p):
    return all(dentro(v, p) for v in range(3) if ve[v] == ve[0])


def cree(ve, normal, p, w):
    return all(dentro(v, p) for v in range(3) if ve[v] == ve[w] and dentro(v, normal))


def sensible(ve, normal, d, p):
    falsos = [v for v in range(3) if not dentro(v, p)]
    cerca = [v for v in falsos if d[v] == min(d[u] for u in falsos)]
    return bool(dentro(0, p)) and cree(ve, normal, p, 0) and not any(cree(ve, normal, p, v) for v in cerca)


def cierre():
    casos = fallos = mas = 0
    for ve, resto, (d1, d2) in product(product((0, 1), repeat=3), range(4), product((1, 2), repeat=2)):
        normal, d = 1 | resto << 1, (0, d1, d2)  # el mundo real, el 0, es normal y el más cercano
        for p, q in product(subconjuntos(3), repeat=2):
            if not dentro(0, p) or p & ~q:
                continue  # p es verdad en el mundo real e implica q
            casos += 1
            if descarta(ve, p):
                assert descarta(ve, q)
            if sensible(ve, normal, d, p) and cree(ve, normal, q, 0) and not sensible(ve, normal, d, q):
                fallos += 1
            mas += sensible(ve, normal, d, p) and not descarta(ve, p)
    # El zoo de Dretske: 0 cebra, 1 rinoceronte, 2 mula disfrazada; p, es una cebra; q, no es una mula.
    ve, normal, d, p, q = (1, 0, 1), 0b011, (0, 1, 2), 0b001, 0b011
    assert sensible(ve, normal, d, p) and not descarta(ve, p)
    assert cree(ve, normal, q, 0) and not sensible(ve, normal, d, q)
    print(f'Saber lo que se deduce: en {miles(casos)} casos con tres mundos, el saber que descarta todas '
          'las alternativas siempre pasa a lo que se deduce. Con el saber sensible, en '
          f'{miles(fallos)} casos se sabe la premisa, se cree la conclusión que se sigue de ella y no se '
          f'sabe. En {miles(mas)} casos el saber sensible sabe una premisa que el otro no sabe.')


def nuevo():
    reglas = [(x, y) for x, y in product(range(4), repeat=2) if x != y]
    sistemas = aprendidos = largos = 0
    maximo = 0
    for elegidas in subconjuntos(len(reglas)):
        usadas = [reglas[i] for i in range(len(reglas)) if dentro(i, elegidas)]
        cerrados = [v for v in subconjuntos(4) if all(not dentro(x, v) or dentro(y, v) for x, y in usadas)]
        for premisas in subconjuntos(4):
            sistemas += 1
            modelos = [v for v in cerrados if premisas & ~v == 0]
            implicado = (1 << 4) - 1
            for v in modelos:
                implicado &= v
            sabido, paso, pasos = premisas, 0, 0
            while True:
                nuevo_ = 0
                for x, y in usadas:
                    if dentro(x, sabido):
                        nuevo_ |= 1 << y
                nuevo_ &= ~sabido
                if not nuevo_:
                    break
                paso += 1
                aprendidos += bin(nuevo_).count('1')
                sabido |= nuevo_
                pasos = paso
            assert sabido == implicado and all(sabido & ~v == 0 for v in modelos)
            largos += pasos >= 2
            maximo = max(maximo, pasos)
    print(f'Conocimiento nuevo: en {miles(sistemas)} sistemas de 4 frases con reglas «si x, entonces y», '
          'lo que se llega a saber deduciendo es exactamente lo que se sigue de las premisas, y lo '
          'sabido en cada paso deja en pie los mismos modelos. Deduciendo se aprenden '
          f'{miles(aprendidos)} frases que no estaban entre las premisas; en {miles(largos)} sistemas '
          f'hacen falta dos pasos o más, hasta {maximo}.')


def premisas():
    relaciones = sin_ciclo = 0
    for n in range(1, 5):
        pares = [(b, a) for b, a in product(range(n), repeat=2)]
        for r in subconjuntos(len(pares)):
            relaciones += 1
            antes = [0] * n  # antes[a]: lo que va antes de a
            for i, (b, a) in enumerate(pares):
                if dentro(i, r):
                    antes[a] |= 1 << b
            alcanza = antes[:]  # lo que va antes de a, directa o indirectamente
            for _ in range(n):
                alcanza = [x | union(alcanza, x, n) for x in alcanza]
            ciclo = any(dentro(a, alcanza[a]) for a in range(n))
            sostenido = any(all(antes[a] & s for a in range(n) if dentro(a, s))
                            for s in subconjuntos(n) if s)
            assert ciclo == sostenido
            if not ciclo:
                sin_ciclo += 1
                if n <= 3:
                    for s, primera in product(subconjuntos(n), repeat=2):
                        if s and all(dentro(a, primera) or antes[a] & s for a in range(n) if dentro(a, s)):
                            assert s & primera
    sabido = {('a',), ('si', ('a',), ('z',))}
    lista = list(sabido)
    for _ in range(30):
        assert ('z',) not in lista
        derivado = set(lista)
        while True:
            nuevas = {f[2] for f in derivado if f[0] == 'si' and f[1] in derivado} - derivado
            if not nuevas:
                break
            derivado |= nuevas
        assert ('z',) in derivado
        anterior = ('a',)
        for f in reversed(lista):
            anterior = ('y', f, anterior)
        lista.insert(0, ('si', anterior, ('z',)))
    print(f'Las primeras premisas: de {miles(relaciones)} maneras de ordenar hasta 4 cosas, '
          f'{miles(sin_ciclo)} no tienen círculos. En ellas, nada puede saberse si todo lo sabido se '
          'deduce de algo sabido anterior, y todo saber descansa en alguna primera premisa sabida; en '
          'las que tienen círculos, siempre puede. La tortuga añade 30 premisas sin que Z esté entre '
          'ellas, y con la regla Z se acepta en cada paso.')


def union(alcanza, x, n):
    total = 0
    for b in range(n):
        if dentro(b, x):
            total |= alcanza[b]
    return total


def ignorancia():
    modelos = sin_dios = con_puente = fijas = 0
    for k in range(1, 5):
        todo = (1 << k) - 1
        for d, real in product(subconjuntos(k), range(k)):
            modelos += 1
            no_d = todo & ~d
            puente = all(p == todo for p in subconjuntos(k) if dentro(real, p))
            assert puente == (k == 1)
            if (dentro(real, d) or no_d == todo) and no_d != todo:
                assert dentro(real, d)  # con la premisa particular, la reducción funciona
            if puente:
                assert d == todo or no_d == todo
                if no_d != todo:
                    con_puente += 1
                    assert dentro(real, d)
            if no_d != todo and not dentro(real, d):
                sin_dios += 1
                assert not puente
            de_alguna = any(dentro(real, g) and g & ~no_d == 0 for g in subconjuntos(k))
            assert de_alguna == (not dentro(real, d))
            for g in subconjuntos(k):
                if not dentro(real, g):
                    continue
                puente_g = all(g & ~p == 0 for p in subconjuntos(k) if dentro(real, p))
                assert not (puente_g and g & ~d and g & ~no_d)
                fijas += bool(g & ~no_d) and not dentro(real, d)
    print(f'No poder negar: de {miles(modelos)} modelos con 1 a 4 mundos, en {miles(sin_dios)} no se '
          'puede negar a Dios con la lógica sola y Dios no existe; en todos ellos falla la premisa de '
          'que toda verdad se demuestra. Esa premisa sólo vale con un mundo, y entonces Dios se '
          f'demuestra o se refuta: si no se puede negar, existe ({con_puente} modelo). Con premisas '
          f'fijas y verdaderas, en {miles(fijas)} casos no se puede negar a Dios y no existe. Con '
          'premisas verdaderas cualesquiera, que no se pueda negar a Dios equivale siempre a que '
          'exista.')


def moral():
    reglas = list(product(range(4), repeat=4))  # cada regla lleva cada conjunto de actos buenos a uno de debidos
    combinaciones = distinto = vacio = sin_bien = 0
    for b0, b1 in product(range(4), repeat=2):
        for r0, r1 in product(range(len(reglas)), repeat=2):
            combinaciones += 1
            d0, d1 = reglas[r0][b0], reglas[r1][b1]
            if b0 == b1 and r0 == r1:
                assert d0 == d1
            if b0 == b1 and r0 != r1 and d0 != d1:
                distinto += 1
            if b0 == b1 and b0 and r0 == r1 and d0 == 0:
                vacio += 1
            if b0 != b1 and r0 == r1 and d0 == d1 and d0:
                sin_bien += 1
    print(f'Del bien a la moral: en {miles(combinaciones)} combinaciones de dos perspectivas, dos actos, '
          'un juicio del bien y una regla para cada perspectiva, un bien objetivo con la misma regla '
          f'para todos da siempre un deber objetivo. Con un bien objetivo, en {miles(distinto)} '
          f'combinaciones las reglas distintas dan deberes distintos; en {miles(vacio)} la misma regla no '
          f'pide nada aunque haya algo bueno; y en {miles(sin_bien)} un bien que no es objetivo da el mismo '
          'deber, no vacío, a todos.')


if __name__ == '__main__':
    validez()
    cierre()
    nuevo()
    premisas()
    ignorancia()
    moral()
    print('Todas las comprobaciones de v0.28 terminaron correctamente.')
