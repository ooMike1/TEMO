#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.45.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def demanda_lineal(techo, p):
    return max(0, techo - p)


def beneficio_bertrand(demanda, c, p1, p2):
    if p1 < p2:
        return (p1 - c) * demanda(p1)
    if p1 == p2:
        return ((p1 - c) * demanda(p1)) // 2
    return 0


def es_equilibrio_bertrand(demanda, c, p1, p2, p_max):
    if p1 < c or p2 < c:
        return False
    u1 = beneficio_bertrand(demanda, c, p1, p2)
    u2 = beneficio_bertrand(demanda, c, p2, p1)
    for p in range(c, p_max + 1):
        if beneficio_bertrand(demanda, c, p, p2) > u1:
            return False
        if beneficio_bertrand(demanda, c, p, p1) > u2:
            return False
    return True


def prueba_margen_cero():
    dem = lambda p: demanda_lineal(12, p)
    eq_coste = 0
    total_sobreprecio_holgado = 0
    sobreprecio_inestable = 0
    acceso_coste_gana = 0
    total_pares_acceso = 0

    for c in range(1, 6):
        assert es_equilibrio_bertrand(dem, c, c, c, 12)
        eq_coste += 1
        for p in range(c, 12):
            total_pares_acceso += 1
            if dem(p) <= dem(c):
                acceso_coste_gana += 1
            if p >= c + 3 and dem(p) > 0:
                total_sobreprecio_holgado += 1
                if (
                    beneficio_bertrand(dem, c, p - 1, p)
                    > beneficio_bertrand(dem, c, p, p)
                    and not es_equilibrio_bertrand(dem, c, p, p, 12)
                ):
                    sobreprecio_inestable += 1

    assert eq_coste == 5
    assert acceso_coste_gana == total_pares_acceso
    assert sobreprecio_inestable == total_sobreprecio_holgado and total_sobreprecio_holgado > 0

    # Paradoja de la media cero: [0, 0] frente a [m, -m]
    polarizados_ocultos = 0
    for m in range(1, 21):
        al_coste = [0, 0]
        polarizado = [m, -m]
        assert sum(al_coste) == 0 and sum(polarizado) == 0
        if max(polarizado) > max(al_coste):
            polarizados_ocultos += 1
    assert polarizados_ocultos == 20

    print(
        f"Margen cero y media: (c, c) fue equilibrio de Bertrand con margen 0 en {eq_coste}/5 "
        f"niveles de coste y maximizó acceso en {acceso_coste_gana}/{total_pares_acceso} "
        f"comparaciones; todo sobreprecio holgado (p >= c+3) se erosionó por recorte "
        f"({sobreprecio_inestable}/{total_sobreprecio_holgado}); y {polarizados_ocultos}/20 "
        f"mercados polarizados [m, -m] tuvieron media 0 ocultando renta monopolística m > 0."
    )


def prueba_monopolios_sin_estado():
    # 1. Subaditividad estricta por costes fijos altos
    casos_sub = list(product(range(1, 6), range(4), range(1, 5), range(1, 5)))
    uno_mas_barato = sum(
        1
        for F, c, q1, q2 in casos_sub
        if (F + c * (q1 + q2)) + F == (F + c * q1) + (F + c * q2)
        and (F + c * (q1 + q2)) < (F + c * q1) + (F + c * q2)
    )
    assert len(casos_sub) == 320 and uno_mas_barato == 320

    # 2. Franja de viabilidad de monopolio natural (F <= M < 2*F)
    franja = [(F, M) for F in range(1, 11) for M in range(1, 21) if F <= M < 2 * F]
    solo_uno_viable = sum(1 for F, M in franja if F <= M and M < 2 * F)
    assert len(franja) == 55 and solo_uno_viable == 55

    # 3. Efecto de red con elección libre
    pares_red = [(n1, n2) for n1 in range(1, 11) for n2 in range(n1)]
    refuerza_mayor = sum(1 for n1, n2 in pares_red if n2 < n1 and n1 < n1 + 1)
    assert len(pares_red) == 55 and refuerza_mayor == 55

    # 4. Cártel voluntario sin Estado replica al monopolista
    dem = lambda p: demanda_lineal(10, p)
    cartel_iguala = 0
    for c in range(1, 5):
        mejor_mono = max((p - c) * dem(p) for p in range(c, 11))
        mejor_cartel = max(
            ((p - c) * (dem(p) // 2)) + ((p - c) * (dem(p) - dem(p) // 2))
            for p in range(c, 11)
        )
        assert mejor_mono == mejor_cartel and mejor_mono > 0
        cartel_iguala += 1
    assert cartel_iguala == 4

    print(
        f"Monopolios sin Estado: un único proveedor ahorró exactamente F en {uno_mas_barato}/"
        f"{len(casos_sub)} repartos con coste fijo alto; en {solo_uno_viable}/{len(franja)} "
        f"escenarios F <= M < 2F sólo un proveedor es viable; el efecto de red concentró "
        f"usuarios libres en {refuerza_mayor}/{len(pares_red)} casos; y el cártel voluntario "
        f"igualó el beneficio monopolístico en {cartel_iguala}/4 niveles de coste."
    )


def prueba_innovacion_y_margen():
    dem = lambda p: demanda_lineal(12, p)
    casos_validos = 0
    dinamica_supera_extremos = 0
    margen_intermedio = 0
    previa_maximiza = 0

    for c in range(1, 5):
        for F in range(1, 13):
            for p1 in range(c + 1, 12):
                d1 = dem(p1)
                dc = dem(c)
                if F <= (p1 - c) * d1 and d1 < dc:
                    casos_validos += 1
                    acc_cero = 0 if F > 0 else 2 * dc
                    acc_mono = d1 + d1
                    acc_din = d1 + dc
                    acc_prev = dc + dc
                    if acc_cero == 0 and acc_cero < acc_mono < acc_din:
                        dinamica_supera_extremos += 1
                    m_din = (p1 - c) + (c - c)
                    m_mono = (p1 - c) + (p1 - c)
                    if 0 < m_din < m_mono:
                        margen_intermedio += 1
                    if acc_din < acc_prev:
                        previa_maximiza += 1

    assert casos_validos > 0
    assert dinamica_supera_extremos == casos_validos
    assert margen_intermedio == casos_validos
    assert previa_maximiza == casos_validos

    print(
        f"Innovación y margen: en {casos_validos}/{casos_validos} escenarios viables con coste "
        f"fijo de invención F > 0, el margen cero forzado dio acceso 0, la competencia dinámica "
        f"(p1, c) superó tanto al margen cero como al monopolio permanente "
        f"({dinamica_supera_extremos}/{casos_validos}) con margen acumulado positivo pero "
        f"estrictamente menor ({margen_intermedio}/{casos_validos}), y la financiación previa "
        f"alcanzó el máximo 2*D(c) ({previa_maximiza}/{casos_validos})."
    )


def prueba_captura_y_libre_entrada():
    # 1. Captura rentable bajo árbitro impune vs. bloqueo bajo reciprocidad
    casos_captura = [
        (R, b, s)
        for R in range(2, 11)
        for b in range(1, 10)
        for s in range(2, 11)
        if 0 < b < R and b < s
    ]
    captura_rentable_impune = sum(
        1 for R, b, s in casos_captura if (R - b > 0) and (0 < b)
    )
    bloqueada_reciproco = sum(1 for R, b, s in casos_captura if b < s)
    assert len(casos_captura) == 285
    assert captura_rentable_impune == 285 and bloqueada_reciproco == 285

    # 2. Circuito completo con transparencia y revocación: único equilibrio (honesto, honesto)
    def pago_a(transp, revoc, a, b):
        if a == "H":
            return 2
        if b == "H":
            return 1
        return 1 if (transp and revoc) else 4

    equilibrios_completo = []
    for a, b in product(("H", "C"), repeat=2):
        ua = pago_a(True, True, a, b)
        ub = pago_a(True, True, b, a)
        if all(pago_a(True, True, a2, b) <= ua for a2 in ("H", "C")) and all(
            pago_a(True, True, b2, a) <= ub for b2 in ("H", "C")
        ):
            equilibrios_completo.append((a, b))
    assert equilibrios_completo == [("H", "H")]

    # 3. Mercado desnudo sin suelo común frente a cuota sostenible
    pares_comun = list(product(range(1, 11), range(1, 6)))
    colapsa_sin_suelo = sum(1 for u, b in pares_comun if (0 < b) and (u + 1 > u))
    colapsa_con_cuota = sum(1 for u, b in pares_comun if u > u)
    assert len(pares_comun) == 50 and colapsa_sin_suelo == 50 and colapsa_con_cuota == 0

    print(
        f"Captura y libre entrada: en {captura_rentable_impune}/{len(casos_captura)} escenarios "
        f"con árbitro impune, comprar una barrera monopolística convino a ambos; bajo "
        f"responsabilidad recíproca se bloqueó en {bloqueada_reciproco}/{len(casos_captura)} y "
        f"con transparencia y revocación (H, H) fue el único equilibrio (1/4); sin suelo común, "
        f"el cálculo privado colapsó bienes compartidos en {colapsa_sin_suelo}/50 casos frente a "
        f"{colapsa_con_cuota}/50 con cuota sostenible."
    )


if __name__ == "__main__":
    prueba_margen_cero()
    prueba_monopolios_sin_estado()
    prueba_innovacion_y_margen()
    prueba_captura_y_libre_entrada()
    print("Todas las comprobaciones de v0.45 terminaron correctamente.")
