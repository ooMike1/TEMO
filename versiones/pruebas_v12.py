"""Estudio v0.12 · Comprobaciones finitas independientes: ¿justifica la reparación el escalón?

Tipos de daño 0..t-1. `g` es el conjunto de pares (d, e) tales que d es más grave que e para
quien lo sufre. `cap[d]` es cuántos daños de tipo d pueden compensarse del todo. Una carga (n, d):
n personas con el daño d. Se recorren todas las gravedades transitivas y asimétricas sobre tres y
cuatro tipos y todas las capacidades de 0 a 2.
"""
from itertools import combinations, product


def gravedades(t):
    pares = [(a, b) for a in range(t) for b in range(t) if a != b]
    for bits in product((0, 1), repeat=len(pares)):
        g = {p for p, b in zip(pares, bits) if b}
        if not any((b, a) in g for a, b in g) and all((a, c) in g for a, b in g for b2, c in g if b == b2):
            yield g


def monotona(g, cap):
    return all(cap[a] <= cap[b] for a, b in g)


def por_claves(clave, resto):
    return lambda x, y: clave(y) < clave(x) or (clave(y) == clave(x) and resto(x, y))


def compensar_primero(g, cap):
    numero = lambda x, y: y[0] < x[0] or (y[0] == x[0] and (x[1], y[1]) in g)
    return por_claves(lambda x: min(1, max(0, x[0] - cap[x[1]])), numero)


def irreparable_primero(g, cap):
    return por_claves(lambda x: int(cap[x[1]] == 0), compensar_primero(g, cap))


def premisas(peor, g, cap, t, n_max=3):
    cargas = [(n, d) for n in range(1, n_max + 1) for d in range(t)]
    suc = {x: {y for y in cargas if peor(x, y)} for x in cargas}
    transitiva = all(suc[y] <= suc[x] for x in cargas for y in suc[x])
    numero = all((n, d) in suc[(m, d)] for d in range(t) for n, m in combinations(range(1, n_max + 1), 2))
    gravedad = all((n, b) in suc[(n, a)] for n in range(1, n_max + 1) for a, b in g)
    compensacion = not any(y in suc[x] for x in cargas if x[0] <= cap[x[1]] for y in cargas if cap[y[1]] < y[0])
    relevancia = not any((1, d) in suc[(m, e)] for d in range(t) if cap[d] == 0 for e in range(t) if cap[e]
                         for m in range(1, n_max + 1))
    return (transitiva, numero, gravedad, compensacion), relevancia


def monotonia_y_alcance():
    partes, casos_alcance = [], 0
    for t in (3, 4):
        ordenes = list(gravedades(t))
        casos = mon = 0
        for g in ordenes:
            for cap in product(range(3), repeat=t):
                casos += 1
                m = monotona(g, cap)
                mon += m
                p, r = premisas(compensar_primero(g, cap), g, cap, t)
                # Primero compensar cumple las cuatro premisas exactamente cuando hay monotonía.
                assert all(p) == m
                if not m:
                    # Sin monotonía, con n = cap[a] la gravedad exige (n, a) peor que (n, b) y la
                    # compensación lo prohíbe.
                    assert any(0 < cap[a] and cap[b] < cap[a] for a, b in g)
                    continue
                # La clase de lo que no admite compensación queda separada.
                assert not any((e, d) in g for d in range(t) if cap[d] == 0 for e in range(t) if cap[e])
                # Primero lo irreparable cumple las premisas y la relevancia; primero compensar las
                # cumple y rompe la relevancia si hay un daño de cada clase.
                pi, ri = premisas(irreparable_primero(g, cap), g, cap, t)
                assert all(pi) and ri and r == (all(cap) or not any(cap))
                peor = compensar_primero(g, cap)
                for d in range(t):
                    if cap[d] == 0:
                        for e in range(t):
                            for n in range(2, 6):
                                casos_alcance += 1
                                # Si los n caben en la capacidad, la compensación prohíbe que pesen
                                # más; si no, primero compensar dice que pesan más.
                                assert peor((n, e), (1, d)) == (n > cap[e])
        partes.append(f"con {t} tipos, {len(ordenes)} gravedades y {casos} pares de gravedad y capacidad, {mon} monótonos")
    return [("Monotonía: " + "; ".join(partes) + "; en todos, primero compensar cumple las cuatro premisas"
             " exactamente cuando la compensación es monótona; sin monotonía, la gravedad fuerza una comparación"
             " que la compensación prohíbe"),
            (f"Alcance: en {casos_alcance} casos de un daño sin compensación posible frente a 2 a 5 daños de otro"
             " tipo, la compensación impide sumar exactamente cuando todos pueden compensarse; la clase de lo que"
             " no admite compensación queda separada; primero lo irreparable cumple las premisas y la relevancia,"
             " y primero compensar las cumple y la rompe")]


def ejemplo():
    total = {(a, b) for a in range(4) for b in range(4) if b < a}
    parcial = total - {(2, 1)}
    costes, medios = (1, 2, 4, None), 12
    cap = tuple(0 if c is None else medios // c for c in costes)
    assert cap == (12, 6, 3, 0) and monotona(total, cap)
    p, _ = premisas(compensar_primero(total, cap), total, cap, 4, n_max=14)
    assert all(p)
    peor = compensar_primero(total, cap)
    assert all(peor((n, e), (1, 3)) == (n > cap[e]) for e in range(3) for n in range(2, 40))
    aut = (12, 0, 3, 0)
    assert not monotona(total, aut) and monotona(parcial, aut)
    return ("Ejemplo: con 12 unidades de medios y costes 1, 2 y 4, frente a una muerte la compensación impide"
            " sumar hasta 12 molestias, 6 restricciones breves y 3 dolores intensos; si la restricción breve no"
            " admite compensación, la monotonía falla con la gravedad completa y se cumple sin comparar el dolor"
            " intenso con la restricción")


def medios():
    vectores = [c for c in product(range(1, 7), repeat=3) if c[0] <= c[1] <= c[2]]
    total = {(a, b) for a in range(4) for b in range(4) if b < a}
    for c in vectores:
        for r in range(21):
            cap = tuple(r // x for x in c) + (0,)
            # Si compensar cuesta más cuanto más grave es el daño, la capacidad es monótona y el
            # daño compensable más grave es el que menos alcance tiene.
            assert monotona(total, cap) and cap[2] == min(cap[:3])
    sin = (0, 0, 0, 0)
    peor = compensar_primero(total, sin)
    assert all(peor((n, e), (1, 3)) for e in range(3) for n in range(2, 40))
    return (f"Medios: con {len(vectores)} vectores de costes crecientes con la gravedad y medios de 0 a 20, la"
            " capacidad es monótona y el daño compensable más grave es el de menor alcance; sin medios, la"
            " compensación no impide sumar nada")


if __name__ == "__main__":
    for linea in monotonia_y_alcance() + [ejemplo(), medios()]:
        print(linea)
