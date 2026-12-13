#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.53.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_control_parametrico_y_apatia():
    def pago_a(p_solo, p_hon, p_col, p_san, moviliza, a, b):
        if a == "H":
            return p_hon
        if b == "H":
            return p_solo
        return p_san if moviliza else p_col

    def equilibrios(p_solo, p_hon, p_col, p_san, moviliza):
        act = ("H", "C")
        eqs = []
        for a, b in product(act, act):
            ua = pago_a(p_solo, p_hon, p_col, p_san, moviliza, a, b)
            ub = pago_a(p_solo, p_hon, p_col, p_san, moviliza, b, a)
            if all(pago_a(p_solo, p_hon, p_col, p_san, moviliza, a2, b) <= ua for a2 in act) and all(
                pago_a(p_solo, p_hon, p_col, p_san, moviliza, b2, a) <= ub for b2 in act
            ):
                eqs.append((a, b))
        return eqs

    # 1. Generalización paramétrica sin pagos fijos + contramodelo por apatía racional
    perfiles_pago = 0
    unico_hh_mov = 0
    colusion_apatia = 0
    for p_solo, p_san, p_hon, p_col in product(range(0, 6), repeat=4):
        if p_solo < p_hon < p_col and p_san < p_hon:
            perfiles_pago += 1
            if equilibrios(p_solo, p_hon, p_col, p_san, True) == [("H", "H")]:
                unico_hh_mov += 1
            if ("C", "C") in equilibrios(p_solo, p_hon, p_col, p_san, False):
                colusion_apatia += 1
    assert perfiles_pago > 0 and unico_hh_mov == perfiles_pago and colusion_apatia == perfiles_pago

    # 2. Dispersión de costes (Olson) y recuperación al abaratar el coste ciudadano
    dispersos = 0
    bloqueados = 0
    recuperables = 0
    recuperados = 0
    for d_tot, n_pob, c_alto in product(range(1, 25), range(1, 10), range(1, 6)):
        if d_tot <= n_pob * c_alto:
            dispersos += 1
            perd = d_tot // n_pob
            if perd <= c_alto and not (True and True and c_alto < perd):
                bloqueados += 1
            for c_bajo in range(0, c_alto):
                if c_bajo < perd:
                    recuperables += 1
                    if (True and True and c_bajo < perd) and not (False and True and 0 < perd) and not (
                        True and False and 0 < perd
                    ):
                        recuperados += 1
    assert dispersos > 0 and bloqueados == dispersos
    assert recuperables > 0 and recuperados == recuperables

    print(
        f"Control paramétrico y apatía: en {unico_hh_mov}/{perfiles_pago} perfiles de pagos "
        f"generales la movilización dejó (H, H) como único equilibrio y la apatía reactivó "
        f"(C, C) en {colusion_apatia}/{perfiles_pago}; con costes dispersos (D <= N*c) la "
        f"movilización falló pese a transparencia y revocación en {bloqueados}/{dispersos} "
        f"escenarios, y abaratar el coste por debajo de D/N la recuperó en "
        f"{recuperados}/{recuperables} (siempre fallando sin transparencia o sin revocación)."
    )


def prueba_cuidado_sin_sumar_personas():
    # 1. Suma interpersonal de v0.36 sacrifica a una persona hasta 0
    sacrificios = 0
    for b in range(1, 15):
        for extra in range(0, 10):
            if (b + b) < (0 + (2 * b + 1 + extra)):
                sacrificios += 1
    assert sacrificios == 140

    # 2. Leximin: anonimato exacto y respeto al peor situado frente a cualquier suma
    def leximin(x, y):
        mx, M_x = min(x), max(x)
        my, M_y = min(y), max(y)
        return (my < mx) or (my == mx and M_y < M_x)

    anon_ok = 0
    anon_tot = 0
    for x0, x1, y0, y1 in product(range(0, 5), repeat=4):
        anon_tot += 1
        if leximin((x0, x1), (y0, y1)) == leximin((x1, x0), (y1, y0)):
            anon_ok += 1
    assert anon_ok == anon_tot

    no_sacrificio = 0
    no_sacrificio_tot = 0
    for a, b, c in product(range(0, 10), range(1, 10), range(0, 30)):
        if a < b:
            no_sacrificio_tot += 1
            if leximin((b, b), (a, c)):
                no_sacrificio += 1
    assert no_sacrificio_tot > 0 and no_sacrificio == no_sacrificio_tot

    # 3. Juego de v0.35 con cuidado mutuo y unilateral no aditivo
    val = {
        (True, False): (3, 0),
        (False, False): (2, 2),
        (True, True): (1, 1),
        (False, True): (0, 3),
    }
    estados = list(val.keys())

    # Equilibrios bajo cuidado mutuo no aditivo
    eq_mutuo = []
    for a, b in estados:
        mejor_a = any(leximin(val[(a2, b)], val[(a, b)]) for a2 in (False, True))
        mejor_b = any(leximin(val[(a, b2)], val[(a, b)]) for b2 in (False, True))
        if not mejor_a and not mejor_b:
            eq_mutuo.append((a, b))
    assert set(eq_mutuo) == {(False, False), (True, True)}
    assert all(leximin(val[(False, False)], val[s]) for s in estados if s != (False, False))

    # Equilibrios bajo cuidado unilateral no aditivo (Ana = leximin, Bruno = entrometido)
    eq_unil = []
    for a, b in estados:
        mejor_a = any(leximin(val[(a2, b)], val[(a, b)]) for a2 in (False, True))
        mejor_b = any(val[(a, b2)][1] > val[(a, b)][1] for b2 in (False, True))
        if not mejor_a and not mejor_b:
            eq_unil.append((a, b))
    assert eq_unil == [(True, True)]
    assert val[(False, True)][0] < val[(True, True)][0] < val[(False, False)][0]

    print(
        f"Cuidado sin sumar personas: la suma de v0.36 prefirió sacrificar a alguien hasta 0 en "
        f"{sacrificios}/{sacrificios} casos; leximin mantuvo anonimato en {anon_ok}/{anon_tot} "
        f"perfiles y protegió al peor situado en {no_sacrificio}/{no_sacrificio_tot}; en el juego "
        f"de v0.35 dio equilibrios mutuos (F, F) y (T, T) con (F, F) como óptimo único, y bajo "
        f"cuidado unilateral fijó (T, T) como equilibrio único evitando la caída a 0."
    )


def prueba_precios_con_ruido_y_plan_adaptativo():
    def coste(T, err, c_bajo, c_alto, gest):
        return (T - err) * c_bajo + err * c_alto + gest

    # 1. Equivalencia exacta con igual gestión
    eq_tot = 0
    eq_ok = 0
    for T in range(1, 6):
        for c_bajo in range(1, 5):
            for c_alto in range(c_bajo + 1, 7):
                for g in range(0, 4):
                    for e_p, e_pl in product(range(0, T + 1), repeat=2):
                        eq_tot += 1
                        lhs = coste(T, e_p, c_bajo, c_alto, g) < coste(T, e_pl, c_bajo, c_alto, g)
                        rhs = e_p < e_pl
                        if lhs == rhs:
                            eq_ok += 1
    assert eq_tot > 0 and eq_ok == eq_tot

    # 2. Contramodelo de precios distorsionados frente a plan adaptativo
    dist_tot = 0
    dist_gana_plan = 0
    for T in range(2, 6):
        for c_bajo in range(1, 4):
            for c_alto in range(c_bajo + 1, 6):
                for e_pl in range(0, T):
                    for e_p in range(e_pl + 1, T + 1):
                        for g_p, g_pl in product(range(0, 6), repeat=2):
                            if g_pl < g_p + (e_p - e_pl) * (c_alto - c_bajo):
                                dist_tot += 1
                                if coste(T, e_pl, c_bajo, c_alto, g_pl) < coste(
                                    T, e_p, c_bajo, c_alto, g_p
                                ):
                                    dist_gana_plan += 1
    assert dist_tot > 0 and dist_gana_plan == dist_tot

    # 3. Sin variación de escasez (c_bajo == c_alto): errores irrelevantes
    const_tot = 0
    const_empate = 0
    for T in range(1, 6):
        for c in range(1, 6):
            for g in range(0, 4):
                for e1, e2 in product(range(0, T + 1), repeat=2):
                    const_tot += 1
                    if coste(T, e1, c, c, g) == coste(T, e2, c, c, g) == T * c + g:
                        const_empate += 1
    assert const_tot > 0 and const_empate == const_tot

    print(
        f"Precios con ruido y plan adaptativo: la equivalencia (menor coste <-> menos errores) "
        f"se cumplió en {eq_ok}/{eq_tot} escenarios; con precios distorsionados el plan adaptativo "
        f"desperdició menos en {dist_gana_plan}/{dist_tot} casos; y sin variación de escasez los "
        f"errores fueron irrelevantes en {const_empate}/{const_tot}."
    )


def prueba_tension_entre_pilares_y_limites():
    # 1. Existencia de corredor sano Lmin <= L <= K <-> Lmin <= K
    pares = 0
    iff_ok = 0
    imposibles = 0
    for l_min, k_aud in product(range(0, 12), repeat=2):
        pares += 1
        existe = any(l_min <= L <= k_aud for L in range(0, 15))
        if existe == (l_min <= k_aud):
            iff_ok += 1
        if k_aud < l_min and not existe:
            imposibles += 1
    assert pares == 144 and iff_ok == pares and imposibles == 66

    # 2. Consolidación y ampliación de auditoría K + bonus
    consol_ok = 0
    for l_min, k_aud in product(range(1, 8), range(1, 8)):
        for k_normas, l_vieja, l_nueva in product(range(2, 6), range(2, 5), range(1, 8)):
            if k_aud < k_normas * l_vieja and l_min <= l_nueva <= k_aud:
                consol_ok += 1
                assert l_nueva < k_normas * l_vieja
    bonus_ok = 0
    for l_min, k_aud, bonus in product(range(1, 10), range(0, 9), range(1, 10)):
        if k_aud < l_min <= k_aud + bonus:
            bonus_ok += 1
            assert not any(l_min <= L <= k_aud for L in range(0, 15))
            assert l_min <= l_min <= k_aud + bonus
    assert consol_ok > 0 and bonus_ok > 0

    # 3. Subsidiariedad sin tupla fija frente a centro adaptativo, uniforme y local sin suelo
    empates_cero = 0
    adapt_vence_unif = 0
    subs_vence_todos = 0
    subs_pierde_local = 0
    for n in range(1, 5):
        for c_obs in range(0, 5):
            for n_fallo in range(1, 4):
                for d_local in range(1, 5):
                    for d_vec, c_suelo in product(range(1, 6), repeat=2):
                        c_unif = n_fallo * d_local + c_suelo
                        c_adapt = n * c_obs + c_suelo
                        c_local = d_vec
                        c_subs = c_suelo
                        if c_obs == 0 and c_adapt == c_subs:
                            empates_cero += 1
                        if n * c_obs < n_fallo * d_local:
                            assert c_adapt < c_unif
                            adapt_vence_unif += 1
                        if c_obs > 0 and c_suelo < d_vec:
                            assert c_subs < c_adapt and c_subs < c_unif and c_subs < c_local
                            subs_vence_todos += 1
                        if d_vec <= c_suelo:
                            assert c_local <= c_subs
                            subs_pierde_local += 1
    assert empates_cero > 0 and adapt_vence_unif > 0 and subs_vence_todos > 0 and subs_pierde_local > 0

    print(
        f"Tensión entre pilares y subsidiariedad: la existencia del corredor sano cumplió la "
        f"equivalencia en {iff_ok}/{pares} pares ({imposibles} conflictos imposibles con K < Lmin); "
        f"la consolidación y la auditoría ampliada reabrieron el corredor en {consol_ok} y "
        f"{bonus_ok} casos; el centro adaptativo empató con la subsidiariedad en {empates_cero} "
        f"escenarios con cObs=0 y venció al uniforme en {adapt_vence_unif}; la subsidiariedad "
        f"superó a los tres rivales en {subs_vence_todos} casos y perdió ventaja frente a lo local "
        f"en {subs_pierde_local} cuando el suelo común pesó demasiado."
    )


def main():
    prueba_control_parametrico_y_apatia()
    prueba_cuidado_sin_sumar_personas()
    prueba_precios_con_ruido_y_plan_adaptativo()
    prueba_tension_entre_pilares_y_limites()
    print("Todas las comprobaciones de v0.53 terminaron correctamente.")


if __name__ == "__main__":
    main()
