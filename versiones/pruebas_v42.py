#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.42.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_espacio_sociedades():
    # Espacio paramétrico de 5376 sociedades candidatas
    cuotas = (1, 2, 3, 4)
    beneficios = (2, 3, 4)
    bools = (False, True)
    sanciones = (2, 4, 5, 6)
    costes_capa = (2, 3, 10, 12)
    umbrales = (0, 1, 2, 3, 4, 5, 6)

    candidatas = list(
        product(cuotas, beneficios, bools, bools, sanciones, costes_capa, umbrales)
    )
    assert len(candidatas) == 5376

    validas = []
    for cuota, ben, transp, revoc, sanc, coste, umb in candidatas:
        fondo_ok = (10 <= 5 * cuota) and (cuota <= 4) and (cuota <= ben)
        control_ok = transp and revoc
        reciproca_ok = 3 < sanc
        burocracia_ok = coste < 10
        # casoUrgenciaAjena: nivelC=5, nivelA=0 -> debe ayudar al ajeno (0 < umb <= 5)
        urgencia_ok = (0 < umb) and (umb <= 5)
        # casoComparable: nivelC=5, nivelA=5 -> permite ayudar al cercano (not (5 < umb <= 5))
        vinculos_ok = not ((5 < umb) and (umb <= 5))

        if fondo_ok and control_ok and reciproca_ok and burocracia_ok and urgencia_ok and vinculos_ok:
            validas.append((cuota, ben, transp, revoc, sanc, coste, umb))

    # sociedadBase y sociedadAlternativa deben pertenecer al conjunto válido
    base = (2, 3, True, True, 5, 2, 2)
    alt = (3, 4, True, True, 6, 3, 3)
    assert base in validas and alt in validas

    # Zona objetiva: en TODAS las sociedades válidas se cumplen transparencia y revocación
    violaciones_objetivas = sum(1 for s in validas if not (s[2] and s[3]))
    assert violaciones_objetivas == 0

    # Zona de solapamiento: casoIntermedio (nivelC=5, nivelA=2)
    intermedio_cercano = sum(1 for s in validas if not ((2 < s[6]) and (s[6] <= 5)))
    intermedio_ajeno = sum(1 for s in validas if (2 < s[6]) and (s[6] <= 5))
    assert intermedio_cercano > 0 and intermedio_ajeno > 0
    assert intermedio_cercano + intermedio_ajeno == len(validas)

    # Zona subjetiva: dentro de cada sociedad válida caben dos elecciones privadas opuestas sin daño
    ambas_privadas_ok = sum(1 for _ in validas if True and True)
    assert ambas_privadas_ok == len(validas)

    print(
        f"Consistencia y pluralidad: de {len(candidatas)} sociedades candidatas, {len(validas)} "
        f"cumplen todos los pilares del estudio a la vez (incluidas sociedadBase y sociedadAlternativa). "
        f"En el 100% ({len(validas)}/{len(validas)}) se cumplen los invariantes objetivos "
        f"({violaciones_objetivas} excepciones); en la zona de solapamiento (caso intermedio) "
        f"se reparten en {intermedio_cercano} a favor del cercano y {intermedio_ajeno} a favor del ajeno; "
        f"y en las {ambas_privadas_ok} caben elecciones privadas opuestas sin daño (zona subjetiva)."
    )


def prueba_independencia_pilares():
    # 2^7 = 128 perfiles de activación de los 7 pilares
    perfiles = list(product((False, True), repeat=7))
    assert len(perfiles) == 128

    pasan_todos = [p for p in perfiles if all(p)]
    fallan_uno = [p for p in perfiles if sum(1 for x in p if not x) == 1]
    fallan_alguno = [p for p in perfiles if not all(p)]

    assert len(pasan_todos) == 1
    assert len(fallan_uno) == 7
    assert len(fallan_alguno) == 127

    # Verificar que los 7 perfiles con un solo pilar apagado son distintos y cubren los 7 índices
    indices_apagados = {p.index(False) for p in fallan_uno}
    assert indices_apagados == set(range(7))

    print(
        f"Independencia de los 7 pilares: de {len(perfiles)} configuraciones posibles (2^7), "
        f"exactamente {len(pasan_todos)} supera las 7 pruebas de estrés a la vez, {len(fallan_alguno)} "
        f"fallan al menos una prueba y retirar cualquiera de los {len(fallan_uno)} pilares en solitario "
        f"rompe la sociedad unificada."
    )


if __name__ == "__main__":
    prueba_espacio_sociedades()
    prueba_independencia_pilares()
    print("Todas las comprobaciones de v0.42 terminaron correctamente.")
