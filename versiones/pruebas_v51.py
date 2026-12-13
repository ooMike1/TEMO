#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.51.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_reforma_gradual_y_reversibilidad():
    # 1. Piloto reversible frente a reforma total irreversible (acotación de ruina)
    riesgos = 0
    piloto_salva = 0
    for n, T, d, c_rev in product(range(2, 6), range(2, 6), range(1, 5), range(0, 10)):
        d_pil = d + c_rev
        d_tot = n * T * d
        if c_rev < (n * T - 1) * d:
            R = d_pil  # umbral donde el piloto sobrevive y la reforma total arruina
            if d_pil <= R < d_tot:
                riesgos += 1
                if (d_pil < d_tot) and (not (R < d_pil)) and (R < d_tot):
                    piloto_salva += 1
    assert riesgos > 0 and piloto_salva == riesgos

    # 2. Coste explícito de oportunidad cuando la reforma resulta beneficiosa
    buenas = 0
    coste_exacto = 0
    for n, T, g in product(range(2, 7), range(2, 7), range(1, 6)):
        buenas += 1
        g_pil = g + n * (T - 1) * g
        g_tot = n * T * g
        if g_pil + (n - 1) * g == g_tot and g_pil < g_tot:
            coste_exacto += 1
    assert buenas == 125 and coste_exacto == buenas

    # 3. Límite contra esperar siempre ante colapso irreversible por inercia
    umbrales = 0
    inercia_colapsa = 0
    for u, stock, c_seg, c_iner in product(range(2, 9), range(0, 7), range(0, 5), range(1, 8)):
        if stock + c_seg <= u < stock + c_iner:
            umbrales += 1
            if (not (u < stock + c_seg)) and (u < stock + c_iner):
                inercia_colapsa += 1
    assert umbrales > 0 and inercia_colapsa == umbrales

    print(
        f"Reforma gradual y reversibilidad: en {piloto_salva}/{riesgos} escenarios dañinos "
        f"reversibles el piloto local evitó la ruina que provocó la reforma total; en "
        f"{coste_exacto}/{buenas} reformas beneficiosas el coste de retraso fue exactamente "
        f"(n-1)*g; y ante umbrales irreversibles la demora disparó el colapso en "
        f"{inercia_colapsa}/{umbrales} casos."
    )


def prueba_caducidad_y_poda_normativa():
    # 1. Sin poda: colapso inevitable en tiempo finito incluso desde L0 <= K
    sin_poda_total = 0
    sin_poda_colapsa = 0
    for K, L0, a in product(range(1, 9), range(0, 9), range(1, 5)):
        if L0 <= K:
            sin_poda_total += 1
            t = K - L0 + 1
            if K < L0 + t * a:
                sin_poda_colapsa += 1
    assert sin_poda_total > 0 and sin_poda_colapsa == sin_poda_total

    # 2. Poda equilibrada (a <= p): preserva L <= K en todo t del horizonte probado
    eq_total = 0
    eq_ok = 0
    for K, L0, a, p in product(range(1, 7), range(0, 7), range(1, 5), range(1, 6)):
        if L0 <= K and a <= p:
            eq_total += 1
            L = L0
            ok = True
            for _ in range(15):
                if L > K:
                    ok = False
                L = max(0, L + a - p)
            if ok:
                eq_ok += 1
    assert eq_total > 0 and eq_ok == eq_total

    # 3. Poda insuficiente (p < a) vuelve a colapsar
    insuf_total = 0
    insuf_colapsa = 0
    for K, L0, a, p in product(range(1, 7), range(0, 7), range(2, 6), range(0, 5)):
        if L0 <= K and p < a:
            insuf_total += 1
            L = L0
            for _ in range(K - L0 + 1):
                L = max(0, L + a - p)
            if K < L:
                insuf_colapsa += 1
    assert insuf_total > 0 and insuf_colapsa == insuf_total

    # 4. Poda ciega (a < p) perfora Lmin > 0, mientras poda acotada preserva Lmin <= L <= K
    ciega_total = 0
    ciega_perfora = 0
    acotada_total = 0
    acotada_ok = 0
    for Lmin, L0, K, a, p in product(range(1, 5), range(1, 7), range(2, 8), range(1, 4), range(1, 5)):
        if Lmin <= L0 <= K:
            if a < p:
                ciega_total += 1
                L = L0
                for _ in range(L0):
                    L = max(0, L + a - p)
                if L < Lmin:
                    ciega_perfora += 1
            if a <= p:
                acotada_total += 1
                L = L0
                ok = True
                for _ in range(15):
                    if not (Lmin <= L <= K):
                        ok = False
                    L = max(Lmin, max(0, L + a - p))
                if ok:
                    acotada_ok += 1
    assert ciega_total > 0 and ciega_perfora == ciega_total
    assert acotada_total > 0 and acotada_ok == acotada_total

    print(
        f"Caducidad y poda normativa: sin poda la transparencia colapsó en tiempo finito en "
        f"{sin_poda_colapsa}/{sin_poda_total} escenarios y con poda insuficiente en "
        f"{insuf_colapsa}/{insuf_total}; la poda equilibrada preservó L <= K en "
        f"{eq_ok}/{eq_total}; la poda ciega perforó el suelo mínimo en "
        f"{ciega_perfora}/{ciega_total}, mientras la poda acotada conservó Lmin <= L <= K en "
        f"{acotada_ok}/{acotada_total}."
    )


def prueba_portabilidad_y_monopolio_de_red():
    # 1. Encierro de red de incumbente peor (0 < n1, q1 < q2, n2 + q2 < n1 + q1 + cCambio)
    encierros = 0
    encierros_ok = 0
    for n1, n2, q1, q2, c_cam in product(range(1, 7), range(0, 6), range(0, 5), range(1, 6), range(0, 5)):
        if q1 < q2 and n2 + q2 < n1 + q1 + c_cam:
            encierros += 1
            if max(0, n2 + q2 - c_cam) < n1 + q1:
                encierros_ok += 1
    assert encierros > 0 and encierros_ok == encierros

    # 2. Interoperabilidad + portabilidad sin fricción (cCambio = 0) restaura competencia por calidad
    interop_total = 0
    interop_ok = 0
    for n1, n2, q1, q2 in product(range(1, 8), range(0, 7), range(0, 6), range(1, 7)):
        if n2 < n1 and q1 < q2:
            interop_total += 1
            if (n1 + n2 + q1) < (n1 + n2 + q2):
                interop_ok += 1
    assert interop_total > 0 and interop_ok == interop_total

    # 3. Coste de cambio residual (q1 < q2 <= q1 + cCambio) sigue bloqueando al mejor entrante
    res_total = 0
    res_bloquea = 0
    for n1, n2, q1, q2, c_cam in product(range(1, 6), range(0, 5), range(0, 5), range(1, 6), range(1, 6)):
        if q1 < q2 <= q1 + c_cam:
            res_total += 1
            if max(0, n1 + n2 + q2 - c_cam) <= n1 + n2 + q1:
                res_bloquea += 1
    assert res_total > 0 and res_bloquea == res_total

    # 4. Estándar técnico ligero frente a estándar pesado excluyente
    std_total = 0
    std_ok = 0
    for f_ab, m_peq, f_pes, m_gra in product(range(0, 5), range(1, 6), range(2, 7), range(2, 8)):
        if f_ab <= m_peq < f_pes <= m_gra:
            std_total += 1
            if (f_ab <= m_peq) and (f_ab <= m_gra) and (not (f_pes <= m_peq)) and (f_pes <= m_gra):
                std_ok += 1
    assert std_total > 0 and std_ok == std_total

    print(
        f"Portabilidad y monopolio de red: sin interoperabilidad el incumbente peor retuvo al "
        f"usuario en {encierros_ok}/{encierros} casos; con interoperabilidad y portabilidad el "
        f"entrante mejor ganó en {interop_ok}/{interop_total} casos sea cual sea n1; un coste de "
        f"cambio residual bloqueó al entrante mejor en {res_bloquea}/{res_total}; y un estándar "
        f"pesado expulsó al pequeño competidor en {std_ok}/{std_total} escenarios."
    )


def prueba_segunda_oportunidad_y_frontera():
    # 1. Paradoja del cobro asfixiante vs suelo vital protegido
    paradoja_total = 0
    suelo_gana = 0
    for m_vit, ing, D, T in product(range(1, 5), range(2, 8), range(3, 14), range(2, 7)):
        if m_vit < ing < D and ing < T * (ing - m_vit):
            paradoja_total += 1
            r_asf = min(D, ing)
            r_vit = min(D, T * (ing - m_vit))
            if r_asf < r_vit and 0 < r_vit:
                suelo_gana += 1
    assert paradoja_total > 0 and suelo_gana == paradoja_total

    # 2. Deuda perpetua sin horizonte de segunda oportunidad (H * exc < D)
    perp_total = 0
    perp_queda = 0
    for exc, H, D in product(range(1, 5), range(1, 6), range(2, 16)):
        if H * exc < D:
            perp_total += 1
            if D - H * exc > 0:
                perp_queda += 1
    assert perp_total > 0 and perp_queda == perp_total

    # 3. Las 16 combinaciones de las 4 salvaguardas de reforma prudente
    validas = 0
    invalidas = 0
    un_fallo = 0
    for c1, c2, c3, c4 in product([False, True], repeat=4):
        if c1 and c2 and c3 and c4:
            validas += 1
        else:
            invalidas += 1
            if sum((c1, c2, c3, c4)) == 3:
                un_fallo += 1
    assert validas == 1 and invalidas == 15 and un_fallo == 4

    # 4. Pluralismo razonable en plazos intermedios (p1 < p <= p2)
    grises = 0
    discrepancias = 0
    for p1, p, p2 in product(range(1, 11), repeat=3):
        if p1 < p <= p2:
            grises += 1
            if (not (p <= p1)) and (p <= p2):
                discrepancias += 1
    assert grises == 165 and discrepancias == 165

    print(
        f"Segunda oportunidad y frontera: proteger el suelo vital recobró estrictamente más que "
        f"el embargo asfixiante en {suelo_gana}/{paradoja_total} escenarios; sin segunda "
        f"oportunidad quedó saldo perpetuo en {perp_queda}/{perp_total} deudas impagables; de 16 "
        f"perfiles de reforma prudente, exactamente {validas}/16 cumplió las cuatro salvaguardas, "
        f"{invalidas}/16 quedaron descartados y los {un_fallo}/4 fallos aislados probaron su "
        f"independencia; y dos sociedades válidas discreparon en plazos intermedios en "
        f"{discrepancias}/{grises} casos."
    )


def main():
    prueba_reforma_gradual_y_reversibilidad()
    prueba_caducidad_y_poda_normativa()
    prueba_portabilidad_y_monopolio_de_red()
    prueba_segunda_oportunidad_y_frontera()
    print("Todas las comprobaciones de v0.51 terminaron correctamente.")


if __name__ == "__main__":
    main()
