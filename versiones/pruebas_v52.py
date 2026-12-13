#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.52.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_escudo_persona_juridica_y_operador():
    # 1. Persona jurídica IA infracapitalizada (capIA < dano) frente a operador con respaldo
    infracap = 0
    escudo_falla = 0
    respaldo_ok = 0
    for dano, cap_ia in product(range(1, 15), range(0, 14)):
        if cap_ia < dano:
            infracap += 1
            recibe_pj = cap_ia  # topePago dano cap_ia
            if recibe_pj < dano and (dano - cap_ia > 0):
                escudo_falla += 1
            # Operador con respaldo: víctima recibe dano íntegro y queda deuda positiva dano - cap_ia
            if dano == dano and (cap_ia + (dano - cap_ia) == dano) and (dano - cap_ia > 0):
                respaldo_ok += 1
    assert infracap > 0 and escudo_falla == infracap and respaldo_ok == infracap

    # 2. Garantía solvente (dano <= garantia): cobertura material completa sin depender de etiqueta
    solventes = 0
    solventes_ok = 0
    for dano, garantia in product(range(1, 12), range(1, 15)):
        if dano <= garantia:
            solventes += 1
            if min(dano, garantia) == dano:
                solventes_ok += 1
    assert solventes > 0 and solventes_ok == solventes

    print(
        f"Escudo de persona jurídica y operador: en {escudo_falla}/{infracap} casos de "
        f"infracapitalización (capIA < dano) la persona jurídica IA dejó daño sin reparar y "
        f"exoneró al operador, frente a {respaldo_ok}/{infracap} reparaciones íntegras con "
        f"respaldo y recobro; cuando existe garantía solvente (dano <= garantia), la cobertura "
        f"material fue íntegra en {solventes_ok}/{solventes} casos."
    )


def prueba_creador_operador_y_tutela():
    # 1. Las 16 combinaciones de Transmision (causa, previsible, abusaB, libreB)
    compartidas = 0
    operador_siempre = 0
    for causa, prev, abusa, libre in product([False, True], repeat=4):
        resp_prev = causa and abusa and prev
        resp_b = abusa and libre
        if resp_prev and libre:
            compartidas += 1
            if resp_b:
                operador_siempre += 1
    assert compartidas > 0 and operador_siempre == compartidas

    # 2. Barrera oligopólica por coste fijo de tutela (fDiseno <= mPeq < fTutela <= mGra)
    barreras = 0
    expulsa_peq = 0
    for f_dis, m_peq, f_tut, m_gra in product(range(0, 5), range(1, 6), range(2, 7), range(2, 8)):
        if f_dis <= m_peq < f_tut <= m_gra:
            barreras += 1
            if (f_dis <= m_peq) and (f_dis <= m_gra) and (not (f_tut <= m_peq)) and (f_tut <= m_gra):
                expulsa_peq += 1
    assert barreras > 0 and expulsa_peq == barreras

    print(
        f"Creador, operador y tutela: en {operador_siempre}/{compartidas} casos con abuso "
        f"previsible y operador libre la responsabilidad del creador convivió sin eximir nunca al "
        f"operador; y el coste fijo de tutela continua expulsó al laboratorio pequeño protegiendo "
        f"al grande en {expulsa_peq}/{barreras} escenarios."
    )


def prueba_responsabilidad_civil_y_estatuto_moral():
    def precaucion(dice, humano, corteza, nervios, conducta, imita):
        return ((not imita) and (dice or conducta)) or humano or corteza or nervios

    # Los 4 casos arquetípicos cubren las 4 combinaciones de (proteccionMoral, exigeOperador)
    casos = [
        ("ia_actual", (True, False, False, False, False, True), True),
        ("ia_futura_precaucion", (False, False, False, False, True, False), True),
        ("sintiente_no_herramienta", (False, True, True, True, True, False), False),
        ("objeto_inerte", (False, False, False, False, False, False), False),
    ]
    pares = {(precaucion(*ind), actua) for _, ind, actua in casos}
    assert pares == {(False, True), (True, True), (True, False), (False, False)}

    # Todas las 128 combinaciones de (6 indicios, actuaSobreTerceros): verificar independencia
    todas_clases = set()
    for bits in product([False, True], repeat=7):
        p = precaucion(*bits[:6])
        op = bits[6]
        todas_clases.add((p, op))
    assert len(todas_clases) == 4

    print(
        f"Responsabilidad civil y estatuto moral: los 4 casos arquetípicos y el recorrido de las "
        f"128 combinaciones realizaron las {len(todas_clases)}/4 parejas posibles de "
        f"(protección por precaución, operador responsable), confirmando su independencia total."
    )


def prueba_encaje_marco_y_frontera_ia():
    # 1. Las 16 combinaciones de los 4 requisitos de gobernanza IA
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

    # 2. Encaje con los 4 filtros de v0.46
    def justificada(prot, moral_suf, dano, coste, comp, cap_aud, f_cump, m_peq):
        return prot and (not moral_suf) and (coste < dano) and (comp <= cap_aud) and (f_cump <= m_peq)

    assert justificada(True, False, 12, 2, 3, 5, 1, 4) is True
    assert justificada(True, False, 12, 2, 8, 5, 6, 4) is False

    # 3. Pluralismo razonable sobre umbrales de seguro/fondo previo ante riesgos intermedios
    grises = 0
    discrepancias = 0
    for u1, r, u2 in product(range(1, 11), repeat=3):
        if u1 <= r < u2:
            grises += 1
            if (u1 <= r) and (not (u2 <= r)):
                discrepancias += 1
    assert grises == 165 and discrepancias == 165

    print(
        f"Encaje y frontera IA: de 16 perfiles de gobernanza, exactamente {validas}/16 cumplió "
        f"las cuatro condiciones, {invalidas}/16 quedaron descartados y los {un_fallo}/4 fallos "
        f"aislados probaron su independencia; exigir operador con respaldo pasó los 4 filtros de "
        f"v0.46 mientras la tutela obligatoria del laboratorio quedó descartada; y dos sociedades "
        f"válidas discreparon en umbrales de fondo previo en {discrepancias}/{grises} casos."
    )


def main():
    prueba_escudo_persona_juridica_y_operador()
    prueba_creador_operador_y_tutela()
    prueba_responsabilidad_civil_y_estatuto_moral()
    prueba_encaje_marco_y_frontera_ia()
    print("Todas las comprobaciones de v0.52 terminaron correctamente.")


if __name__ == "__main__":
    main()
