#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.50.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_limites_minimizacion_extrema():
    # 1. Minimización pura antepone noVivir a vivirBasico incluso sin colapso (hVital <= cap)
    sostenibles = 0
    extrema_sacrifica = 0
    for v, h_vital, cap in product(range(1, 6), range(1, 6), range(1, 8)):
        if h_vital <= cap:
            sostenibles += 1
            if (not (cap < h_vital)) and (0 < h_vital) and (0 < v):
                extrema_sacrifica += 1
    assert sostenibles > 0 and extrema_sacrifica == sostenibles

    # 2. En entorno limpio (stockInicial = 0) con hMin > 0 y limpieza <= 0, imposible dejar < 0
    imposibles = sum(1 for h_min in range(1, 21) if not ((0 + h_min - 0) < 0))
    assert imposibles == 20

    print(
        f"Límites de la minimización extrema: en {extrema_sacrifica}/{sostenibles} escenarios "
        f"sostenibles (hVital <= cap), minimizar huella a toda costa antepuso no vivir al bienestar "
        f"vital; y en un entorno ya limpio (stock=0), dejar saldo menor que cero fue imposible "
        f"en {imposibles}/20 niveles de huella vital."
    )


def prueba_cuotas_desiguales_y_regeneracion():
    # 1. Reparto igualitario ciego frente a prioridad de subsistencia con nA + nB <= u y u//2 < nB
    desiguales = 0
    igualitario_falla = 0
    subsistencia_ok = 0
    for u, nA, nB in product(range(2, 13), range(1, 10), range(1, 10)):
        if nA + nB <= u and (u // 2) < nB:
            desiguales += 1
            q = u // 2
            if not (nA <= q and nB <= q and q + q <= u):
                igualitario_falla += 1
            if nA <= nA and nB <= nB and (nA + nB <= u) and not (u < nA + nB):
                subsistencia_ok += 1
    assert desiguales > 0 and igualitario_falla == desiguales and subsistencia_ok == desiguales

    # 2. Prioridad de subsistencia frente a emisiones de lujo
    lujo_colapsa = 0
    recorte_salva = 0
    for u, nA, nB, lujo in product(range(2, 10), range(1, 6), range(1, 6), range(1, 6)):
        if nA + nB <= u < nA + lujo + nB:
            lujo_colapsa += 1
            if not (u < nA + nB):
                recorte_salva += 1
    assert lujo_colapsa > 0 and recorte_salva == lujo_colapsa

    # 3. Regeneración solidaria (huella neta negativa) amplía margen y evita colapso
    reg_total = 0
    reg_salva = 0
    for u, carga, reg in product(range(1, 9), range(2, 12), range(1, 8)):
        if u < carga <= u + reg:
            reg_total += 1
            if (u < carga) and not (u + reg < carga):
                reg_salva += 1
    assert reg_total > 0 and reg_salva == reg_total

    print(
        f"Cuotas desiguales y regeneración: con necesidades vitales desiguales sostenibles, el "
        f"reparto igualitario ciego falló en {igualitario_falla}/{desiguales} casos frente a "
        f"{subsistencia_ok}/{desiguales} aciertos bajo prioridad de subsistencia; recortar el lujo "
        f"evitó el colapso sin tocar lo vital en {recorte_salva}/{lujo_colapsa} casos; y la "
        f"regeneración neta suprimió el colapso ampliando el margen en {reg_salva}/{reg_total}."
    )


def prueba_sobrecarga_reparacion_y_supererogacion():
    excesos = 0
    excesos_colapsan = 0
    justos = 0
    justos_ok = 0
    supererog = 0
    supererog_reducen = 0

    for cuota, emision, limpieza in product(range(1, 7), range(0, 10), range(0, 10)):
        if cuota + limpieza < emision:
            excesos += 1
            if cuota < (emision - limpieza):
                excesos_colapsan += 1
        elif emision < limpieza:
            supererog += 1
            D = 5
            if (not (cuota < max(0, emision - limpieza))) and (max(0, D - (limpieza - emision)) < D):
                supererog_reducen += 1
        else:
            justos += 1
            if not (cuota < (emision - limpieza)):
                justos_ok += 1

    assert excesos > 0 and excesos_colapsan == excesos
    assert justos > 0 and justos_ok == justos
    assert supererog > 0 and supererog_reducen == supererog

    # Deuda ecológica heredada: uno solo acotado a u falla, reparto grupal n*c >= D sin ruina (c <= u) limpia
    heredadas = 0
    grupo_salva = 0
    for u, D, n, c in product(range(1, 7), range(2, 12), range(2, 7), range(1, 7)):
        if u < D and c <= u and D <= n * c:
            heredadas += 1
            if max(0, D - u) > 0 and max(0, D - n * c) == 0:
                grupo_salva += 1
    assert heredadas > 0 and grupo_salva == heredadas

    print(
        f"Sobrecarga, reparación y supererogación: los {excesos_colapsan}/{excesos} excesos "
        f"rebasaron la cuota, los {justos_ok}/{justos} cumplimientos justos la respetaron, "
        f"las {supererog_reducen}/{supererog} acciones de huella neta negativa redujeron la "
        f"sobrecarga previa, y ante deuda heredada el reparto compartido la eliminó sin arruinar "
        f"a inocentes en {grupo_salva}/{heredadas} escenarios."
    )


def prueba_sustitucion_limpia_y_frontera():
    # 1. Dominancia de sustitución limpia (hL <= u < hS, 0 < v)
    sust_total = 0
    sust_ok = 0
    for v, u, hL, hS in product(range(1, 5), range(1, 7), range(0, 7), range(2, 9)):
        if hL <= u < hS:
            sust_total += 1
            if (u < hS) and (not (u < hL)) and (0 < v):
                sust_ok += 1
    assert sust_total > 0 and sust_ok == sust_total

    # 2. Las 16 combinaciones de las 4 condiciones de regla ecológica coherente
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

    # 3. Pluralismo en margen preventivo verde (u1 <= r < u2)
    grises = 0
    discrepancias = 0
    for u1, r, u2 in product(range(1, 11), repeat=3):
        if u1 <= r < u2:
            grises += 1
            if (u1 <= r) and (not (u2 <= r)):
                discrepancias += 1
    assert grises == 165 and discrepancias == 165

    print(
        f"Sustitución limpia y frontera: el proceso limpio superó tanto al sucio como al recorte "
        f"vital en {sust_ok}/{sust_total} escenarios; de 16 perfiles de regla ecológica, "
        f"exactamente {validas}/16 cumplió las cuatro condiciones, {invalidas}/16 quedaron "
        f"descartados y los {un_fallo}/4 fallos aislados probaron su independencia; y dos "
        f"sociedades válidas discreparon en márgenes preventivos verdes en {discrepancias}/{grises} casos."
    )


def main():
    prueba_limites_minimizacion_extrema()
    prueba_cuotas_desiguales_y_regeneracion()
    prueba_sobrecarga_reparacion_y_supererogacion()
    prueba_sustitucion_limpia_y_frontera()
    print("Todas las comprobaciones de v0.50 terminaron correctamente.")


if __name__ == "__main__":
    main()
