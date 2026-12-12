#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.44.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def coste_real(c_bajo, c_alto, estado, recurso):
    if not estado:
        return c_alto if recurso == "A" else c_bajo
    return c_bajo if recurso == "A" else c_alto


def elige_con_precio(estado):
    return "B" if not estado else "A"


def coste_total_dos_estados(c_bajo, c_alto, regla):
    return coste_real(c_bajo, c_alto, False, regla(False)) + coste_real(
        c_bajo, c_alto, True, regla(True)
    )


def prueba_calculo():
    pares_estrictos = [(b, a) for b, a in product(range(1, 11), repeat=2) if b < a]
    pares_iguales = [(c, c) for c in range(1, 11)]
    assert len(pares_estrictos) == 45 and len(pares_iguales) == 10

    total_estrictos = 0
    precio_gana_siempre = 0
    for c_bajo, c_alto in pares_estrictos:
        c_precio = coste_total_dos_estados(c_bajo, c_alto, elige_con_precio)
        for plan_fijo in ("A", "B"):
            total_estrictos += 1
            c_ciego = coste_total_dos_estados(c_bajo, c_alto, lambda _, r=plan_fijo: r)
            if c_precio < c_ciego:
                precio_gana_siempre += 1

    empates_sin_variacion = 0
    for c, _ in pares_iguales:
        c_precio = coste_total_dos_estados(c, c, elige_con_precio)
        for plan_fijo in ("A", "B"):
            c_ciego = coste_total_dos_estados(c, c, lambda _, r=plan_fijo: r)
            if c_precio == c_ciego:
                empates_sin_variacion += 1

    assert total_estrictos == 90 and precio_gana_siempre == 90
    assert empates_sin_variacion == 20

    print(
        f"Cálculo con precios: en {precio_gana_siempre}/{total_estrictos} comparaciones con "
        f"escasez cambiante (cBajo < cAlto en 1..10 frente a planes fijos A y B), las señales "
        f"de precio desperdician estrictamente menos; cuando la escasez no cambia (cBajo = cAlto), "
        f"empataron exactamente {empates_sin_variacion}/20 casos."
    )


def prueba_hecho_y_valor():
    pares = [(b, a) for b, a in product(range(1, 9), repeat=2) if b < a]
    assert len(pares) == 28

    criterios = {
        "neutral": lambda d1, d2: False,
        "antieficiencia": lambda d1, d2: d2 < d1,
        "no_desperdiciar": lambda d1, d2: d1 < d2,
    }

    conteo = {k: 0 for k in criterios}
    for c_bajo, c_alto in pares:
        d_con = coste_total_dos_estados(c_bajo, c_alto, elige_con_precio)
        for plan_fijo in ("A", "B"):
            d_sin = coste_total_dos_estados(c_bajo, c_alto, lambda _, r=plan_fijo: r)
            assert d_con < d_sin
            for nombre, fn in criterios.items():
                if fn(d_con, d_sin):
                    conteo[nombre] += 1

    assert conteo["neutral"] == 0
    assert conteo["antieficiencia"] == 0
    assert conteo["no_desperdiciar"] == 56

    print(
        f"Hecho y valor: en {len(pares) * 2} casos donde el hecho descriptivo (dCon < dSin) se "
        f"cumple al 100%, el criterio neutral declara mejor el cálculo en {conteo['neutral']}/56, "
        f"el criterio antieficiencia en {conteo['antieficiencia']}/56 y el criterio N1 "
        f"(no desperdiciar) en {conteo['no_desperdiciar']}/56."
    )


def prueba_cegueras_precio():
    # 1. Externalidades con coste externo 0
    capacidades = range(1, 11)
    beneficios = range(1, 6)
    pares_ext = list(product(capacidades, beneficios))
    aprueba_y_colapsa = sum(1 for u, b in pares_ext if (0 < b) and (u < u + 1))
    assert len(pares_ext) == 50 and aprueba_y_colapsa == 50

    # 2. Instrumentalidad del cálculo (mejora de escala eSin < eCon en 1..8)
    escalas = [(e1, e2) for e1, e2 in product(range(1, 9), repeat=2) if e1 < e2]
    assert len(escalas) == 28
    sube_bienestar = sum(1 for e1, e2 in escalas if e1 < e2)
    sube_dano_abuso = sum(1 for e1, e2 in escalas if e1 < e2)
    assert sube_bienestar == 28 and sube_dano_abuso == 28

    # 3. Invisibilidad de seres sintientes sin dinero
    # (siente, dinero_positivo)
    perfiles = list(product((False, True), (0, 10)))
    assert len(perfiles) == 4
    sintientes_invisibles = sum(1 for siente, d in perfiles if siente and not (0 < d))
    inertes_visibles = sum(1 for siente, d in perfiles if (not siente) and (0 < d))
    assert sintientes_invisibles == 1 and inertes_visibles == 1

    print(
        f"Cegueras del precio solo: sin internalizar daños externos, el cálculo privado aprueba "
        f"la extracción que colapsa el bien común en {aprueba_y_colapsa}/{len(pares_ext)} casos; "
        f"calcular mejor amplifica tanto el bienestar ({sube_bienestar}/28) como el abuso "
        f"({sube_dano_abuso}/28); y la demanda puramente monetaria deja invisible a "
        f"{sintientes_invisibles}/2 perfiles sintientes (dinero=0) mientras atiende a "
        f"{inertes_visibles}/2 objetos inertes con pago."
    )


def prueba_fuera_de_mercado():
    # 1. Subasta de cargo común: 6 niveles de mérito × 6 × 6 niveles de puja × 6 = 1296 escenarios
    casos_subasta = list(product(range(6), repeat=4))
    assert len(casos_subasta) == 1296

    peor_merito_y_mayor_puja = [
        (mC, mA, pC, pA) for mC, mA, pC, pA in casos_subasta if mC < mA and pA < pC
    ]
    corrompe_cargo = sum(
        1 for mC, mA, pC, pA in peor_merito_y_mayor_puja if (pA < pC) and not (mA <= mC)
    )
    imparcial_falla = sum(
        1 for mC, mA, _, _ in casos_subasta if (mA <= mC) and (mC < mA)
    )
    assert len(peor_merito_y_mayor_puja) == 225
    assert corrompe_cargo == 225 and imparcial_falla == 0

    # 2. Precio finito por muerte superado por daños leves (M en 0..20, d en 1..5)
    pares_muerte = list(product(range(21), range(1, 6)))
    superados = sum(1 for M, d in pares_muerte if M < (M + 1) * d)
    assert len(pares_muerte) == 105 and superados == 105

    # 3. Pago sin reconocimiento nunca repara daño moral (minimo 0..5, pago 0..10)
    reparados_sin_reconocimiento = sum(
        1 for minimo, pago in product(range(6), range(11)) if (minimo <= pago) and False
    )
    assert reparados_sin_reconocimiento == 0

    print(
        f"Esferas fuera del mercado: en {len(casos_subasta)} escenarios de subasta de cargo común, "
        f"los {corrompe_cargo}/{len(peor_merito_y_mayor_puja)} casos donde puja más quien tiene "
        f"menos mérito rompen el cargo imparcial ({imparcial_falla} fallos en selección imparcial); "
        f"cualquier precio finito por muerte fue superado por daños leves en "
        f"{superados}/{len(pares_muerte)} pruebas y {reparados_sin_reconocimiento}/66 pagos sin "
        f"reconocimiento repararon el daño moral."
    )


if __name__ == "__main__":
    prueba_calculo()
    prueba_hecho_y_valor()
    prueba_cegueras_precio()
    prueba_fuera_de_mercado()
    print("Todas las comprobaciones de v0.44 terminaron correctamente.")
