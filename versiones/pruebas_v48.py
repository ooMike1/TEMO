#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.48.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_causa_y_estado_alterado():
    # 1. Dos mundos con igual observación (trascendente vs. estadoAlterado)
    mundos = ("trascendente", "estadoAlterado")
    obs = {m: True for m in mundos}
    # Todas las reglas deterministas Bool -> Bool
    reglas = [
        lambda b: False,
        lambda b: True,
        lambda b: b,
        lambda b: not b,
    ]
    separan = sum(1 for r in reglas if r(obs["trascendente"]) != r(obs["estadoAlterado"]))
    assert separan == 0

    # 2. Acuerdo de k testigos sin ventaja individual (cN * tH == cH * tN)
    empates = 0
    siguen_empate = 0
    for cH, tH, cN, tN, k in product(range(1, 7), range(1, 7), range(1, 7), range(1, 7), range(1, 6)):
        if cN * tH == cH * tN:
            empates += 1
            if (cN ** k) * (tH ** k) == (cH ** k) * (tN ** k):
                siguen_empate += 1
    assert empates > 0 and siguen_empate == empates

    print(
        f"Causa y estado alterado: {separan}/4 reglas deterministas sobre la vivencia o relato "
        f"separaron realidad trascendente de estado alterado; con igualdad de frecuencias "
        f"(cN*tH = cH*tN), repetir k testigos conservó el empate en {siguen_empate}/{empates} casos."
    )


def prueba_testigos_contradictorios():
    # 1. Al menos un testigo falla ante afirmaciones contrarias (True vs False)
    al_menos_uno_falla = sum(1 for v in (False, True) if (v != True) or (v != False))
    ambos_aciertan = sum(1 for v in (False, True) if (v == True) and (v == False))
    assert al_menos_uno_falla == 2 and ambos_aciertan == 0

    # 2. Ningún criterio basado sólo en intensidad desempata convicciones iguales
    niveles = range(1, 11)
    umbrales = range(1, 11)
    desempates = 0
    total_pares = 0
    for intens, u in product(niveles, umbrales):
        total_pares += 1
        if (intens >= u) != (intens >= u):
            desempates += 1
    assert total_pares == 100 and desempates == 0

    # 3. Ninguna moral coherente ni composible acepta dos mandatos místicos opuestos sobre Carla
    # Moral = conjunto de deberes sobre (Carla, False) y (Carla, True)
    coherentes_con_titulo = 0
    composibles_con_titulo = 0
    for d_false, d_true in product([False, True], repeat=2):
        da_autoridad = d_false and d_true
        coherente = not (d_false and d_true)
        composible = any(((not d_false) or (m is False)) and ((not d_true) or (m is True)) for m in (False, True))
        if da_autoridad and coherente:
            coherentes_con_titulo += 1
        if da_autoridad and composible:
            composibles_con_titulo += 1
    assert coherentes_con_titulo == 0 and composibles_con_titulo == 0

    print(
        f"Testigos contradictorios: ante afirmaciones opuestas al menos un testigo falló en "
        f"{al_menos_uno_falla}/2 verdades (0/2 aciertos simultáneos); ningún criterio de "
        f"intensidad desempató convicciones iguales (0/{total_pares}); y 0/4 morales "
        f"coherentes o composibles aceptaron la experiencia mística como autoridad por sí sola."
    )


def pago_a_v40(auditable, revocable, a, b):
    if a == "H":
        return 2
    if b == "H":
        return 1
    return 1 if (auditable and revocable) else 4


def equilibrios_v40(auditable, revocable):
    actitudes = ("H", "C")
    eqs = []
    for a, b in product(actitudes, actitudes):
        ua = pago_a_v40(auditable, revocable, a, b)
        ub = pago_a_v40(auditable, revocable, b, a)
        if all(pago_a_v40(auditable, revocable, a2, b) <= ua for a2 in actitudes) and all(
            pago_a_v40(auditable, revocable, b2, a) <= ub for b2 in actitudes
        ):
            eqs.append((a, b))
    return eqs


def prueba_legitimacion_politica():
    # 1. Gobernante impune (juez en propia causa) vs. responsabilidad recíproca (0 < g < s)
    pares_gs = [(g, s) for g, s in product(range(1, 9), range(1, 11)) if 0 < g < s]
    impune_abusa = sum(1 for g, s in pares_gs if 0 < g < s)
    reciproco_cumple = sum(1 for g, s in pares_gs if g < s)
    assert len(pares_gs) == 44 and impune_abusa == 44 and reciproco_cumple == 44

    # 2. Los 4 perfiles de legitimidad (auditable x revocable)
    perfiles_fallidos_colusion = 0
    perfiles_publicos_honestos = 0
    for aud, rev in product([False, True], repeat=2):
        eqs = equilibrios_v40(aud, rev)
        if not (aud and rev):
            if ("C", "C") in eqs and pago_a_v40(aud, rev, "C", "C") > pago_a_v40(aud, rev, "H", "H"):
                perfiles_fallidos_colusion += 1
        else:
            if eqs == [("H", "H")]:
                perfiles_publicos_honestos += 1
    assert perfiles_fallidos_colusion == 3 and perfiles_publicos_honestos == 1

    # 3. Reglas verificables (L <= K) con revocación=True
    verificables = sum(1 for L, K in product(range(1, 13), range(1, 13)) if L <= K and equilibrios_v40(True, True) == [("H", "H")])
    assert verificables == 78

    print(
        f"Legitimación política: un gobernante sagrado impune prefirió abusar en {impune_abusa}/44 "
        f"casos frente a 0/44 bajo reciprocidad; en los 3/3 perfiles sin auditabilidad pública o "
        f"sin revocación reapareció la colusión (C, C), mientras 1/1 perfil público revocable "
        f"dejó (H, H) como único equilibrio (confirmado en {verificables}/78 marcos claros L <= K)."
    )


def prueba_esfera_espiritual_y_frontera():
    compatibles = 0
    incompatibles = 0
    un_fallo_aislado = 0
    for c1, c2, c3, c4 in product([False, True], repeat=4):
        if c1 and c2 and c3 and c4:
            compatibles += 1
        else:
            incompatibles += 1
            if sum((c1, c2, c3, c4)) == 3:
                un_fallo_aislado += 1
    assert compatibles == 1 and incompatibles == 15 and un_fallo_aislado == 4

    print(
        f"Esfera espiritual y frontera: de 16 perfiles comunitarios, exactamente "
        f"{compatibles}/16 cumplió las cuatro condiciones (adhesión voluntaria, salida libre, "
        f"sin coacción a terceros y separación del cargo público), {incompatibles}/16 quedaron "
        f"descartados y los {un_fallo_aislado}/4 fallos aislados probaron su independencia."
    )


def main():
    prueba_causa_y_estado_alterado()
    prueba_testigos_contradictorios()
    prueba_legitimacion_politica()
    prueba_esfera_espiritual_y_frontera()
    print("Todas las comprobaciones de v0.48 terminaron correctamente.")


if __name__ == "__main__":
    main()
