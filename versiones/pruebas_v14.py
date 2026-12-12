"""Estudio v0.14 · Comprobaciones finitas independientes: ¿cuánto pesa una muerte?

Daños: una molestia, un dolor intenso pasajero y muertes que quitan 1, 2, … unidades de futuro.
Una carga (n, d): n personas sufren cada una el daño d. La gravedad para quien los sufre viene
dada por un nivel. Con el dolor en el nivel 4, el dolor pesa más que la muerte más corta y la
muerte pesa por el futuro que quita (privación). Con el dolor en el nivel 2, toda muerte pesa más
que cualquier daño pasajero (interrupción).
"""
from itertools import combinations

K, N = 5, 5  # muertes que quitan de 1 a K unidades; cargas de 1 a N personas
MUERTES = [('muerte', f) for f in range(K)]
DANOS = ['molestia', 'dolor'] + MUERTES
CARGAS = [(n, d) for n in range(1, N + 1) for d in DANOS]


def nivel(nd, d):
    return {'molestia': 1, 'dolor': nd}.get(d) or 3 * (d[1] + 1)


def grave(nd):
    return lambda a, b: nivel(nd, b) < nivel(nd, a)


def clase_y_numero(g, alta):
    def peor(x, y):
        (a, p), (b, q) = x, y
        if (p in alta) != (q in alta):
            return p in alta
        return b < a or (b == a and g(p, q))
    return peor


def transitiva(peor, cargas):
    suc = {x: {y for y in cargas if peor(x, y)} for x in cargas}
    return all(suc[y] <= suc[x] for x in cargas for y in suc[x])


def fallos(peor, g, alta):
    # Devuelve las premisas que el régimen incumple en la ventana de cargas.
    numero = all(peor((m, d), (n, d)) for d in DANOS for n in range(1, N) for m in range(n + 1, N + 1))
    gravedad = all(peor((n, d), (n, e)) for n in range(1, N + 1) for d in DANOS for e in DANOS if g(d, e))
    pasos = all(any(peor((m, ('muerte', f)), (n, ('muerte', f + 1))) for m in range(1, 100))
                for f in range(K - 1) for n in range(1, N))
    relevancia = all(not peor((m, e), (1, d)) for d in alta for e in DANOS if e not in alta
                     for m in range(1, N + 1))
    cumple = {'transitividad': transitiva(peor, CARGAS), 'número': numero, 'gravedad': gravedad,
              'pasos': pasos, 'relevancia': relevancia}
    return {k for k, v in cumple.items() if not v}


def alcance():
    lineas = []
    for nd, nombre in ((4, 'privación'), (2, 'interrupción')):
        g = grave(nd)
        validas = []
        for k in range(len(DANOS) + 1):
            for alta in map(set, combinations(DANOS, k)):
                separadas = all(not g(e, d) for d in alta for e in DANOS if e not in alta)
                dentro = [m in alta for m in MUERTES]
                condicion = separadas and (all(dentro) or not any(dentro))
                # Primero la clase y después el número cumple las cinco premisas exactamente
                # cuando las clases están separadas y la alta contiene todas las muertes o ninguna.
                assert (not fallos(clase_y_numero(g, alta), g, alta)) == condicion
                if condicion and any(dentro):
                    validas.append(alta)
        # Con privación, toda clase válida que contiene muertes contiene también el dolor intenso.
        assert nd == 2 or all('dolor' in a for a in validas)
        con_dolor = sum('dolor' in a for a in validas)
        lineas.append(f"{nombre}: {len(validas)} clases válidas con muertes, {con_dolor} con el dolor intenso")
    return (f"Alcance: en las {2 ** len(DANOS)} clases posibles sobre {len(DANOS)} daños y {len(CARGAS)} cargas,"
            " primero la clase y después el número cumple las cinco premisas exactamente cuando las clases"
            " están separadas y la alta contiene todas las muertes o ninguna; " + "; ".join(lineas))


def limite_inferior():
    g = grave(4)
    casos = 0
    for t in range(1, K):
        # La clase de las muertes que quitan t + 1 unidades o más, y de lo que pesa al menos lo mismo.
        alta = {d for d in DANOS if nivel(4, d) >= nivel(4, ('muerte', t))}
        separadas = all(not g(e, d) for d in alta for e in DANOS if e not in alta)
        assert separadas and fallos(clase_y_numero(g, alta), g, alta) == {'pasos'}
        casos += 1
    return (f"Límite inferior: en los {casos} límites posibles entre las muertes, la clase queda separada y"
            " primero la clase y después el número cumple todas las premisas salvo los pasos entre muertes")


def puente():
    # Suma de niveles: un modelo con número, gravedad, transitividad y pasos entre muertes.
    def suma(x, y):
        return x[0] * nivel(4, x[1]) > y[0] * nivel(4, y[1])
    assert not fallos(suma, grave(4), set())
    necesarios = [next(m for m in range(1, 1000) if suma((m, 'dolor'), (1, ('muerte', F)))) for F in range(10)]
    assert necesarios == sorted(necesarios) and necesarios[-1] > necesarios[0]
    # En el régimen por clases con el dolor dentro, dos dolores bastan; con la interrupción, ninguno.
    clase4 = clase_y_numero(grave(4), {d for d in DANOS if nivel(4, d) >= 3})
    clase2 = clase_y_numero(grave(2), set(MUERTES))
    assert all(clase4((2, 'dolor'), (1, m)) for m in MUERTES)
    assert not any(clase2((n, 'dolor'), (1, m)) for m in MUERTES for n in range(1, 1000))
    return ("Puente: con la suma de niveles, los dolores intensos necesarios para superar una muerte crecen"
            f" con el futuro que quita: {', '.join(map(str, necesarios))} para muertes de 1 a 10 unidades; en el"
            " régimen por clases con el dolor dentro bastan 2; si toda muerte pesa más, ninguno hasta 999")


def compensacion():
    casos = 0
    for nd in (4, 2):
        g = grave(nd)
        for cm in range(13):
            for cd in range(7):
                cap = {'molestia': cm, 'dolor': cd}
                c = lambda d: cap.get(d, 0)
                monotona = all(c(a) <= c(b) for a in DANOS for b in DANOS if g(a, b))
                assert monotona == (cd <= cm and (nd == 2 or cd == 0))

                def peor(x, y):
                    k = lambda z: min(1, max(0, z[0] - c(z[1])))
                    return k(y) < k(x) or (k(y) == k(x) and (y[0] < x[0] or (y[0] == x[0] and g(x[1], y[1]))))
                cargas = range(1, 15)
                gravedad = all(peor((n, a), (n, b)) for n in cargas for a in DANOS for b in DANOS if g(a, b))
                compensa = all(not peor((m, a), (n, b)) for a in DANOS for b in DANOS for m in cargas
                               for n in cargas if m <= c(a) and c(b) < n)
                # Primero compensar cumple la gravedad y la compensación exactamente con monotonía.
                assert (gravedad and compensa) == monotona
                casos += 1
    return (f"Compensación: en {casos} repartos de medios, la monotonía falla con privación en cuanto el dolor"
            " intenso puede compensarse; con interrupción basta que no sea más fácil de compensar que la molestia")


if __name__ == '__main__':
    for prueba in (alcance, limite_inferior, puente, compensacion):
        print(prueba())
