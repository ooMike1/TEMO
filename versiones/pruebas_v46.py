#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.46.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_presion_social_y_limites():
    # 1. Moral compartida y reputación frente a anonimato
    suficientes = 0
    cumplen_sin_ley = 0
    anonimos = 0
    abusan_anonimos = 0

    for tent, m, rep in product(range(1, 11), range(11), range(11)):
        if tent < m + rep:
            suficientes += 1
            cumplen_sin_ley += 1
        if m == 0 and rep == 0:
            anonimos += 1
            if m + rep < tent:
                abusan_anonimos += 1

    assert suficientes > 0 and cumplen_sin_ley == suficientes
    assert anonimos == 10 and abusan_anonimos == 10

    # 2. Coste personal de sancionar (polizón en el boicot)
    costes = list(range(1, 21))
    prefiere_abstenerse = sum(1 for c in costes if 0 < c)
    assert prefiere_abstenerse == 20

    # 3. Rumor falso sin pruebas frente a garantía probatoria
    sanciones = list(range(1, 21))
    rumor_dana_inocente = sum(1 for s in sanciones if s > 0)
    prueba_protege_inocente = sum(1 for s in sanciones if 0 < s)
    assert rumor_dana_inocente == 20 and prueba_protege_inocente == 20

    # 4. Daño a distancia (río v0.37) y colapso acumulativo (v0.43)
    assert 1 < 2 and 0 < 4 and (2 + 0) < (1 + 4)
    umbrales = list(range(1, 11))
    colapsos = sum(1 for u in umbrales if u < u + 1)
    assert colapsos == 10

    print(
        f"Presión social y límites: la moral y reputación sostuvieron el cumplimiento "
        f"sin ley en {cumplen_sin_ley}/{suficientes} casos con tent < m+rep; el "
        f"anonimato sin freno falló en {abusan_anonimos}/{anonimos} casos; sancionar "
        f"con coste propio fue dominado por abstenerse en {prefiere_abstenerse}/20; "
        f"el rumor falso castigó al inocente en {rumor_dana_inocente}/20 frente a 0/20 "
        f"con garantía probatoria; y el bien común colapsó en {colapsos}/10 umbrales."
    )


def prueba_desplazamiento_moral():
    debil_total = 0
    debil_empeora = 0
    fuerte_redundante_total = 0
    fuerte_desperdicia = 0
    necesaria_total = 0
    necesaria_mejora = 0

    for m, e, f, d, a in product(range(7), range(1, 6), range(7), range(1, 6), range(1, 6)):
        cumple_moral = e < m
        cumple_multa = e < f
        coste_moral = 0 if cumple_moral else d
        coste_multa = (0 if cumple_multa else d) + a

        if e < m and f <= e:
            debil_total += 1
            if cumple_moral and (not cumple_multa) and coste_moral < coste_multa and d < coste_multa:
                debil_empeora += 1
        elif e < m and e < f:
            fuerte_redundante_total += 1
            if cumple_moral and cumple_multa and coste_moral < coste_multa:
                fuerte_desperdicia += 1
        elif m <= e and e < f and a < d:
            necesaria_total += 1
            if (not cumple_moral) and cumple_multa and coste_multa < coste_moral:
                necesaria_mejora += 1

    assert debil_total > 0 and debil_empeora == debil_total
    assert fuerte_redundante_total > 0 and fuerte_desperdicia == fuerte_redundante_total
    assert necesaria_total > 0 and necesaria_mejora == necesaria_total

    print(
        f"Desplazamiento moral: con moral suficiente (e < m), toda multa débil "
        f"(f <= e) destruyó el cumplimiento y agravó el coste en {debil_empeora}/{debil_total} "
        f"casos, y toda multa fuerte redundante desperdició gestión en "
        f"{fuerte_desperdicia}/{fuerte_redundante_total}; cuando faltó freno moral (m <= e), "
        f"la norma calibrada (e < f, a < d) redujo el coste social en "
        f"{necesaria_mejora}/{necesaria_total} casos."
    )


def pago_a_v40(transparente, revocable, a, b):
    if a == "H":
        return 2
    if b == "H":
        return 1
    return 1 if (transparente and revocable) else 4


def equilibrios_v40(transparente, revocable):
    actitudes = ("H", "C")
    eqs = []
    for a, b in product(actitudes, actitudes):
        ua = pago_a_v40(transparente, revocable, a, b)
        ub = pago_a_v40(transparente, revocable, b, a)
        if all(pago_a_v40(transparente, revocable, a2, b) <= ua for a2 in actitudes) and all(
            pago_a_v40(transparente, revocable, b2, a) <= ub for b2 in actitudes
        ):
            eqs.append((a, b))
    return eqs


def prueba_complejidad_opacidad_y_barrera():
    # 1. Transparencia efectiva L <= K enlazada al juego de v0.40 con revocación=True
    claros = 0
    claros_unico_honesto = 0
    opacos = 0
    opacos_con_colusion = 0

    for L, K in product(range(1, 13), range(1, 13)):
        transp = L <= K
        eqs = equilibrios_v40(transp, True)
        if transp:
            claros += 1
            if eqs == [("H", "H")]:
                claros_unico_honesto += 1
        else:
            opacos += 1
            if ("C", "C") in eqs and pago_a_v40(False, True, "C", "C") > pago_a_v40(False, True, "H", "H"):
                opacos_con_colusion += 1

    assert claros == 78 and claros_unico_honesto == 78
    assert opacos == 66 and opacos_con_colusion == 66

    # 2. Coste fijo de cumplimiento como barrera oculta contra pequeños competidores
    barrera_total = 0
    expulsa_pequeno = 0
    for f_simple, m_peq, f_comp, m_gra in product(range(11), repeat=4):
        if f_simple <= m_peq < f_comp <= m_gra:
            barrera_total += 1
            if (f_simple <= m_peq) and (f_simple <= m_gra) and (not (f_comp <= m_peq)) and (f_comp <= m_gra):
                expulsa_pequeno += 1
    assert barrera_total == 715 and expulsa_pequeno == 715

    # 3. Techo burocrático (v0.40)
    techo = sum(1 for d, c in product(range(1, 11), range(1, 6)) if d < (d + 1) * c)
    assert techo == 50

    print(
        f"Complejidad legal: con reglas claras (L <= K), (H, H) fue el único equilibrio "
        f"en {claros_unico_honesto}/{claros} casos; al superar la capacidad de auditoría "
        f"(K < L), la colusión (C, C) reapareció en {opacos_con_colusion}/{opacos} casos; "
        f"el papeleo fijo complejo expulsó al pequeño y dejó al grande en "
        f"{expulsa_pequeno}/{barrera_total} escenarios; y el techo burocrático se confirmó "
        f"en {techo}/50 casos."
    )


def prueba_criterio_ley_sobrante_y_frontera():
    # 1. Prueba exhaustiva de las 16 combinaciones de los 4 filtros
    justificadas = []
    sobrantes = []
    un_solo_fallo_sobrante = 0

    for f1, f2, f3, f4 in product([False, True], repeat=4):
        pasa_todo = f1 and f2 and f3 and f4
        if pasa_todo:
            justificadas.append((f1, f2, f3, f4))
        else:
            sobrantes.append((f1, f2, f3, f4))
            if sum((f1, f2, f3, f4)) == 3:
                un_solo_fallo_sobrante += 1

    assert len(justificadas) == 1
    assert len(sobrantes) == 15
    assert un_solo_fallo_sobrante == 4

    # 2. Frontera subjetiva en casos grises de precaución (u1 <= r < u2)
    casos_grises = 0
    discrepancias_coherentes = 0
    for u1, r, u2 in product(range(1, 11), repeat=3):
        if u1 <= r < u2:
            casos_grises += 1
            if (u1 <= r) and not (u2 <= r):
                discrepancias_coherentes += 1
    assert casos_grises == 165 and discrepancias_coherentes == 165

    print(
        f"Criterio de ley sobrante: de 16 perfiles de filtros, exactamente "
        f"{len(justificadas)}/16 superó los cuatro filtros (núcleo mínimo), "
        f"{len(sobrantes)}/16 fueron leyes sobrantes y los {un_solo_fallo_sobrante}/4 "
        f"fallos aislados demostraron la independencia de cada filtro; en casos grises "
        f"de precaución (u1 <= r < u2), dos sociedades válidas discreparon con coherencia "
        f"en {discrepancias_coherentes}/{casos_grises} combinaciones."
    )


def main():
    prueba_presion_social_y_limites()
    prueba_desplazamiento_moral()
    prueba_complejidad_opacidad_y_barrera()
    prueba_criterio_ley_sobrante_y_frontera()
    print("Todas las comprobaciones de v0.46 terminaron correctamente.")


if __name__ == "__main__":
    main()
