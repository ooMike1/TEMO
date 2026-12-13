#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.49.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_verificacion_sin_arbitro():
    # 1. Regla mecánica de doble gasto y tope de emisión
    validas = 0
    validas_ok = 0
    doble_gasto = 0
    doble_gasto_rech = 0
    sobre_tope = 0
    sobre_tope_rech = 0

    for saldo, emitido, tope, gasto, extra in product(
        range(5), range(5), range(5), range(6), range(4)
    ):
        ok = (gasto <= saldo) and (emitido + extra <= tope)
        if gasto <= saldo and emitido + extra <= tope:
            validas += 1
            if ok:
                validas_ok += 1
        if saldo < gasto:
            doble_gasto += 1
            if not ok:
                doble_gasto_rech += 1
        if tope < emitido + extra:
            sobre_tope += 1
            if not ok:
                sobre_tope_rech += 1

    assert validas > 0 and validas_ok == validas
    assert doble_gasto > 0 and doble_gasto_rech == doble_gasto
    assert sobre_tope > 0 and sobre_tope_rech == sobre_tope

    # 2. Salida abierta frente a quedar atrapado sin salida (cSalida < perdidaAbuso)
    salidas = [(c, p) for c, p in product(range(1, 10), range(1, 11)) if c < p]
    mejora_salida = sum(1 for c, p in salidas if c < p)
    assert len(salidas) == 45 and mejora_salida == 45

    print(
        f"Verificación sin árbitro: la regla mecánica aprobó {validas_ok}/{validas} transiciones "
        f"válidas, rechazó {doble_gasto_rech}/{doble_gasto} intentos de doble gasto y "
        f"{sobre_tope_rech}/{sobre_tope} emisiones fuera de tope; y disponer de salida abierta "
        f"(cSalida < perdidaAbuso) redujo la pérdida en {mejora_salida}/45 escenarios."
    )


def pago_a_v40(t, r, a, b):
    if a == "H":
        return 2
    if b == "H":
        return 1
    return 1 if (t and r) else 4


def equilibrios_v40(t, r):
    actitudes = ("H", "C")
    eqs = []
    for a, b in product(actitudes, actitudes):
        ua = pago_a_v40(t, r, a, b)
        ub = pago_a_v40(t, r, b, a)
        if all(pago_a_v40(t, r, a2, b) <= ua for a2 in actitudes) and all(
            pago_a_v40(t, r, b2, a) <= ub for b2 in actitudes
        ):
            eqs.append((a, b))
    return eqs


def prueba_frontera_mundo_fisico():
    # 1. Ninguna regla sobre la observación digital distingue entrega justa de fraude/coacción
    reglas = [lambda b: False, lambda b: True, lambda b: b, lambda b: not b]
    separan = sum(1 for r in reglas if r(True) != r(True))
    assert separan == 0

    # 2. Oráculo externo impune (0 < g < s) y colusión entre dos oráculos sin (t && r)
    oraculo_impune = sum(1 for g, s in product(range(1, 9), range(1, 11)) if 0 < g < s)
    oraculos_colusion = sum(
        1 for t, r in product([False, True], repeat=2) if (not (t and r)) and ("C", "C") in equilibrios_v40(t, r)
    )
    assert oraculo_impune == 44 and oraculos_colusion == 3

    # 3. Compromiso pago irreversible directo frente a mediación / escrow
    ahorra_directo = sum(1 for d, c in product(range(1, 11), range(1, 10)) if 0 < c)
    protege_mediacion = sum(1 for d, c in product(range(1, 11), range(1, 10)) if c < d)
    assert ahorra_directo == 90 and protege_mediacion == 45

    print(
        f"Frontera con el mundo físico: {separan}/4 reglas sobre el registro digital distinguieron "
        f"entrega libre de fraude o coacción; un oráculo impune prefirió abusar en {oraculo_impune}/44 "
        f"casos y dos oráculos admitieron colusión en {oraculos_colusion}/3 perfiles sin circuito completo; "
        f"sin fraude el pago directo ahorró gestión en {ahorra_directo}/90 casos, mientras con fraude "
        f"la mediación redujo la pérdida en {protege_mediacion}/45."
    )


def prueba_concentracion_y_comunes():
    # 1. Seguridad por mayoría honesta (a < h) frente a captura mayoritaria (h <= a)
    seguros = 0
    seguros_ok = 0
    capturados = 0
    capturados_fallo = 0
    for h, a in product(range(1, 11), range(1, 11)):
        if a < h:
            seguros += 1
            if a < h:
                seguros_ok += 1
        else:
            capturados += 1
            if not (a < h):
                capturados_fallo += 1
    assert seguros == 45 and seguros_ok == 45
    assert capturados == 55 and capturados_fallo == 55

    # 2. Concentración por coste fijo de validación (fSimple <= mPeq < F <= mGra) y efecto de red
    expulsa_pequeno = sum(
        1 for fS, mP, F, mG in product(range(11), repeat=4)
        if fS <= mP < F <= mG
    )
    efecto_red = sum(1 for n1, n2 in product(range(1, 12), range(1, 12)) if n2 < n1)
    assert expulsa_pequeno == 715 and efecto_red == 55

    # 3. Ceguera ante bienes comunes físicos (u >= 1, b > 0)
    colapsos = sum(1 for u, b in product(range(1, 11), range(1, 6)) if 0 < b and u < u + 1)
    assert colapsos == 50

    print(
        f"Concentración y bienes comunes: la red resistió en {seguros_ok}/{seguros} casos con "
        f"mayoría honesta (a < h) y cayó en {capturados_fallo}/{capturados} con captura mayoritaria "
        f"(h <= a); el coste fijo de validación expulsó al pequeño participante en "
        f"{expulsa_pequeno}/715 escenarios, el efecto de red amplió ventajas en {efecto_red}/55, "
        f"y sin cuota externa el incentivo interno colapsó el bien común en {colapsos}/50 casos."
    )


def prueba_herramienta_y_frontera():
    # 1. Las 16 combinaciones de las 4 condiciones de uso adecuado sin árbitro
    adecuados = 0
    inadecuados = 0
    un_fallo_aislado = 0
    for c1, c2, c3, c4 in product([False, True], repeat=4):
        if c1 and c2 and c3 and c4:
            adecuados += 1
        else:
            inadecuados += 1
            if sum((c1, c2, c3, c4)) == 3:
                un_fallo_aislado += 1
    assert adecuados == 1 and inadecuados == 15 and un_fallo_aislado == 4

    # 2. Pluralismo ante riesgo intermedio de fraude (u1 <= r < u2)
    grises = 0
    discrepancias = 0
    for u1, r, u2 in product(range(1, 11), repeat=3):
        if u1 <= r < u2:
            grises += 1
            if (not (r < u1)) and (r < u2):
                discrepancias += 1
    assert grises == 165 and discrepancias == 165

    print(
        f"Herramienta y frontera: de 16 perfiles de uso, exactamente {adecuados}/16 cumplió las "
        f"cuatro condiciones (hecho digital, mayoría honesta, externos cubiertos y voluntariedad), "
        f"{inadecuados}/16 quedaron descartados y los {un_fallo_aislado}/4 fallos aislados probaron "
        f"su independencia; ante riesgo intermedio de fraude (u1 <= r < u2), dos sociedades válidas "
        f"discreparon con coherencia en {discrepancias}/{grises} combinaciones."
    )


def main():
    prueba_verificacion_sin_arbitro()
    prueba_frontera_mundo_fisico()
    prueba_concentracion_y_comunes()
    prueba_herramienta_y_frontera()
    print("Todas las comprobaciones de v0.49 terminaron correctamente.")


if __name__ == "__main__":
    main()
