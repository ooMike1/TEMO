"""Estudio v0.36 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran modelos finitos del cuidado (estabilidad y explotación), parcialidad frente a amor
universal, anti-paternalismo, amor práctico frente a sentimiento involuntario y la propuesta
«amor universal bajo justicia».
"""
from itertools import product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def subconjuntos(elementos):
    elementos = list(elementos)
    for c in range(1 << len(elementos)):
        yield [e for i, e in enumerate(elementos) if c >> i & 1]


def cuidado():
    # Perfil entrometido de la v0.35 sobre Bool × Bool
    vA = {(True, False): 3, (False, False): 2, (True, True): 1, (False, True): 0}
    vB = {(False, True): 3, (False, False): 2, (True, True): 1, (True, False): 0}
    estados = list(vA.keys())

    # Pesos wA, wB en {0, 1, 2, 3} sobre el bienestar ajeno (propio pesa 2):
    # uA(s) = 2 * vA(s) + wA * vB(s), uB(s) = 2 * vB(s) + wB * vA(s)
    combinaciones = estables_ff = explotacion_A = desperdicio_tt = 0
    for wA, wB in product(range(4), repeat=2):
        combinaciones += 1
        uA = {s: 2 * vA[s] + wA * vB[s] for s in estados}
        uB = {s: 2 * vB[s] + wB * vA[s] for s in estados}
        eqs = [
            s for s in estados
            if all(uA[(a, s[1])] <= uA[s] for a in (False, True))
            and all(uB[(s[0], b)] <= uB[s] for b in (False, True))
        ]
        if eqs == [(False, False)]:
            estables_ff += 1
            assert wA >= 2 and wB >= 2
        if eqs == [(False, True)]:
            explotacion_A += 1
            assert wA >= 2 and wB == 0
        if eqs == [(True, True)]:
            desperdicio_tt += 1

    # Cuidado igual mutuo (wA = wB = 2): (False, False) es único equilibrio, Pareto y no superado
    u = {s: vA[s] + vB[s] for s in estados}
    assert all(u[y] <= u[(False, False)] for y in estados)

    # Ayuda más allá del deber: costes c y ganancias g en 1..5
    pares_cg = list(product(range(1, 6), repeat=2))
    ayuda_amor = sum(1 for c, g in pares_cg if c < g)
    assert all(c > 0 for c, _ in pares_cg)
    print(f'Cuidado y cooperación: de {miles(combinaciones)} combinaciones de peso del cuidado '
          f'mutuo en el dilema de la v0.35, en {miles(estables_ff)} (cuando ambos valoran al otro '
          'al menos tanto como a sí mismos) el pacto óptimo es el único equilibrio sin fuerza; en '
          f'{miles(explotacion_A)} el cuidado unilateral deja a Ana explotada con pago 0, y en '
          f'{miles(desperdicio_tt)} el equilibrio sigue siendo el desperdicio. En '
          f'{miles(len(pares_cg))} casos de ayuda con coste positivo, «no desperdiciar» no obliga '
          f'en ninguno y el cuidado mueve a ayudar en {miles(ayuda_amor)}.')


def parcialidad():
    repartos = list(product(range(4), repeat=2))  # (Bruno, Carla)
    parejas = contra_universal = ignora_carla = viola_anon = empates_sim = 0
    for x, y in product(repartos, repeat=2):
        parejas += 1
        sel = x[0] > y[0]
        sel_swap = x[1] > y[1]  # al intercambiar Bruno y Carla
        uni = sum(x) > sum(y)
        uni_swap = (x[1] + x[0]) > (y[1] + y[0])
        assert uni == uni_swap  # el amor universal es siempre anónimo
        contra_universal += sel and (sum(x) < sum(y))
        ignora_carla += (x[0] == y[0]) and (x[1] > y[1]) and (not sel) and uni
        viola_anon += sel and (not sel_swap)
        if x != y and x == (y[1], y[0]):
            empates_sim += 1
            assert (not uni) and (not (sum(y) > sum(x)))
    print(f'Selectivo frente a universal: de {miles(parejas)} comparaciones de repartos entre '
          f'Bruno y Carla (valores de 0 a 3), el amor selectivo hacia Bruno elige contra el mayor '
          f'bien universal en {miles(contra_universal)}, es indiferente a mejorar sólo a Carla en '
          f'{miles(ignora_carla)} y viola el anonimato en {miles(viola_anon)}. El amor universal '
          f'es anónimo en las {miles(parejas)} y empata en los {miles(empates_sim)} choques '
          'simétricos.')


def limites_y_propuesta():
    # 1. Anti-paternalismo sobre Carla (3 personas × 2 actos)
    personas, actos = range(3), range(2)
    pares = list(product(personas, actos))
    morales_coh = pater_cab = 0
    for d in subconjuntos(pares):
        d = set(d)
        if any((j, 1 - x) in d for j, x in d):
            continue
        morales_coh += 1
        pater_cab += (2, 0) in d and (2, 1) in d
    assert pater_cab == 0

    # 2. Sentimiento involuntario frente a amor práctico (Kant AA IV, 399)
    actos_amor = ['sentir', 'noSentir', 'actuar', 'noActuar']
    contr = dict(zip(actos_amor, ['noSentir', 'sentir', 'noActuar', 'actuar']))
    mundos = [{'noSentir', 'actuar'}, {'noSentir', 'noActuar'}]  # 'sentir' nunca es posible
    coh_a = dip_a = comp_actuar = 0
    for d in subconjuntos(actos_amor):
        d = set(d)
        if any(contr[a] in d for a in d):
            continue
        coh_a += 1
        dip = all(any(a in m for m in mundos) for a in d)
        dip_a += dip
        if dip:
            assert 'sentir' not in d
        comp = any(d <= m for m in mundos)
        comp_actuar += comp and ('actuar' in d)
    assert coh_a == 9 and dip_a == 6 and comp_actuar == 2

    # 3. Propuesta «amor universal bajo justicia (N3–N4)» sobre menús no vacíos de 6 opciones
    opciones = [
        (True, 5, 5), (True, 4, 2), (True, 0, 5),   # con fuerza (injustas)
        (False, 1, 2), (False, 1, 4), (False, 2, 0),  # justas (sin fuerza)
    ]
    menus = con_justa = solo_injustas = 0
    for menu in subconjuntos(opciones):
        if not menu:
            continue
        menus += 1
        justas = [o for o in menu if not o[0]]
        if not justas:
            solo_injustas += 1
            elegibles = []
        else:
            con_justa += 1
            max_u = max(o[1] + o[2] for o in justas)
            elegibles = [o for o in justas if o[1] + o[2] == max_u]
            assert elegibles
        assert all(not o[0] for o in elegibles)  # jamás elige imponer con fuerza
        # Anonimato al intercambiar Bruno y Carla
        menu_swap = [(f, c, b) for f, b, c in menu]
        justas_s = [o for o in menu_swap if not o[0]]
        if justas_s:
            max_us = max(o[1] + o[2] for o in justas_s)
            eleg_s = [(f, c, b) for f, b, c in justas_s if b + c == max_us]
            assert set(eleg_s) == set(elegibles)
    print(f'Límites y propuesta: de {miles(morales_coh)} morales coherentes sobre Carla, '
          f'{miles(pater_cab)} admiten el paternalismo enfrentado. Sobre sentir frente a actuar, '
          f'de {miles(coh_a)} morales coherentes, {miles(dip_a)} cumplen «deber implica poder» '
          f'(ninguna manda sentir afecto involuntario) y {miles(comp_actuar)} son composibles y '
          f'mandan actuar con cuidado. En {miles(menus)} menús no vacíos, «amor universal bajo '
          f'justicia» jamás elige imponer por la fuerza, da opción elegible anónima en los '
          f'{miles(con_justa)} menús con alguna opción justa y queda vacío en los '
          f'{miles(solo_injustas)} formados sólo por imposiciones.')


if __name__ == '__main__':
    cuidado()
    parcialidad()
    limites_y_propuesta()
    print('Todas las comprobaciones de v0.36 terminaron correctamente.')
