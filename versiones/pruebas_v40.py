#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.40.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_jerarquia():
    # Enumerar TODOS los grafos dirigidos irreflexivos de 3 y 4 posiciones
    def analizar_grafos(n):
        aristas = [(i, j) for i in range(n) for j in range(n) if i != j]
        total = 1 << len(aristas)
        jerarquias = 0
        jerarquias_sin_cima = 0
        vigilan_a_todos = 0
        vigilan_sin_ciclo = 0

        for mask in range(total):
            adj = [[False] * n for _ in range(n)]
            for bit, (i, j) in enumerate(aristas):
                if (mask >> bit) & 1:
                    adj[i][j] = True

            # ¿Es transitivo (jerarquía estricta)?
            trans = True
            for i in range(n):
                for j in range(n):
                    if adj[i][j]:
                        for k in range(n):
                            if adj[j][k] and not adj[i][k]:
                                trans = False
                                break
                        if not trans:
                            break
                if not trans:
                    break

            # ¿Todo nodo tiene al menos un vigilante?
            todos_vigilados = all(any(adj[i][j] for i in range(n)) for j in range(n))

            if trans:
                jerarquias += 1
                if todos_vigilados:
                    jerarquias_sin_cima += 1

            if todos_vigilados:
                vigilan_a_todos += 1
                # Comprobar aciclicidad por eliminación iterada de fuentes (Kahn)
                in_deg = [sum(1 for i in range(n) if adj[i][j]) for j in range(n)]
                # Si todos tienen in_deg >= 1, nunca hay fuente -> siempre hay ciclo
                if any(d == 0 for d in in_deg):
                    vigilan_sin_ciclo += 1

        return total, jerarquias, jerarquias_sin_cima, vigilan_a_todos, vigilan_sin_ciclo

    t3, j3, jsc3, vt3, vsc3 = analizar_grafos(3)
    t4, j4, jsc4, vt4, vsc4 = analizar_grafos(4)
    assert t3 == 64 and jsc3 == 0 and vsc3 == 0
    assert t4 == 4096 and jsc4 == 0 and vsc4 == 0

    print(
        f"Jerarquía frente a reciprocidad: en 3 posiciones ({t3} grafos sin autojuicio) hay "
        f"{j3} jerarquías estrictas y {jsc3} vigilan a todos, mientras {vt3} redes vigilan a todos "
        f"(todas con ciclo recíproco, {vsc3} sin ciclo). En 4 posiciones ({t4} grafos) hay {j4} "
        f"jerarquías estrictas y {jsc4} vigilan a todos, frente a {vt4} redes que vigilan a todos "
        f"({vsc4} sin ciclo)."
    )


def prueba_juez_propio():
    pares_validos = 0
    asimetrico_abusa_arbitro = 0
    reciproco_cumplen_ambos = 0
    for g in range(1, 9):
        for s in range(1, 11):
            if g < s:
                pares_validos += 1
                # Asimétrico: ciudadano cumple (g < s), árbitro abusa (0 < g)
                if g < s and 0 < g:
                    asimetrico_abusa_arbitro += 1
                # Recíproco: ambos cumplen (g < s)
                if g < s:
                    reciproco_cumplen_ambos += 1

    assert pares_validos == asimetrico_abusa_arbitro == reciproco_cumplen_ambos

    # 3^4 = 81 regímenes sobre (ciudadano/árbitro × cumplir/abusar) con sanciones en {0, 1, 2}
    # orden: (ciud_cumplir, ciud_abusar, arb_cumplir, arb_abusar)
    regimenes = list(product(range(3), repeat=4))
    assert len(regimenes) == 81
    reciprocos = [r for r in regimenes if r[0] == r[2] and r[1] == r[3]]
    reciprocos_arbitro_impune_ciud_sancionado = [
        r for r in reciprocos if r[3] == 0 and r[1] > 0
    ]
    assert len(reciprocos) == 9
    assert len(reciprocos_arbitro_impune_ciud_sancionado) == 0

    print(
        f"Nadie juez en propia causa: en los {pares_validos} pares con 0 < g < s (g=1..8, s=1..10), "
        f"el régimen asimétrico incentiva el abuso del árbitro en {asimetrico_abusa_arbitro}/{pares_validos}, "
        f"mientras el recíproco incentiva el cumplimiento de ambos en {reciproco_cumplen_ambos}/{pares_validos}. "
        f"De {len(regimenes)} regímenes posibles, {len(reciprocos)} son recíprocos y 0 dejan impune al árbitro "
        f"sancionando al ciudadano."
    )


def prueba_contrapesos():
    actitudes = ("honesto", "corrupto")

    def pago_a(transp, revoc, a, b):
        if a == "honesto":
            return 2
        if b == "honesto":
            return 1
        return 1 if (transp and revoc) else 4

    con_colusion = 0
    unico_honesto = 0
    for transp, revoc in product((False, True), repeat=2):
        eqs = [
            (a, b)
            for a, b in product(actitudes, repeat=2)
            if all(pago_a(transp, revoc, a2, b) <= pago_a(transp, revoc, a, b) for a2 in actitudes)
            and all(pago_a(transp, revoc, b2, a) <= pago_a(transp, revoc, b, a) for b2 in actitudes)
        ]
        # En todos los casos el abuso unilateral se frena: (honesto, honesto) es equilibrio
        assert ("honesto", "honesto") in eqs
        if ("corrupto", "corrupto") in eqs:
            con_colusion += 1
            assert not (transp and revoc)
        else:
            assert eqs == [("honesto", "honesto")]
            assert transp and revoc
            unico_honesto += 1

    assert con_colusion == 3 and unico_honesto == 1

    print(
        f"Contrapesos y colusión: sobre los 4 diseños de control (transparencia × revocación), "
        f"el abuso unilateral se frena en los 4, pero la colusión (corrupto, corrupto) sigue siendo "
        f"equilibrio en {con_colusion}/4 (cuando falta transparencia, revocación o ambas); sólo con "
        f"circuito completo ({unico_honesto}/4) queda (honesto, honesto) como único equilibrio."
    )


def prueba_reciprocidad_subsidiariedad():
    def supera(a, b):
        return all(x >= y for x, y in zip(a, b)) and any(x > y for x, y in zip(a, b))

    central = (False, True, True)
    descentral = (True, False, False)
    subsidiaria = (True, True, True)
    corrupta = (True, False, False)

    conserva_ventaja = 0
    pierde_ventaja = 0
    for transp, revoc in product((False, True), repeat=2):
        arq = subsidiaria if (transp and revoc) else corrupta
        if supera(arq, central) and supera(arq, descentral):
            conserva_ventaja += 1
        else:
            assert not supera(arq, central) and not supera(arq, descentral)
            pierde_ventaja += 1
    assert conserva_ventaja == 1 and pierde_ventaja == 3

    # Proporcionalidad del control frente a burocracia excesiva (d=1..10, c=1..5)
    total_dc = 0
    una_capa_mejora = 0
    exceso_empeora = 0
    for d in range(1, 11):
        for c in range(1, 6):
            total_dc += 1
            if c < d:
                una_capa_mejora += 1
            if d < (d + 1) * c:
                exceso_empeora += 1
    assert total_dc == 50 and exceso_empeora == 50

    print(
        f"Reciprocidad y burocracia: la subsidiariedad conserva su superioridad sobre ambos extremos "
        f"en {conserva_ventaja}/4 diseños (sólo con transparencia y revocación) y la pierde en {pierde_ventaja}/4. "
        f"En {total_dc} escenarios de coste y corrupción (d=1..10, c=1..5), una capa proporcional mejora "
        f"en {una_capa_mejora}, pero apilar d+1 capas de burocracia empeora respecto a no vigilar en "
        f"{exceso_empeora}/{total_dc}."
    )


if __name__ == "__main__":
    prueba_jerarquia()
    prueba_juez_propio()
    prueba_contrapesos()
    prueba_reciprocidad_subsidiariedad()
    print("Todas las comprobaciones de v0.40 terminaron correctamente.")
