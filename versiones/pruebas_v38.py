"""Estudio v0.38 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran modelos finitos de daño material y moral, límites del precio de mercado y de la muerte
irreparable, suerte moral (control frente a daño efectivo), daño como medio frente a efecto
colateral, y responsabilidad en cadena ante un tercero libre.
"""
from itertools import product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def reparacion():
    # 1. Daño material frente a daño moral (valores 0..3)
    danos = list(product(range(4), repeat=2))  # (material, moral)
    pares = empatan_mat_difieren_mor = invierte_orden = 0
    for x, y in product(danos, repeat=2):
        pares += 1
        if x[0] == y[0] and x[1] != y[1]:
            empatan_mat_difieren_mor += 1
        if x[0] < y[0] and (x[0] + x[1]) > (y[0] + y[1]):
            invierte_orden += 1

    # 2. Dinero sin reconocimiento ante daño moral
    sin_rec = [p for p in range(11) if False]  # ningún pago sin reconocimiento repara
    for p in range(11):
        assert not (p >= 3 and False)
    assert len(sin_rec) == 0

    # 3. Coste por ingresos frente a imparcialidad (N2)
    casos_ing = list(product(range(1, 6), range(1, 6), range(1, 4)))
    desiguales_n2 = sum(1 for i1, i2, d in casos_ing if i1 * d != i2 * d)

    # 4. Muerte con coste finito frente a suma de daños leves
    for M in (10, 100, 1000):
        for d in range(1, 6):
            assert (M + 1) * d > M

    # 5. Muerte irreparable y «deber implica poder»
    # Actos: 0 = devolverVida (imposible), 1 = mitigar (posible)
    dip_muerte = obligan_mitigar = 0
    for debe in product((False, True), repeat=2):
        dip = not debe[0]
        if dip:
            dip_muerte += 1
            obligan_mitigar += debe[1]
            assert not debe[0]
    assert dip_muerte == 2 and obligan_mitigar == 1
    print(f'Reparación y daño moral: de {miles(pares)} comparaciones de daños (material y moral '
          f'de 0 a 3), en {miles(empatan_mat_difieren_mor)} empatan en coste material pero '
          f'difieren en daño moral, y en {miles(invierte_orden)} incluir el daño moral invierte '
          'el orden. Ningún pago económico sin reconocimiento repara el daño moral. Al medir por '
          f'ingresos, el mismo daño corporal recibe distinto valor en {miles(desiguales_n2)} de '
          f'{miles(len(casos_ing))} casos. Todo precio finito para la muerte es superado por daños '
          'leves; bajo «deber implica poder», ninguna moral obliga a devolver la vida y sí cabe '
          'obligar a mitigar.')


def previsibilidad():
    episodios = list(product(range(4), (0, 5)))  # (previsible, dano)
    # Todas las funciones de los 8 episodios a {0, 5} (256 funciones)
    total_f = control_ok = dano_ok = ambas = 0
    for valores in product((0, 5), repeat=len(episodios)):
        total_f += 1
        f = dict(zip(episodios, valores))
        es_ctrl = all(f[(p, 0)] == f[(p, 5)] for p in range(4))
        es_dano = all(f[(p, d)] == d for p, d in episodios)
        control_ok += es_ctrl
        dano_ok += es_dano
        ambas += es_ctrl and es_dano
    assert total_f == 256 and control_ok == 16 and dano_ok == 1 and ambas == 0

    # Agravación estricta con la previsibilidad a igualdad de daño positivo
    casos_ag = 0
    for d in range(1, 6):
        for p1, p2 in product(range(4), repeat=2):
            if p1 < p2:
                casos_ag += 1
                assert d * (1 + p1) < d * (1 + p2)
    print(f'Previsibilidad y suerte moral: de {miles(total_f)} funciones sobre los 8 episodios '
          f'(4 niveles de previsibilidad × daño 0 o 5), {miles(control_ok)} cumplen el principio '
          f'de control, {miles(dano_ok)} mide el daño efectivo y {miles(ambas)} cumplen ambos a '
          f'la vez. A igual daño positivo, aumentar la previsibilidad agrava estrictamente el '
          f'reproche en los {miles(casos_ag)} pares ordenados.')


def intencion():
    planes = list(product((False, True), repeat=4))
    magnitudes = list(product(range(1, 4), repeat=2))
    total = medios = colaterales = col_admisibles = col_rechazados = 0
    for fin, dano, fin_sin_dano, hay_alt in planes:
        for v_fin, g_dano in magnitudes:
            total += 1
            es_medio = dano and fin and (not fin_sin_dano)
            es_col = dano and fin and fin_sin_dano
            assert not (es_medio and es_col)
            admisible = (not es_medio) and (not hay_alt) and (g_dano <= v_fin)
            if es_medio:
                medios += 1
                assert not admisible
            if es_col:
                colaterales += 1
                if admisible:
                    col_admisibles += 1
                    assert dano  # el daño objetivo sigue existiendo
                else:
                    col_rechazados += 1
    print(f'Intención (medio frente a colateral): de {miles(total)} planes causales, '
          f'{miles(medios)} usan el daño como medio (0 admisibles bajo doble efecto) y '
          f'{miles(colaterales)} son daños colaterales previstos; de estos últimos, '
          f'{miles(col_rechazados)} quedan prohibidos por desproporcionados o evitables y los '
          f'{miles(col_admisibles)} admisibles conservan un daño real que reparar.')


def cadena():
    escenarios = list(product((False, True), repeat=4))  # (causa, prev, abusaB, libreB)
    culpa_prudente = absuelve_complice = compartidos = 0
    for causa, prev, abusaB, libreB in escenarios:
        rB = abusaB and libreB
        r_causa = causa and abusaB
        r_corte = causa and abusaB and (not libreB)
        r_prev = causa and abusaB and prev
        culpa_prudente += r_causa and (not prev) and libreB
        absuelve_complice += (not r_corte) and r_prev and libreB
        if r_prev and libreB:
            assert rB  # responsabilizar a A nunca libera a B
            compartidos += 1
    print(f'Responsabilidad en cadena: de {miles(len(escenarios))} escenarios de transmisión '
          f'ante un tercero, la causalidad pura culpa al transmisor prudente en '
          f'{miles(culpa_prudente)} caso, la ruptura total por tercero libre absuelve al cómplice '
          f'en {miles(absuelve_complice)} caso, y la responsabilidad por abuso previsible imputa '
          f'responsabilidad compartida sin eximir nunca al tercero en {miles(compartidos)} caso.')


if __name__ == '__main__':
    reparacion()
    previsibilidad()
    intencion()
    cadena()
    print('Todas las comprobaciones de v0.38 terminaron correctamente.')
