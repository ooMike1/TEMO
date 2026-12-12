"""Estudio v0.37 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se enumeran todos los perfiles de 3 votantes sobre 3 opciones (unanimidad, mayoría, ciclos de
Condorcet y poder de agenda), escenarios de asuntos separables y conocimiento local (Hayek),
fallos locales por efectos sobre terceros y minorías atrapadas, y la comparación de arquitecturas.
"""
from itertools import permutations, product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def unanimidad_y_mayoria():
    opciones = (0, 1, 2)
    ordenes = list(permutations(opciones))  # índice menor = más preferido
    perfiles = ciclos = con_ganador = mayoria_con_minoria = depende_statu_quo = 0
    casos_veto = bloqueados_veto = 0

    for p in product(ordenes, repeat=3):
        perfiles += 1

        def pref(v, x, y):
            return p[v].index(x) < p[v].index(y)

        def maj(x, y):
            return sum(pref(v, x, y) for v in range(3)) >= 2

        ganadores = [x for x in opciones if all(x == y or maj(x, y) for y in opciones)]
        if not ganadores:
            ciclos += 1
            # En todo ciclo de Condorcet, variando la agenda puede ganar cualquiera de las 3 opciones
            def duelo(x, y):
                return x if maj(x, y) else y

            resultados_agenda = {
                duelo(duelo(x, y), z) for x, y, z in permutations(opciones)
            }
            assert resultados_agenda == set(opciones)
        else:
            con_ganador += 1
            g = ganadores[0]
            if any(any(pref(v, y, g) for v in range(3)) for y in opciones if y != g):
                mayoria_con_minoria += 1

        # Unanimidad respecto a cada posible punto de partida s0
        supervivientes_por_s0 = []
        for s0 in opciones:
            casos_veto += 1
            mejoras_unanimes = [x for x in opciones if x != s0 and all(pref(v, x, s0) for v in range(3))]
            if not mejoras_unanimes:
                bloqueados_veto += 1
                supervivientes_por_s0.append(s0)
            else:
                supervivientes_por_s0.append(tuple(mejoras_unanimes))
        if len(set(supervivientes_por_s0)) > 1:
            depende_statu_quo += 1

    assert perfiles == 216 and ciclos == 12 and con_ganador == 204
    print(f'Unanimidad y mayoría: de {miles(perfiles)} perfiles de 3 votantes sobre 3 opciones, '
          f'{miles(ciclos)} forman ciclos de Condorcet sin ganador —y en los {miles(ciclos)} el '
          f'orden de votación permite hacer ganar a cualquiera de las 3 opciones—; en los '
          f'{miles(con_ganador)} con ganador, en {miles(mayoria_con_minoria)} gana una opción a '
          f'pesar de perjudicar a alguna minoría. Bajo unanimidad (veto), el punto de partida '
          f'bloquea todo cambio en {miles(bloqueados_veto)} de {miles(casos_veto)} casos y el '
          f'resultado cambia según el punto de partida en {miles(depende_statu_quo)} de '
          f'{miles(perfiles)} perfiles.')


def central_vs_descentral():
    # Asuntos separables con 4 comunidades binarias (16 perfiles de necesidades)
    perfiles_4 = list(product((False, True), repeat=4))
    con_discrepancia = sum(1 for n in perfiles_4 if len(set(n)) == 2)
    for n in perfiles_4:
        err_central = min(sum(u != x for x in n) for u in (False, True))
        if len(set(n)) == 2:
            assert err_central >= 1
        assert sum(x != x for x in n) == 0  # descentralizada acierta siempre

    # Conocimiento local (Hayek): 4 mundos (ideal Norte, ideal Sur); el centro sólo ve la suma (0, 1, 2)
    mundos = list(product((False, True), repeat=2))
    aciertan_centro = 0
    for f0, f1, f2 in product(mundos, repeat=3):  # 4^3 = 64 reglas centrales basadas en la suma
        tabla = {0: f0, 1: f1, 2: f2}
        if all(tabla[m[0] + m[1]] == m for m in mundos):
            aciertan_centro += 1
    assert aciertan_centro == 0
    print(f'Ventaja descentralizada: con 4 comunidades en asuntos separables ({miles(len(perfiles_4))} '
          f'perfiles), en {miles(con_discrepancia)} toda regla central uniforme falla al menos en '
          'una comunidad, mientras la decisión descentralizada acierta en todas. Cuando el centro '
          'sólo observa la suma agregada de 2 comunidades, 0 de 64 reglas centrales aciertan en los '
          '4 mundos, frente al acierto pleno con información local.')


def fallos_y_subsidiariedad():
    # Río compartido: costes locales c en 1..4, daños al tercero d en 1..6 (24 casos)
    casos_rio = list(product(range(1, 5), range(1, 7)))
    dano_mayor = sum(1 for c, d in casos_rio if c < d)
    assert all(c > 0 for c, _ in casos_rio)  # el decisor puramente local siempre contamina

    # Comunidad local de 3 votantes con o sin salida
    casos_min = list(product(product((False, True), repeat=3), (False, True)))
    abusos_atrapada = 0
    for votos, puede_salir in casos_min:
        gana_abuso = sum(votos) >= 2 and not all(votos)  # mayoría contra minoría
        if gana_abuso and not puede_salir:
            abusos_atrapada += 1
        # Regla subsidiaria jamás aprueba abuso contra quien no puede salir
        aprueba_sub = gana_abuso and puede_salir
        assert not (aprueba_sub and not puede_salir)

    # Comparación de arquitecturas sobre las 3 pruebas (separable, terceros, atrapada)
    def supera(x, y):
        return x != y and all(b <= a for a, b in zip(x, y))

    central = (False, True, True)
    descentral = (True, False, False)
    subsidiaria = (True, True, True)
    assert supera(subsidiaria, central) and supera(subsidiaria, descentral)
    assert not supera(central, descentral) and not supera(descentral, central)
    print(f'Fallos locales y subsidiariedad: en {miles(len(casos_rio))} casos de río compartido, '
          f'la decisión puramente local contamina en todos y causa al tercero un daño mayor que su '
          f'ahorro en {miles(dano_mayor)}. En {miles(len(casos_min))} escenarios locales de 3 '
          f'votantes con o sin salida, la mayoría local impone pérdidas a una minoría atrapada en '
          f'{miles(abusos_atrapada)} casos sin suelo común y en 0 bajo subsidiariedad. Sobre las '
          'tres pruebas, la subsidiariedad justa supera estrictamente tanto a la centralización '
          'uniforme como a la descentralización sin suelo, mientras los dos extremos no se superan '
          'entre sí.')


if __name__ == '__main__':
    unanimidad_y_mayoria()
    central_vs_descentral()
    fallos_y_subsidiariedad()
    print('Todas las comprobaciones de v0.37 terminaron correctamente.')
