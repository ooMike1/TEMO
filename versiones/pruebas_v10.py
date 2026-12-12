"""Estudio v0.10 · Comprobaciones finitas independientes: daños de distinta gravedad.

Una carga (n, k): n personas sufren cada una un daño de gravedad k. `peor(x, y)`: la
carga x es peor que la y. Las relaciones se comprueban en una ventana finita de cargas.
"""
from itertools import combinations, permutations, product

NIVELES = (1, 2, 3)


def ventana(n_max):
    return [(n, k) for n in range(1, n_max + 1) for k in NIVELES]


def filas(peor, cargas):
    # Fila de x: conjunto de bits de las cargas y tales que x es peor que y.
    return [sum(1 << j for j, y in enumerate(cargas) if peor(x, y)) for x in cargas]


def transitiva(peor, cargas):
    f = filas(peor, cargas)
    return all(f[j] & ~f[i] == 0 for i in range(len(cargas)) for j in range(len(cargas)) if f[i] >> j & 1)


def por_clave(c, v):
    return lambda x, y: c(y) < c(x) or (c(y) == c(x) and v(y) < v(x))


prioridad = por_clave(lambda x: x[1], lambda x: x[0])
suma = por_clave(lambda x: 0, lambda x: x[0] * x[1])


def relevantes(x, y):
    return ((x[1] == y[1] and y[0] < x[0]) or (x[1] + 1 == y[1] and 2 * y[0] < x[0]) or
            (x[1] == y[1] + 1 and y[0] < 2 * x[0]) or y[1] + 2 <= x[1])


def dominancia(x, y):
    return y[0] <= x[0] and y[1] <= x[1] and x != y


def umbral(k0):
    return por_clave(lambda x: min(1, max(0, x[1] - k0)), lambda x: x[0] + x[1])


def regimenes():
    n_max = 13
    cargas = ventana(n_max)
    personas = range(1, n_max + 1)

    def propiedades(peor):
        mas = all(peor((m, k), (n, k)) for k in NIVELES for n, m in combinations(personas, 2))
        grave = all(peor((n, k), (n, j)) for n in personas for j, k in combinations(NIVELES, 2))
        asimetrica = not any(peor(x, y) and peor(y, x) for x, y in product(cargas, repeat=2))
        # Pequeños pasos de 1 a 2 y de 2 a 3 para n ≤ 4, con testigo m dentro de la ventana.
        pasos = {k: all(any(peor((m, k), (n, k + 1)) for m in personas) for n in range(1, 5)) for k in (1, 2)}
        irrelevante = not any(peor((m, 1), (1, 3)) for m in personas)
        prioridad_grave = all(peor((1, 3), (m, 1)) for m in personas)
        return mas, grave, asimetrica, transitiva(peor, cargas), pasos[1], pasos[2], irrelevante, prioridad_grave

    # Previsto: número, gravedad, asimetría, transitividad, paso 1→2, paso 2→3, relevancia 1–3 y
    # prioridad de un daño de nivel 3 sobre cualquier número de nivel 1.
    previsto = {
        "prioridad a lo más grave": (prioridad, (True,) * 4 + (False, False, True, True)),
        "suma ponderada": (suma, (True,) * 6 + (False, False)),
        "pretensiones relevantes": (relevantes, (True, True, True, False, True, True, True, True)),
        "dominancia": (dominancia, (True,) * 4 + (False, False, True, False)),
        "umbral en 1": (umbral(1), (True,) * 4 + (False, True, True, True)),
        "umbral en 2": (umbral(2), (True,) * 4 + (True, False, True, True)),
    }
    for nombre, (peor, esperado) in previsto.items():
        p = propiedades(peor)
        assert p == esperado, (nombre, p)
        assert not (p[3] and p[4] and p[5] and p[6]), nombre
    # Ciclo de las pretensiones relevantes: (7, 1) peor que (3, 2), peor que (1, 3), peor que (7, 1).
    assert relevantes((7, 1), (3, 2)) and relevantes((3, 2), (1, 3)) and relevantes((1, 3), (7, 1))
    return (f"Regímenes: en {len(cargas)} cargas, los seis regímenes cumplen exactamente las premisas previstas;"
            " ninguno reúne pequeños pasos, transitividad y relevancia, y la dominancia cumple la relevancia"
            " sin dar prioridad al daño grave")


def alcance():
    # Cierre transitivo de «más es peor» y «más grave es peor»: debe ser la dominancia.
    cargas = ventana(6)
    indice = {x: i for i, x in enumerate(cargas)}
    cierre = [0] * len(cargas)
    for (n, k) in cargas:
        for m in range(n + 1, 7):
            cierre[indice[(m, k)]] |= 1 << indice[(n, k)]
        for k2 in NIVELES:
            if k < k2:
                cierre[indice[(n, k2)]] |= 1 << indice[(n, k)]
    cambio = True
    while cambio:
        cambio = False
        for i in range(len(cargas)):
            nuevo = cierre[i]
            for j in range(len(cargas)):
                if cierre[i] >> j & 1:
                    nuevo |= cierre[j]
            if nuevo != cierre[i]:
                cierre[i], cambio = nuevo, True
    assert cierre == filas(dominancia, cargas)
    pares = sum(bin(f).count("1") for f in cierre)
    return (f"Alcance: en {len(cargas)} cargas, el cierre transitivo del número y la gravedad coincide con la"
            f" dominancia ({pares} pares)")


def tasas():
    # Un daño de nivel hi pesa como t daños de nivel lo; None: el nivel hi pasa siempre delante.
    cargas = ventana(60)

    def regimen(t12, t23, t13):
        t = {(1, 2): t12, (2, 3): t23, (1, 3): t13}

        def peor(x, y):
            (m, a), (n, b) = x, y
            if a == b:
                return n < m
            alto, bajo = (m, n) if a > b else (n, m)
            tasa = t[(min(a, b), max(a, b))]
            if tasa is None:
                return a > b
            return tasa * alto > bajo if a > b else bajo > tasa * alto
        return peor

    transitivos = [(t12, t23, t13) for t12, t23, t13 in product((2, 3, None), (2, 3, None), list(range(2, 10)) + [None])
                   if transitiva(regimen(t12, t23, t13), cargas)]
    # Previsto: tasa lejana igual al producto de las contiguas; si falta un paso, el nivel 3 pasa delante.
    previsto = [(a, b, a * b if a and b else None) for a, b in product((2, 3, None), repeat=2)]
    assert sorted(transitivos, key=str) == sorted(previsto, key=str), transitivos
    assert not any(a and b and c is None for a, b, c in transitivos)
    return (f"Tasas: de 81 regímenes por tasas, {len(transitivos)} son transitivos en {len(cargas)} cargas: la tasa"
            " entre 1 y 3 es el producto de las contiguas o, si falta un paso, el nivel 3 pasa siempre delante;"
            " ninguno tiene pasos y relevancia")


def menus():
    resultados = []
    for n in (3, 4):
        opciones = range(n)
        pares = list(combinations(opciones, 2))
        todos = [frozenset(s) for r in range(1, n + 1) for s in combinations(opciones, r)]
        admiten = aciclicos = 0
        for orientacion in product((0, 1), repeat=len(pares)):
            gana = {frozenset(p): p[o] for p, o in zip(pares, orientacion)}
            supera = lambda x, y: x != y and gana[frozenset((x, y))] == x
            aciclico = not any(supera(a, b) and supera(b, c) and supera(c, a) for a, b, c in permutations(opciones, 3))
            # Por tamaño creciente, cada menú elige todo lo que alfa permite; elegir más en un menú
            # nunca restringe a los mayores, así que existe elección consistente si nunca queda vacío.
            eleccion = {}
            posible = True
            for s in todos:
                if len(s) == 1:
                    eleccion[s] = set(s)
                elif len(s) == 2:
                    eleccion[s] = {gana[s]}
                else:
                    eleccion[s] = {x for x in s if all(x in eleccion[t] for t in todos if t < s and x in t)}
                posible &= bool(eleccion[s])
            admiten += posible
            aciclicos += aciclico
            assert posible == aciclico
        resultados.append((n, 2 ** len(pares), admiten))
    # Con tres opciones, también la búsqueda exhaustiva: 189 funciones de elección por torneo.
    opciones = range(3)
    todos = [frozenset(s) for r in range(1, 4) for s in combinations(opciones, r)]
    subconjuntos = {s: [frozenset(c) for r in range(1, len(s) + 1) for c in combinations(sorted(s), r)] for s in todos}
    for orientacion in product((0, 1), repeat=3):
        gana = {frozenset(p): p[o] for p, o in zip(combinations(opciones, 2), orientacion)}
        validas = 0
        for eleccion in product(*(subconjuntos[s] for s in todos)):
            c = dict(zip(todos, eleccion))
            binaria = all(c[s] == {gana[s]} for s in todos if len(s) == 2)
            alfa = all(x in c[t] for s in todos for x in c[s] for t in todos if t <= s and x in t)
            validas += binaria and alfa
        ciclo = len({gana[frozenset(p)] for p in combinations(opciones, 2)}) == 3
        assert (validas > 0) == (not ciclo)
    texto = "; ".join(f"con {n} opciones, {a} de {t} torneos admiten elección consistente" for n, t, a in resultados)
    return (f"Menús: {texto}, exactamente los que no tienen ciclos; con 3 opciones lo confirma la búsqueda"
            " entre las 189 funciones de elección de cada torneo")


def arc():
    # Agregación de pretensiones relevantes: en cada menú sólo cuentan los grupos con daño a lo
    # sumo un nivel menos grave que el mayor en juego; un nivel más pesa como dos.
    def elige(menu):
        tope = max(k for _, k in menu)
        valor = {g: g[0] * 2 ** g[1] if g[1] >= tope - 1 else 0 for g in menu}
        mejor = max(valor.values())
        return {g for g in menu if valor[g] == mejor}

    a, b, c = (1, 3), (3, 2), (7, 1)
    assert elige({a, b, c}) == {b} and elige({b, c}) == {c} and elige({a, c}) == {a} and elige({a, b}) == {b}
    # Entre dos grupos, se salva a y frente a x exactamente cuando la carga de y es peor.
    cargas = ventana(13)
    pares = 0
    for x, y in combinations(cargas, 2):
        e = elige({x, y})
        assert (e == {y}) == relevantes(y, x) and (e == {x}) == relevantes(x, y)
        pares += 1
    return (f"Pretensiones relevantes: de los tres grupos se salva al de tres y, de este y el de siete, al de siete;"
            f" entre dos grupos coincide con el régimen de Lean en {pares} pares")


if __name__ == "__main__":
    for prueba in (regimenes, alcance, tasas, menus, arc):
        print(prueba())
