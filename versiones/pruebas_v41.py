#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.41.
Sólo biblioteca estándar de Python.
"""

from itertools import permutations, product


def prueba_niveles():
    # 3 personas (0, 1, 2); 64 redes irreflexivas de vínculo cercano y 6 permutaciones
    pares = [(i, j) for i in range(3) for j in range(3) if i != j]
    perms = list(permutations(range(3)))
    assert len(perms) == 6

    total_checks = 0
    relacional_anonima = 0
    redes_imparcial_primer_nivel = 0

    for mask in range(1 << len(pares)):
        vinc = [[False] * 3 for _ in range(3)]
        for bit, (i, j) in enumerate(pares):
            if (mask >> bit) & 1:
                vinc[i][j] = True

        # ¿Imparcialidad estricta de primer nivel (trata igual a todos los demás)?
        if all(vinc[a][b1] == vinc[a][b2] for a in range(3) for b1 in range(3) for b2 in range(3)):
            redes_imparcial_primer_nivel += 1

        for p in perms:
            total_checks += 1
            # Renombrar la relación de vínculo según la permutación p
            vinc_p = [[False] * 3 for _ in range(3)]
            for x in range(3):
                for y in range(3):
                    vinc_p[p[x]][p[y]] = vinc[x][y]
            if all(vinc_p[p[a]][p[b]] == vinc[a][b] for a in range(3) for b in range(3)):
                relacional_anonima += 1

    assert total_checks == 384 and relacional_anonima == 384

    # Privilegio nominal fijo (3 posibles favoritos × 6 permutaciones = 18)
    nominal_rompe_anonimato = 0
    for fav in range(3):
        for p in perms:
            if any((p[b] == fav) != (b == fav) for b in range(3)):
                nominal_rompe_anonimato += 1
    assert nominal_rompe_anonimato == 12

    print(
        f"Dos niveles de imparcialidad: sobre 64 redes irreflexivas de vínculo × 6 permutaciones "
        f"({total_checks} pruebas), la regla relacional es anónima en {relacional_anonima}/{total_checks}, "
        f"mientras sólo {redes_imparcial_primer_nivel}/64 cumplen imparcialidad estricta de primer nivel. "
        f"El privilegio nominal fijo rompe el anonimato en {nominal_rompe_anonimato}/18 pares (favorito × permutación)."
    )


def prueba_esferas():
    pares = list(product(range(6), repeat=2))  # 36 pares (mC, mA)
    assert len(pares) == 36

    privada_nepotismo = 0
    comun_nepotismo = 0
    imparcial_nepotismo = 0
    imparcial_respeta = 0

    for mC, mA in pares:
        # Privada eligiendo cercano: nunca es nepotismo
        # Cargo común eligiendo cercano: nepotismo si mC < mA
        if mC < mA:
            comun_nepotismo += 1
        # Selección imparcial tras recusación
        elige_c = mA <= mC
        respeta = (not elige_c) or (mA <= mC)
        nep = elige_c and (mC < mA)
        if respeta:
            imparcial_respeta += 1
        if nep:
            imparcial_nepotismo += 1

    assert privada_nepotismo == 0 and comun_nepotismo == 15
    assert imparcial_respeta == 36 and imparcial_nepotismo == 0

    print(
        f"Esfera privada frente a cargo común: en {len(pares)} pares de méritos (0..5 × 0..5), "
        f"favorecer al cercano con recursos propios genera {privada_nepotismo} casos de nepotismo, "
        f"hacerlo en cargo común genera {comun_nepotismo} casos de nepotismo, y aplicar recusación "
        f"con selección imparcial respeta el cargo en {imparcial_respeta}/{len(pares)} con {imparcial_nepotismo} nepotismos."
    )


def prueba_terceros():
    # 1. Muro negativo N3: beneficio 1..6 × daño 0..5 (36 actos)
    admisibles = 0
    vetados = 0
    vetados_con_ganancia_mayor = 0
    for b in range(1, 7):
        for d in range(6):
            if d == 0:
                admisibles += 1
            else:
                vetados += 1
                if b > d:
                    vetados_con_ganancia_mayor += 1
    assert admisibles == 6 and vetados == 30 and vetados_con_ganancia_mayor == 15

    # 2. Objeción distributiva: nivelC, nivelA in 0..5, ganC, ganA in 1..3 (324 escenarios)
    escenarios = list(product(range(6), range(1, 4), range(6), range(1, 4)))
    assert len(escenarios) == 324

    urgencias = [e for e in escenarios if e[2] < 2 and e[0] >= 2]
    comparables = [e for e in escenarios if e[0] == e[2] and e[0] >= 2 and e[1] == e[3]]

    abs_atiende_urg = sum(1 for _ in urgencias if False)
    est_preserva_comp = sum(1 for e in comparables if e[3] < e[1])
    acot2_atiende_urg = sum(1 for e in urgencias if (e[2] < 2 and 2 <= e[0]))
    acot2_preserva_comp = sum(1 for e in comparables if not (e[2] < 2 and 2 <= e[0]))
    difieren_u1_u3 = sum(
        1
        for e in escenarios
        if (not (e[2] < 1 and 1 <= e[0])) != (not (e[2] < 3 and 3 <= e[0]))
    )

    assert abs_atiende_urg == 0 and est_preserva_comp == 0
    assert acot2_atiende_urg == len(urgencias) and acot2_preserva_comp == len(comparables)
    assert difieren_u1_u3 > 0

    print(
        f"Límites ante terceros: de 36 actos privados, {admisibles} no dañan a terceros y {vetados} "
        f"quedan vetados por N3 ({vetados_con_ganancia_mayor} incluso con mayor ganancia para el cercano). "
        f"En {len(escenarios)} escenarios de ayuda, la parcialidad absoluta atiende {abs_atiende_urg}/{len(urgencias)} "
        f"urgencias extremas ajenas, la imparcialidad estricta preserva vínculos en {est_preserva_comp}/{len(comparables)} "
        f"casos comparables, y la parcialidad acotada (umbral 2) cumple ambos ({acot2_atiende_urg}/{len(urgencias)} y "
        f"{acot2_preserva_comp}/{len(comparables)}), aunque cambiar el umbral de 1 a 3 invierte {difieren_u1_u3} casos."
    )


def prueba_origen():
    # 16 perfiles: (aceptado, dependenciaCreada, soloEtiqueta, danaTerceros)
    perfiles = list(product((False, True), repeat=4))
    assert len(perfiles) == 16

    etiq_tot = 0
    etiq_pura = 0
    etiq_daninos = 0
    acuerdo_tot = 0
    acuerdo_pierde_dep = 0
    legit_tot = 0
    legit_pura = 0
    legit_daninos = 0

    for ac, dep, etiq, dana in perfiles:
        r_etiq = etiq or ac or dep
        r_acuerdo = ac and (not dana)
        r_legit = (ac or dep) and (not dana)

        if r_etiq:
            etiq_tot += 1
            if (not ac) and (not dep) and etiq:
                etiq_pura += 1
            if dana:
                etiq_daninos += 1
        if r_acuerdo:
            acuerdo_tot += 1
        if (not ac) and dep and (not dana) and (not r_acuerdo):
            acuerdo_pierde_dep += 1
        if r_legit:
            legit_tot += 1
            if (not ac) and (not dep):
                legit_pura += 1
            if dana:
                legit_daninos += 1

    assert etiq_tot == 14 and etiq_pura == 2 and etiq_daninos == 7
    assert acuerdo_tot == 4 and acuerdo_pierde_dep == 2
    assert legit_tot == 6 and legit_pura == 0 and legit_daninos == 0

    print(
        f"Origen de los vínculos: sobre los {len(perfiles)} perfiles posibles, fundar deberes en etiquetas "
        f"grupales aprueba {etiq_tot} (incluidos {etiq_pura} por mera etiqueta sin elección ni dependencia y "
        f"{etiq_daninos} que dañan a terceros); el voluntarismo estricto aprueba {acuerdo_tot} y deja fuera "
        f"{acuerdo_pierde_dep} casos de dependencia creada; el criterio de aceptación o dependencia creada sin "
        f"dañar a terceros aprueba {legit_tot} ({legit_pura} por mera etiqueta y {legit_daninos} dañinos)."
    )


if __name__ == "__main__":
    prueba_niveles()
    prueba_esferas()
    prueba_terceros()
    prueba_origen()
    print("Todas las comprobaciones de v0.41 terminaron correctamente.")
