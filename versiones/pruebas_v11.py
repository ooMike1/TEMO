"""Estudio v0.11 · Comprobaciones finitas independientes: ¿justifica una clase el escalón?

Tipos de daño 0..t-1. `g` es el conjunto de pares (d, e) tales que d es más grave que e para
quien lo sufre. Una carga (n, d): n personas con el daño d. Se recorren todas las gravedades
transitivas y asimétricas (órdenes parciales estrictos) sobre tres y cuatro tipos.
"""
from itertools import combinations, product


def gravedades(t):
    pares = [(a, b) for a in range(t) for b in range(t) if a != b]
    for bits in product((0, 1), repeat=len(pares)):
        g = {p for p, b in zip(pares, bits) if b}
        if not any((b, a) in g for a, b in g) and all((a, c) in g for a, b in g for b2, c in g if b == b2):
            yield g


def subconjuntos(elementos):
    elementos = sorted(elementos)
    return [set(c) for r in range(len(elementos) + 1) for c in combinations(elementos, r)]


def separadas(g, alta, t):
    return not any((e, d) in g for d in alta for e in range(t) if e not in alta)


def clase_y_dominancia(g, alta):
    def peor(x, y):
        (a, p), (b, q) = x, y
        if (p in alta) != (q in alta):
            return p in alta
        return b <= a and (p == q or (p, q) in g) and (b < a or (p, q) in g)
    return peor


def numero_primero(g):
    return lambda x, y: y[0] < x[0] or (y[0] == x[0] and (x[1], y[1]) in g)


def premisas(peor, g, alta, t, n_max=3):
    cargas = [(n, d) for n in range(1, n_max + 1) for d in range(t)]
    transitiva = all(peor(x, z) for x in cargas for y in cargas if peor(x, y) for z in cargas if peor(y, z))
    numero = all(peor((m, d), (n, d)) for d in range(t) for n, m in combinations(range(1, n_max + 1), 2))
    gravedad = all(peor((n, d), (n, e)) for n in range(1, n_max + 1) for d, e in g)
    relevancia = not any(peor((m, e), (1, d)) for d in alta for e in range(t) if e not in alta
                         for m in range(1, n_max + 1))
    return transitiva, numero, gravedad, relevancia


def separacion():
    partes = []
    for t in (3, 4):
        ordenes = list(gravedades(t))
        casos = sep = 0
        for g in ordenes:
            for alta in subconjuntos(range(t)):
                casos += 1
                s = separadas(g, alta, t)
                sep += s
                # Con separación, primero la clase y luego la dominancia cumple las cuatro premisas.
                assert all(premisas(clase_y_dominancia(g, alta), g, alta, t)) == s
                # Sin separación, la gravedad fuerza (1, e) peor que (1, d) con e baja y d alta.
                assert s or any((e, d) in g for d in alta for e in range(t) if e not in alta)
                # Primero el número cumple las demás premisas y rompe la relevancia si hay dos clases.
                p = premisas(numero_primero(g), g, alta, t)
                assert p[:3] == (True, True, True) and p[3] == (not alta or len(alta) == t)
        partes.append(f"con {t} tipos, {len(ordenes)} gravedades y {casos} pares de gravedad y clase, {sep} separados")
    return ("Separación: " + "; ".join(partes) + "; en todos, primero la clase y luego la dominancia cumple las"
            " cuatro premisas exactamente cuando las clases están separadas; sin separación, la gravedad fuerza una"
            " comparación que la relevancia prohíbe; primero el número rompe la relevancia si hay dos clases")


def mayor_clase():
    casos = coincide = 0
    for t in (3, 4):
        for g in gravedades(t):
            for basico in subconjuntos(range(t)):
                mayor = {d for d in range(t) if all(e in basico for e in range(t) if e == d or (e, d) in g)}
                validas = [h for h in subconjuntos(basico) if separadas(g, h, t)]
                union = set().union(*validas)
                assert separadas(g, union, t) and union == mayor <= basico
                casos += 1
                coincide += mayor == basico
    return (f"Mayor clase: en {casos} pares de gravedad y clasificación, la mayor clase separada dentro de lo"
            f" básico es única y coincide con la fórmula; coincide con todo lo básico en {coincide}")


def ejemplo():
    total = {(a, b) for a in range(4) for b in range(4) if b < a}
    parcial = total - {(2, 1)}
    basico = {1, 3}
    assert not separadas(total, basico, 4) and separadas(parcial, basico, 4)
    mayor = lambda g: {d for d in range(4) if all(e in basico for e in range(4) if e == d or (e, d) in g)}
    assert mayor(total) == {3} and mayor(parcial) == basico
    return ("Ejemplo: con la gravedad completa, clasificar por el bien afectado no separa y la mayor clase"
            " separada es la muerte; sin comparar el dolor intenso con la restricción breve, separa")


def voorhoeve():
    def umbral(x, y):
        clave = lambda c: min(1, max(0, c[1] - 3))
        return clave(y) < clave(x) or (clave(y) == clave(x) and y[0] + y[1] < x[0] + x[1])

    cargas = [(n, k) for n in range(1, 13) for k in range(1, 6)]
    assert all(umbral(x, z) for x in cargas for y in cargas if umbral(x, y) for z in cargas if umbral(y, z))
    assert umbral((3, 4), (1, 5)) and all(umbral((1, 5), (m, 1)) for m in range(1, 61))
    assert not any(umbral((m, k), (1, l)) for m in range(1, 61) for k in (1, 2, 3) for l in (4, 5))
    # Se salva a los grupos cuya carga no supera ninguna otra del menú; con un orden así, alfa se cumple.
    grupos = [(n, k) for n in range(1, 9) for k in range(1, 6)]
    elige = lambda menu: {x for x in menu if not any(umbral(y, x) for y in menu)}
    menus = [set(c) for r in (2, 3) for c in combinations(grupos, r)]
    for menu in menus:
        e = elige(menu)
        assert e and all(x in elige(sub) for x in e for sub in map(set, combinations(sorted(menu), 2)) if x in sub)
    return (f"Voorhoeve: con la clase alta desde el nivel 4, tres postraciones son peores que una muerte y la"
            f" muerte es peor que cualquier número de daños leves; es transitivo en {len(cargas)} cargas y la"
            f" elección cumple alfa en {len(menus)} menús")


if __name__ == "__main__":
    for prueba in (separacion, mayor_clase, ejemplo, voorhoeve):
        print(prueba())
