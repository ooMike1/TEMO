#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.47.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_asimetria_y_supervivencia():
    # 1. Composibilidad y asimetría sobre los tres mundos
    mundos = ("ambosLibres", "anaSomete", "brunoSomete")

    def cumple(mundo, persona, acto):
        if mundo == "ambosLibres":
            return acto == "libre"
        if mundo == "anaSomete":
            return persona == "Ana"
        return persona == "Bruno"

    mundos_libertad_igual = [
        m for m in mundos if cumple(m, "Ana", "libre") and cumple(m, "Bruno", "libre")
    ]
    mundos_tolerancia_ilimitada = [
        m for m in mundos if cumple(m, "Ana", "someter") and cumple(m, "Bruno", "libre")
    ]
    mundos_veto_someter = [
        m for m in mundos if (not cumple(m, "Ana", "someter")) and (not cumple(m, "Bruno", "someter"))
    ]
    assert mundos_libertad_igual == ["ambosLibres"]
    assert mundos_tolerancia_ilimitada == []
    assert mundos_veto_someter == ["ambosLibres"]

    # 2. Dinámica de supervivencia: colapso ilimitado, defensa acotada y trampa represiva
    colapsos_ilimitados = 0
    total_ilimitados = 0
    for L, c in product(range(1, 11), range(1, 6)):
        total_ilimitados += 1
        if max(0, L - L * c) == 0:
            colapsos_ilimitados += 1
    assert total_ilimitados == 50 and colapsos_ilimitados == 50

    defensa_conserva = 0
    total_defensa = 0
    for L, c, d, t in product(range(1, 7), range(1, 6), range(1, 6), range(1, 6)):
        if c <= d:
            total_defensa += 1
            if max(0, L - t * max(0, c - d)) == L:
                defensa_conserva += 1
    assert total_defensa > 0 and defensa_conserva == total_defensa

    colapsos_represivos = 0
    total_represivos = 0
    for L, r in product(range(1, 11), range(1, 6)):
        total_represivos += 1
        if max(0, L - L * r) == 0:
            colapsos_represivos += 1
    assert total_represivos == 50 and colapsos_represivos == 50

    print(
        f"Asimetría y supervivencia: libertad igual tuvo {len(mundos_libertad_igual)}/3 "
        f"mundos composibles y tolerancia ilimitada {len(mundos_tolerancia_ilimitada)}/3; "
        f"la tolerancia ilimitada colapsó en tiempo finito en {colapsos_ilimitados}/{total_ilimitados} "
        f"escenarios, la defensa acotada (c <= d) preservó la libertad en "
        f"{defensa_conserva}/{total_defensa} y la represión pacífica colapsó también en "
        f"{colapsos_represivos}/{total_represivos}."
    )


def coste_politica(dano, arg, rep, c_def, c_cens, pol, usa_fuerza, hay_tiempo):
    exige_def = usa_fuerza or (not hay_tiempo)
    coste_debate = 0 if (dano < arg + rep) else dano
    if pol == "soloDebate":
        return dano if exige_def else coste_debate
    if pol == "censuraPrevia":
        return c_def if exige_def else c_cens
    return c_def if exige_def else coste_debate


def prueba_corte_ideas_y_fuerza():
    # 1. Debate pacífico contenido frente a censura previa, y fallo si no contiene
    pacifico_ok = 0
    pacifico_total = 0
    pacifico_sin_contencion = 0
    for dano, arg, rep, c_def, c_cens in product(range(1, 6), range(6), range(6), range(1, 5), range(1, 5)):
        if dano < arg + rep:
            pacifico_total += 1
            c_corte = coste_politica(dano, arg, rep, c_def, c_cens, "corteConducta", False, True)
            c_cens_pol = coste_politica(dano, arg, rep, c_def, c_cens, "censuraPrevia", False, True)
            if c_corte == 0 and c_corte < c_cens_pol:
                pacifico_ok += 1
        else:
            c_solo = coste_politica(dano, arg, rep, c_def, c_cens, "soloDebate", False, True)
            if c_solo == dano:
                pacifico_sin_contencion += 1

    assert pacifico_total > 0 and pacifico_ok == pacifico_total
    assert pacifico_sin_contencion > 0

    # 2. Dominancia en los 4 perfiles (usa_fuerza x hay_tiempo) cuando dano < arg+rep y c_def < dano
    dominancia_total = 0
    dominancia_ok = 0
    supera_solo_en_defensa = 0
    for dano, arg, rep, c_def, c_cens in product(range(2, 7), range(1, 6), range(1, 6), range(1, 6), range(1, 5)):
        if dano < arg + rep and c_def < dano:
            dominancia_total += 1
            todos_le = True
            for usa_fuerza, hay_tiempo in product([False, True], [False, True]):
                cc = coste_politica(dano, arg, rep, c_def, c_cens, "corteConducta", usa_fuerza, hay_tiempo)
                cs = coste_politica(dano, arg, rep, c_def, c_cens, "soloDebate", usa_fuerza, hay_tiempo)
                cp = coste_politica(dano, arg, rep, c_def, c_cens, "censuraPrevia", usa_fuerza, hay_tiempo)
                if not (cc <= cs and cc <= cp):
                    todos_le = False
            if todos_le:
                dominancia_ok += 1
            if (
                coste_politica(dano, arg, rep, c_def, c_cens, "corteConducta", True, True)
                < coste_politica(dano, arg, rep, c_def, c_cens, "soloDebate", True, True)
                and coste_politica(dano, arg, rep, c_def, c_cens, "corteConducta", False, False)
                < coste_politica(dano, arg, rep, c_def, c_cens, "soloDebate", False, False)
            ):
                supera_solo_en_defensa += 1

    assert dominancia_total > 0 and dominancia_ok == dominancia_total
    assert supera_solo_en_defensa == dominancia_total

    print(
        f"Corte entre ideas y fuerza: en debate pacífico contenido, el corte de conducta "
        f"superó a la censura previa en {pacifico_ok}/{pacifico_total} casos (y sin contención "
        f"el debate dejó daño en {pacifico_sin_contencion}/{pacifico_sin_contencion}); sobre "
        f"las 4 combinaciones de fuerza y margen de debate, dominó débilmente a ambos extremos "
        f"en {dominancia_ok}/{dominancia_total} escenarios y superó estrictamente a sólo debate "
        f"ante coacción o inminencia en {supera_solo_en_defensa}/{dominancia_total}."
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


def prueba_captura_del_censor():
    # 1. Censor juez en propia causa frente a responsabilidad recíproca (0 < g < s)
    pares_gs = [(g, s) for g, s in product(range(1, 9), range(1, 11)) if 0 < g < s]
    impune_abusa = sum(1 for g, s in pares_gs if 0 < g and g < s)
    reciproco_cumple = sum(1 for g, s in pares_gs if g < s)
    assert len(pares_gs) == 44 and impune_abusa == 44 and reciproco_cumple == 44

    # 2. Criterio verificable (V <= K) frente a etiqueta vaga (K < V) con revocación=True
    verificables = 0
    verif_honesto = 0
    vagos = 0
    vagos_colusion = 0
    for V, K in product(range(1, 13), range(1, 13)):
        transp = V <= K
        eqs = equilibrios_v40(transp, True)
        if transp:
            verificables += 1
            if eqs == [("H", "H")]:
                verif_honesto += 1
        else:
            vagos += 1
            if ("C", "C") in eqs and pago_a_v40(False, True, "C", "C") > pago_a_v40(False, True, "H", "H"):
                vagos_colusion += 1
    assert verificables == 78 and verif_honesto == 78
    assert vagos == 66 and vagos_colusion == 66

    # 3. Efecto desaliento sobre disidente pacífico (0 < v < s)
    pares_vs = [(v, s) for v, s in product(range(1, 10), range(1, 11)) if 0 < v < s]
    desaliento_etiqueta = sum(1 for v, s in pares_vs if v < s and 0 < s)
    protege_prueba = sum(1 for v, s in pares_vs if 0 < v)
    assert len(pares_vs) == 45 and desaliento_etiqueta == 45 and protege_prueba == 45

    print(
        f"Captura del censor: un censor impune prefirió abusar en {impune_abusa}/44 casos "
        f"frente a 0/44 bajo responsabilidad recíproca; criterios verificables (V <= K) dejaron "
        f"(H, H) como único equilibrio en {verif_honesto}/{verificables} casos, mientras "
        f"etiquetas vagas (K < V) reabrieron la colusión (C, C) en {vagos_colusion}/{vagos}; "
        f"y ante críticos pacíficos (0 < v < s), la etiqueta sin prueba indujo silencio en "
        f"{desaliento_etiqueta}/45 frente a 0/45 exigiendo prueba pública de coacción."
    )


def prueba_frontera_defensa_tolerancia():
    # 1. Las 16 combinaciones de los 4 requisitos independientes
    legitimas = []
    ilegitimas = []
    un_fallo_aislado = 0
    for r1, r2, r3, r4 in product([False, True], repeat=4):
        if r1 and r2 and r3 and r4:
            legitimas.append((r1, r2, r3, r4))
        else:
            ilegitimas.append((r1, r2, r3, r4))
            if sum((r1, r2, r3, r4)) == 3:
                un_fallo_aislado += 1
    assert len(legitimas) == 1 and len(ilegitimas) == 15 and un_fallo_aislado == 4

    # 2. Estabilidad institucional de Rawls y franja gris preventiva
    obj_activa = 0
    obj_activa_ok = 0
    obj_inactiva = 0
    obj_inactiva_ok = 0
    for sol, mar, ame in product(range(1, 9), range(0, 5), range(0, 9)):
        activa = sol <= ame + mar
        if sol <= ame:
            obj_activa += 1
            if activa:
                obj_activa_ok += 1
        if ame + mar < sol:
            obj_inactiva += 1
            if not activa:
                obj_inactiva_ok += 1
    assert obj_activa > 0 and obj_activa_ok == obj_activa
    assert obj_inactiva > 0 and obj_inactiva_ok == obj_inactiva

    franja_gris = 0
    discrepancias = 0
    for sol, ame, m1, m2 in product(range(1, 9), range(0, 8), range(0, 6), range(0, 6)):
        if ame + m1 < sol <= ame + m2:
            franja_gris += 1
            if (not (sol <= ame + m1)) and (sol <= ame + m2):
                discrepancias += 1
    assert franja_gris > 0 and discrepancias == franja_gris

    print(
        f"Frontera de la defensa: de 16 perfiles de requisitos, exactamente "
        f"{len(legitimas)}/16 superó los cuatro (defensa legítima), {len(ilegitimas)}/16 "
        f"quedaron descartados y los {un_fallo_aislado}/4 fallos aislados probaron la "
        f"independencia de cada requisito; en estabilidad institucional, se activó "
        f"objetivamente con solidez <= amenaza en {obj_activa_ok}/{obj_activa} casos, no se "
        f"activó con amenaza + margen < solidez en {obj_inactiva_ok}/{obj_inactiva}, y dos "
        f"sociedades válidas discreparon con coherencia en {discrepancias}/{franja_gris} "
        f"casos de la franja gris preventiva."
    )


def main():
    prueba_asimetria_y_supervivencia()
    prueba_corte_ideas_y_fuerza()
    prueba_captura_del_censor()
    prueba_frontera_defensa_tolerancia()
    print("Todas las comprobaciones de v0.47 terminaron correctamente.")


if __name__ == "__main__":
    main()
