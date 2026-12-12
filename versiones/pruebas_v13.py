"""Estudio v0.13 · Comprobaciones finitas independientes: ¿quién paga la compensación?

Juicio antes del daño. En una población de N personas, según la política, una persona al azar
muere (A salva a las m) o m personas al azar sufren un daño menor (B salva a la una). Cada actitud
ante el riesgo tiene un umbral T: para ella, morir pesa como T veces el daño menor. Sin umbral
(None), ningún riesgo del daño menor compensa un riesgo de muerte.
"""
from fractions import Fraction
from itertools import combinations, combinations_with_replacement


def prefiere_a(T, m, N):
    # Con la escala de la propia persona, A le da un riesgo 1/N de morir y B un riesgo m/N del
    # daño menor.
    return T is not None and -Fraction(T, N) > -Fraction(m, N)


def unanime(pob, m, N=None):
    return all(prefiere_a(T, m, N or m + 1) for T in pob)


def clase_y_dominancia(g, alta):
    def peor(x, y):
        (a, p), (b, q) = x, y
        if (p in alta) != (q in alta):
            return p in alta
        return b <= a and (p == q or (p, q) in g) and (b < a or (p, q) in g)
    return peor


def umbrales():
    casos = 0
    for N in range(2, 41):
        for m in range(1, N):
            for T in range(0, 51):
                casos += 1
                # El umbral no depende del tamaño de la población.
                assert prefiere_a(T, m, N) == (T < m)
            assert not prefiere_a(None, m, N)
    return (f"Umbrales: en {casos} combinaciones de población, número y umbral, quien valora así los riesgos"
            " prefiere salvar a los m exactamente cuando m supera su umbral, sea cual sea el tamaño de la"
            " población; sin umbral, nunca")


def poblaciones():
    actitudes = list(range(1, 7)) + [None]
    total = {(a, b) for a in range(4) for b in range(4) if b < a}
    peor = clase_y_dominancia(total, {3})
    casos = 0
    for k in range(1, 4):
        for pob in combinations_with_replacement(actitudes, k):
            casos += 1
            finitos = None not in pob
            mayor = max((T for T in pob if T is not None), default=0)
            for m in range(1, 15):
                # La persona más reacia fija el número desde el que todos prefieren A.
                assert unanime(pob, m) == (finitos and mayor < m)
            # Primero la clase cumple número, gravedad, transitividad y relevancia; con ella, el
            # Pareto antes del daño se cumple exactamente cuando alguna actitud no tiene umbral.
            pareto = all(peor((m, 2), (1, 3)) for m in range(1, 15) if unanime(pob, m))
            assert pareto == (not finitos)
    return (f"Poblaciones: en {casos} poblaciones con hasta tres actitudes, todas prefieren salvar a los m"
            " exactamente cuando nadie carece de umbral y m supera el mayor; primero la clase cumple el Pareto"
            " antes del daño exactamente cuando alguna actitud no tiene umbral")


def ejemplo():
    desconocida, conocida = (10, 1000), (10, 1000, None)
    assert [m for m in range(1, 2001) if unanime(desconocida, m)] == list(range(1001, 2001))
    assert not any(unanime(conocida, m) for m in range(1, 2001))
    return ("Ejemplo: con umbrales 10 y 1000, todos prefieren salvar a los m exactamente desde 1001; si se"
            " sabe quién morirá, esa persona no lo prefiere nunca y no hay unanimidad")


def pagadores():
    # Si K personas pagan a partes iguales la compensación de m daños de coste c, cada una pierde
    # m·c/K: con K fijo, la parte de cada una crece con m.
    for K in range(1, 30):
        for c in range(1, 6):
            partes = [Fraction(m * c, K) for m in range(1, 60)]
            assert all(a < b for a, b in zip(partes, partes[1:]))
    return "Pagadores: con un número fijo de pagadores, lo que pierde cada uno crece con el número compensado"


if __name__ == "__main__":
    for prueba in (umbrales, poblaciones, ejemplo, pagadores):
        print(prueba())
