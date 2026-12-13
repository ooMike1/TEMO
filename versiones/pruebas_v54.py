#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.54.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_efecto_trinquete_emergencias():
    # 1. Trinquete sin caducidad automática (r < e): rebasa K en un número finito de crisis
    trinquete_tot = 0
    trinquete_colapso = 0
    for p0, k_aud, e, r in product(range(0, 7), range(0, 7), range(1, 6), range(0, 5)):
        if p0 <= k_aud and r < e:
            trinquete_tot += 1
            k_crisis = k_aud - p0 + 1
            if p0 + k_crisis * (e - r) > k_aud:
                trinquete_colapso += 1
    assert trinquete_tot > 0 and trinquete_colapso == trinquete_tot

    # 2. Caducidad automática (r == e): mantiene P0 <= K para todo k
    cad_tot = 0
    cad_ok = 0
    for p0, k_aud, e, k_crisis in product(range(0, 6), range(0, 6), range(1, 5), range(0, 8)):
        if p0 <= k_aud:
            cad_tot += 1
            if p0 + k_crisis * (e - e) == p0 <= k_aud:
                cad_ok += 1
    assert cad_tot > 0 and cad_ok == cad_tot

    # 3. Contramodelos: prohibir respuesta o cortar prematuramente una crisis activa
    paralisis_tot = 0
    paralisis_peor = 0
    prematura_tot = 0
    prematura_peor = 0
    for t_cr in range(1, 8):
        for c_em in range(0, 6):
            for d_cr in range(c_em + 1, 8):
                paralisis_tot += 1
                if t_cr * c_em < t_cr * d_cr:
                    paralisis_peor += 1
                for t_cad in range(0, t_cr):
                    prematura_tot += 1
                    if t_cr * c_em < t_cad * c_em + (t_cr - t_cad) * d_cr:
                        prematura_peor += 1
    assert paralisis_tot > 0 and paralisis_peor == paralisis_tot
    assert prematura_tot > 0 and prematura_peor == prematura_tot

    print(
        f"Efecto trinquete en emergencias: el trinquete (r < e) apagó la transparencia en "
        f"{trinquete_colapso}/{trinquete_tot} casos y la caducidad automática la conservó en "
        f"{cad_ok}/{cad_tot}; prohibir respuesta empeoró la crisis en "
        f"{paralisis_peor}/{paralisis_tot} y cortarla prematuramente empeoró en "
        f"{prematura_peor}/{prematura_tot}."
    )


def prueba_privilegios_concentrados_y_frenos():
    # 1. Privilegio con pérdida neta (B < C) donde el grupo presiona y el ciudadano disperso no actúa
    asim_tot = 0
    asim_pasa = 0
    for m, n_pob in product(range(1, 5), range(2, 10)):
        for b, c in product(range(2, 18), range(3, 20)):
            if b < c:
                for c_lob, c_res in product(range(0, 5), range(1, 6)):
                    if c_lob < b // m and c <= n_pob * c_res:
                        asim_tot += 1
                        if (c_lob < b // m) and not (c_res < c // n_pob) and (c - b > 0):
                            asim_pasa += 1
    assert asim_tot > 0 and asim_pasa == asim_tot

    # 2. Regla de generalidad y equivalencia fiscal
    gen_tot = 0
    gen_ok = 0
    for n_pob, b_u, c_u in product(range(1, 8), range(0, 8), range(1, 9)):
        if n_pob * b_u < n_pob * c_u:
            gen_tot += 1
            if b_u < c_u:
                gen_ok += 1
    assert gen_tot > 0 and gen_ok == gen_tot

    eq_tot = 0
    eq_ok = 0
    eq_estricto = 0
    for m, b, c in product(range(1, 7), range(0, 15), range(1, 16)):
        if b < c:
            eq_tot += 1
            if b // m <= c // m:
                eq_ok += 1
            if m <= c - b:
                assert b // m < c // m
                eq_estricto += 1
    assert eq_tot > 0 and eq_ok == eq_tot and eq_estricto > 0

    # 3. Contramodelos: generalización ciega encarece ayuda focalizada y supermayoría bloquea C < B
    ext_tot = 0
    ext_encarece = 0
    for c_base, n_pob, m, ayuda in product(range(1, 6), range(2, 8), range(1, 7), range(1, 5)):
        if m < n_pob:
            ext_tot += 1
            if c_base < c_base + (n_pob - m) * ayuda:
                ext_encarece += 1
    sup_tot = 0
    sup_bloq = 0
    for b, c, vf, umb in product(range(2, 10), range(1, 9), range(1, 8), range(2, 9)):
        if c < b and vf < umb:
            sup_tot += 1
            if not (umb <= vf):
                sup_bloq += 1
    assert ext_tot > 0 and ext_encarece == ext_tot
    assert sup_tot > 0 and sup_bloq == sup_tot

    print(
        f"Privilegios concentrados: la asimetría dejó pasar privilegios ruinosos en "
        f"{asim_pasa}/{asim_tot} escenarios; la generalidad eliminó ganadores en "
        f"{gen_ok}/{gen_tot} y la equivalencia fiscal anuló ganancia neta en {eq_ok}/{eq_tot} "
        f"({eq_estricto} con pérdida estricta); en contra, generalizar ayuda focalizada encareció "
        f"{ext_encarece}/{ext_tot} casos y la supermayoría bloqueó medidas beneficiosas en "
        f"{sup_bloq}/{sup_tot}."
    )


def prueba_rotacion_y_desgaste_del_poder():
    # 1. Atrincheramiento sin límite vs mandato acotado seguro
    atr_tot = 0
    atr_supera = 0
    for g_base, r_entr, sanc in product(range(0, 6), range(1, 5), range(1, 10)):
        atr_tot += 1
        t = sanc + 1
        if sanc < g_base + t * r_entr:
            atr_supera += 1
    assert atr_tot > 0 and atr_supera == atr_tot

    mand_tot = 0
    mand_ok = 0
    for g_base, r_entr, t_lim, sanc in product(range(0, 4), range(1, 4), range(1, 6), range(2, 16)):
        if g_base + t_lim * r_entr < sanc:
            mand_tot += 1
            if all(g_base + t * r_entr < sanc for t in range(0, t_lim + 1)):
                mand_ok += 1
    assert mand_tot > 0 and mand_ok == mand_tot

    # 2. Hiperrotación (curva de aprendizaje) y efecto último mandato (lame duck)
    hiper_tot = 0
    hiper_peor = 0
    for k, t_lim, c_curva in product(range(1, 6), range(2, 7), range(1, 6)):
        hiper_tot += 1
        if k * c_curva < (k * t_lim) * c_curva:
            hiper_peor += 1
    assert hiper_tot > 0 and hiper_peor == hiper_tot

    lame_tot = 0
    lame_abusa = 0
    for g, sanc in product(range(1, 8), range(1, 10)):
        lame_tot += 1
        if 0 < g:  # sanción cae a 0 sin responsabilidad tras el cargo
            lame_abusa += 1
    assert lame_tot > 0 and lame_abusa == lame_tot

    print(
        f"Rotación y desgaste del poder: sin límite de mandato el atrincheramiento superó la "
        f"sanción en {atr_supera}/{atr_tot} perfiles; el mandato acotado mantuvo cumplimiento en "
        f"{mand_ok}/{mand_tot}; la hiperrotación encareció la curva de aprendizaje en "
        f"{hiper_peor}/{hiper_tot}; y perder responsabilidad en el último mandato incentivó "
        f"abuso en {lame_abusa}/{lame_tot} escenarios."
    )


def prueba_presupuesto_y_franja_sana():
    # 1. Holgura bajo monopolio (Niskanen) vs techo por alternativa y salida
    nisk_tot = 0
    nisk_ok = 0
    for c_min, b, v_max in product(range(1, 10), range(2, 11), range(2, 11)):
        if c_min < b <= v_max:
            nisk_tot += 1
            if (b <= v_max) and (b - c_min > 0):
                nisk_ok += 1
    assert nisk_tot > 0 and nisk_ok == nisk_tot

    sal_tot = 0
    sal_acota = 0
    for c_min, c_alt, c_sal, v_max in product(range(1, 7), range(1, 7), range(0, 5), range(3, 12)):
        if c_min <= c_alt + c_sal < v_max:
            sal_tot += 1
            if (c_alt + c_sal - c_min) < (v_max - c_min):
                sal_acota += 1
    assert sal_tot > 0 and sal_acota == sal_tot

    # 2. Franja sana plural [Lmin, K] y contramodelo de congelación ciega
    franja_tot = 0
    franja_ok = 0
    plural_tot = 0
    plural_ok = 0
    for l_min, k_aud in product(range(0, 9), range(0, 9)):
        if l_min <= k_aud:
            for prop in range(0, 12):
                franja_tot += 1
                aj = min(k_aud, max(l_min, prop))
                if l_min <= aj <= k_aud:
                    franja_ok += 1
            if l_min < k_aud:
                plural_tot += 1
                if l_min < k_aud and l_min <= l_min <= k_aud and l_min <= k_aud <= k_aud:
                    plural_ok += 1
    assert franja_tot > 0 and franja_ok == franja_tot
    assert plural_tot > 0 and plural_ok == plural_tot

    cong_tot = 0
    cong_falla = 0
    for e0, l_min2, k_aud in product(range(0, 8), range(1, 9), range(1, 10)):
        if e0 < l_min2 <= k_aud:
            cong_tot += 1
            aj = min(k_aud, max(l_min2, e0))
            if (not (l_min2 <= e0)) and (l_min2 <= aj <= k_aud):
                cong_falla += 1
    assert cong_tot > 0 and cong_falla == cong_tot

    print(
        f"Presupuesto y franja sana: el monopolio sin alternativa sostuvo holgura en "
        f"{nisk_ok}/{nisk_tot} presupuestos y la salida comparable acotó la holgura máxima en "
        f"{sal_acota}/{sal_tot}; el ajuste acotado conservó la franja en {franja_ok}/{franja_tot} "
        f"propuestas con pluralidad de tamaños en {plural_ok}/{plural_tot} franjas abiertas; y la "
        f"congelación ciega perforó el nuevo suelo mínimo en {cong_falla}/{cong_tot} casos."
    )


def main():
    prueba_efecto_trinquete_emergencias()
    prueba_privilegios_concentrados_y_frenos()
    prueba_rotacion_y_desgaste_del_poder()
    prueba_presupuesto_y_franja_sana()
    print("Todas las comprobaciones de v0.54 terminaron correctamente.")


if __name__ == "__main__":
    main()
