"""Estudio v0.34 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran modelos pequeños de cada sección del tratado y se comprueban por fuerza bruta,
sin usar las definiciones ni las pruebas de Estudio_v34.
"""
from itertools import product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def subconjuntos(elementos):
    elementos = list(elementos)
    for c in range(1 << len(elementos)):
        yield {e for i, e in enumerate(elementos) if c >> i & 1}


def no_forzar():
    # Pan de Carla: Ana (0) pide dar a Ana (0), Bruno (1) pide dar a Bruno (1).
    actos = (0, 1)
    aspirantes = (0, 1)
    # Morales sobre Carla (subconjunto de actos) y prohibiciones de forzar a Carla por cada aspirante
    # (pares (aspirante, acto)):
    sin_obediencia = con_permiso_ambos = con_prohibicion_ambos = 0
    for obedece in subconjuntos(actos):
        if len(obedece) == 2:  # incoherente
            continue
        for no_forzar_a in subconjuntos(product(aspirantes, actos)):
            if not obedece:
                sin_obediencia += 1
                con_permiso_ambos += (0, 0) not in no_forzar_a and (1, 1) not in no_forzar_a
                con_prohibicion_ambos += (0, 0) in no_forzar_a and (1, 1) in no_forzar_a
    assert con_permiso_ambos > 0 and con_prohibicion_ambos > 0

    # Todos los 256 títulos entre 2 personas y 2 actos: regla sin oposición + premisa puente
    personas = (0, 1)
    ternas = list(product(personas, personas, actos))
    pares = list(product(personas, actos))
    titulos_vistos = con_choque = 0
    for t in subconjuntos(ternas):
        titulos_vistos += 1
        obedece = {(j, x) for i, j, x in t if not any((k, j, 1 - x) in t for k in personas)}
        # Con la premisa puente, no se puede forzar a nadie a lo que no debe
        prohibido_forzar = {(p, j, x) for p in personas for j, x in pares if (j, x) not in obedece}
        choques = [(j, x) for i, j, x in t if any((k, j, 1 - x) in t for k in personas)]
        if choques:
            con_choque += 1
            for j, x in choques:
                assert (j, x) not in obedece and (j, 1 - x) not in obedece
                for p in personas:
                    assert (p, j, x) in prohibido_forzar and (p, j, 1 - x) in prohibido_forzar
    # Con deber de obedecer (Carla debe 0), la premisa puente admite tanto permitir como prohibir forzar
    puente_con_deber = [
        nf for nf in subconjuntos(product(aspirantes, actos))
        if all((i, x) in nf for i in aspirantes for x in actos if x != 0)
    ]
    assert any((0, 0) not in nf for nf in puente_con_deber)
    assert any((0, 0) in nf for nf in puente_con_deber)
    print(f'No forzar: sin obligación de obedecer sobre el pan hay {miles(sin_obediencia)} '
          f'combinaciones coherentes de prohibiciones de forzar; en {miles(con_permiso_ambos)} '
          f'ambos pueden forzar (estado de naturaleza) y en {miles(con_prohibicion_ambos)} ambos '
          f'tienen prohibido forzar (N3). De {miles(titulos_vistos)} títulos entre dos personas y '
          f'dos actos, {miles(con_choque)} tienen algún choque; con la regla sin oposición y la '
          'premisa puente, en todos ellos nadie debe obedecer ni nadie puede forzar. Cuando sí hay '
          f'deber, la premisa puente deja {miles(len(puente_con_deber))} variantes que incluyen '
          'tanto permitir como prohibir la fuerza.')


def simetria():
    # Cuatro situaciones de petición sobre el pan de Carla:
    # 0 = nadie, 1 = sólo Ana, 2 = sólo Bruno, 3 = ambos (choque simétrico).
    # Mandatos posibles sobre Carla: 0 = nada, 1 = dar a Ana, 2 = dar a Bruno, 3 = ambos.
    cambia_sit = {0: 0, 1: 2, 2: 1, 3: 3}
    cambia_mand = {0: 0, 1: 2, 2: 1, 3: 3}
    reglas = list(product(range(4), repeat=4))
    coherentes = con_tirano = anonimas = anon_coh = 0
    for r in reglas:
        es_coh = all(m != 3 for m in r)
        es_anon = all(r[cambia_sit[s]] == cambia_mand[r[s]] for s in range(4))
        coherentes += es_coh
        con_tirano += es_coh and r[3] == 1
        anonimas += es_anon
        if es_coh and es_anon:
            anon_coh += 1
            assert r[0] == 0 and r[3] == 0  # en las situaciones simétricas se abstiene
    assert con_tirano > 0

    # Precedencias sobre 2 personas con tiempos en 0..2 (9 perfiles)
    perfiles = list(product(range(3), repeat=2))
    empates = sum(1 for a, b in perfiles if a == b)
    desempatados = sum(1 for a, b in perfiles if a != b)
    for a, b in perfiles:
        p_ana = a < b
        p_bruno = b < a
        assert not (p_ana and p_bruno)
        if a == b:
            assert not p_ana and not p_bruno
        else:
            assert p_ana != p_bruno

    # Rasgo arbitrario frente a hambre (valores 0..2 para Ana y Bruno)
    casos_rasgo = contra_hambre = 0
    for h_a, h_b in perfiles:
        for r_a, r_b in perfiles:
            casos_rasgo += 1
            if r_a < r_b and h_a < h_b:  # gana Ana por rasgo menor aunque Bruno tenga más hambre
                contra_hambre += 1
    assert contra_hambre > 0
    print(f'Simetría y precedencia: de {miles(len(reglas))} reglas sobre el pan de Carla, '
          f'{miles(coherentes)} son coherentes y {miles(con_tirano)} consagran el privilegio de '
          f'Ana en el choque; {miles(anonimas)} son anónimas y {miles(anon_coh)} son a la vez '
          f'anónimas y coherentes, y en las {miles(anon_coh)} la regla se abstiene en las '
          'situaciones simétricas (nadie pide o piden ambos). Con '
          f'tiempos de 0 a 2 ({miles(len(perfiles))} perfiles), «llegar antes» desempata en los '
          f'{miles(desempatados)} casos sin empate y se abstiene en los {miles(empates)} empates. '
          f'De {miles(casos_rasgo)} cruces de hambre y rasgo arbitrario, en {miles(contra_hambre)} '
          'la regla anónima por rasgo da el pan a quien menos hambre tiene.')


def poder_y_puente():
    # 1. El pan: 2 mundos (m=0 dar a Ana, m=1 dar a Bruno).
    actos = (0, 1)
    dip_pan = agl_pan = dilema_pan = 0
    for d in subconjuntos(actos):
        dip = all(any(m == x for m in actos) for x in d)
        agl = all(any(m == x and m == y for m in actos) for x in d for y in d)
        coh = not (0 in d and 1 in d)
        comp = any(all(m == x for x in d) for m in actos)
        assert agl == coh == comp
        dip_pan += dip
        agl_pan += agl
        dilema_pan += dip and not agl
    assert dilema_pan == 1

    # 2. Ser incapaz: acto 0 imposible (ningún mundo), acto 1 posible (1 mundo).
    coh_incapaz = dip_incapaz = 0
    for d in subconjuntos(actos):
        coh = not (0 in d and 1 in d)
        dip = 0 not in d
        coh_incapaz += coh
        dip_incapaz += coh and dip
        if dip:
            assert 0 not in d
    assert coh_incapaz == 3 and dip_incapaz == 2

    # 3. Puente estrecho: 2 personas (0=Ana, 1=Bruno), 2 actos (0=esperar, 1=cruzar).
    # 3 mundos: (0,0) nadie, (1,0) sólo Ana, (0,1) sólo Bruno.
    mundos = [(0, 0), (1, 0), (0, 1)]
    personas = (0, 1)
    pares = list(product(personas, actos))
    morales_puente = coh_p = dip_p = agl_p = comp_p = brecha = 0
    for d in subconjuntos(pares):
        morales_puente += 1
        coh = not any((j, 1 - x) in d for j, x in d)
        dip = all(any(m[j] == x for m in mundos) for j, x in d)
        agl = all(any(m[j] == x and m[j] == y for m in mundos)
                  for j in personas for _, x in d if _ == j for _, y in d if _ == j)
        comp = any(all(m[j] == x for j, x in d) for m in mundos)
        if comp:
            assert dip and agl and coh
        coh_p += coh
        dip_p += dip
        agl_p += agl
        comp_p += comp
        brecha += coh and dip and agl and not comp
    assert brecha == 1  # exactamente «Ana cruza y Bruno cruza»

    # 4. Todos los 256 títulos sobre el puente
    ternas = list(product(personas, personas, actos))
    titulos_coh = titulos_comp = solo_v33 = 0
    for t in subconjuntos(ternas):
        enf_ind = any((k, j, 1 - x) in t for _, j, x in t for k in personas)
        hay_mundo = any(all(m[j] == x for _, j, x in t) for m in mundos)
        hay_moral_comp = any(
            all((j, x) in d for _, j, x in t) and any(all(m[j] == x for j, x in d) for m in mundos)
            for d in subconjuntos(pares)
        )
        assert hay_moral_comp == hay_mundo
        titulos_coh += not enf_ind
        titulos_comp += hay_mundo
        solo_v33 += (not enf_ind) and (not hay_mundo)
    assert solo_v33 > 0
    print(f'Deber implica poder y puente: en el pan, de 4 morales las {miles(dip_pan)} cumplen '
          f'«deber implica poder», {miles(agl_pan)} cumplen aglomeración y exactamente '
          f'{miles(dilema_pan)} es un dilema que cumple lo primero y falla lo segundo. Ante un '
          f'acto imposible, {miles(coh_incapaz)} morales son coherentes pero sólo '
          f'{miles(dip_incapaz)} cumplen «deber implica poder». En el puente estrecho, de '
          f'{miles(morales_puente)} morales, {miles(coh_p)} son coherentes y cumplen aglomeración '
          f'individual, pero sólo {miles(comp_p)} son realizables en conjunto: exactamente '
          f'{miles(brecha)} (mandar cruzar a ambos) pasa la v0.33 y falla en el mundo. De 256 '
          f'títulos sobre el puente, {miles(titulos_coh)} pasan la coherencia de la v0.33, '
          f'{miles(titulos_comp)} son realizables en conjunto y {miles(solo_v33)} chocan entre '
          'personas distintas sin contradecir a ninguna por separado.')


def nucleo():
    mundos = [(0, 0), (1, 0), (0, 1)]
    # La moral vacía cumple todas las condiciones
    vacia = set()
    assert any(all(m[j] == x for j, x in vacia) for m in mundos)

    # Regla de llegada al puente sobre tiempos en 0..3 (16 perfiles)
    perfiles = list(product(range(4), repeat=2))
    activos = empates = 0
    for t0, t1 in perfiles:
        def deberes(a, b):
            if a < b:
                return {(0, 1), (1, 0)}
            if b < a:
                return {(0, 0), (1, 1)}
            return set()
        d = deberes(t0, t1)
        d_swap = deberes(t1, t0)
        assert any(all(m[j] == x for j, x in d) for m in mundos)  # composible
        assert {(1 - j, x) for j, x in d} == d_swap  # anónima
        if t0 == t1:
            empates += 1
            assert not d  # se abstiene y prohíbe forzar
        else:
            activos += 1
            assert len(d) == 2
    print(f'Núcleo ampliado: la moral vacía satisface todas las condiciones lógicas. En el puente '
          f'con tiempos de 0 a 3 ({miles(len(perfiles))} perfiles), la regla de llegada es '
          f'realizable en conjunto y anónima en los {miles(len(perfiles))}, coordina el paso en '
          f'los {miles(activos)} casos sin empate y se abstiene prohibiendo forzar en los '
          f'{miles(empates)} empates.')


if __name__ == '__main__':
    no_forzar()
    simetria()
    poder_y_puente()
    nucleo()
    print('Todas las comprobaciones de v0.34 terminaron correctamente.')
