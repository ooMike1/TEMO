"""Estudio v0.17 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Precios y cantidades enteros. Un mercado tiene una oferta creciente y una demanda
decreciente, y se vende lo menor de las dos. Los casos y los criterios repiten, con código
propio, los de Estudio_v17/Pacto.lean.
"""
from itertools import combinations_with_replacement as crecientes, product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def decrecientes(Q, P):
    return [s[::-1] for s in crecientes(range(Q), P)]


def ventas(S, D, p):
    return min(S[p], D[p])


def mercado(P=6, Q=5):
    total = con_cruce = 0
    for S, D in product(list(crecientes(range(Q), P)), decrecientes(Q, P)):
        total += 1
        cruces = [e for e in range(P - 1) if S[e] <= D[e] and D[e + 1] <= S[e + 1]]
        con_cruce += bool(cruces)
        mejor = max(ventas(S, D, p) for p in range(P))
        for e in cruces:
            assert mejor == max(ventas(S, D, e), ventas(S, D, e + 1))
            assert all(ventas(S, D, q) <= ventas(S, D, p) for p in range(e + 1, P) for q in range(p, P))
    S, D = (0, 1, 2, 3), (3, 1, 3, 0)
    assert S[0] <= D[0] and D[1] <= S[1] and ventas(S, D, 2) > max(ventas(S, D, 0), ventas(S, D, 1))
    print(f'Mercados: de {miles(total)} pares de oferta y demanda con {P} precios, {miles(con_cruce)} tienen '
          f'cruce. En todos ellos, ningún precio vende más que el cruce y, por encima de él, subir el '
          f'precio nunca vende más.')
    print('  Sin una demanda decreciente falla: con oferta 0, 1, 2, 3 y demanda 3, 1, 3, 0, el cruce está '
          'entre 0 y 1, y a precio 2 se vende más.')


def beneficio(c, p, q):
    return (p - c) * q


def optimos(f, P):
    m = max(map(f, range(P)))
    return {p for p in range(P) if f(p) == m}


def cartel(P=5, Q=4):
    repartos = 0
    for D in decrecientes(Q, P):
        for c in range(3):
            unico = [beneficio(c, p, D[p]) for p in range(P)]
            for cuota in product(*(range(D[p] + 1) for p in range(P))):
                conjunto = [beneficio(c, p, cuota[p]) + beneficio(c, p, D[p] - cuota[p]) for p in range(P)]
                assert conjunto == unico
                assert optimos(conjunto.__getitem__, P) == optimos(unico.__getitem__, P)
                repartos += 1
    D, c = [max(0, 10 - p) for p in range(11)], 2
    (pm,) = optimos(lambda p: beneficio(c, p, D[p]), 11)
    print(f'Cártel: en {miles(repartos)} repartos entre dos miembros, el beneficio conjunto es a cada precio '
          f'el de un vendedor único, y les convienen los mismos precios.')
    print(f'  Con demanda 10 − p y coste 2, el cártel y el vendedor único fijan {pm} y venden {D[pm]}. Con '
          f'competencia el precio baja a {c} y se venden {D[c]}. Si entra un competidor, el vendedor que '
          f'estaba pasa de ganar {beneficio(c, pm, D[pm])} a ganar {beneficio(c, c, D[c])}.')


def acceso(D, c, F, p):
    return D[p] if F <= max(0, p - c) * D[p] else 0


def invento(P=7, Q=5, C=4, Fs=range(1, 9)):
    modelos = viables = 0
    for D in decrecientes(Q, P):
        for c, F in product(range(C), Fs):
            modelos += 1
            cubren = [p for p in range(P) if F <= max(0, p - c) * D[p]]
            assert all(acceso(D, c, F, q) == 0 for q in range(min(c + 1, P)))
            assert all(acceso(D, c, F, p) > 0 for p in cubren)
            viables += bool(cubren)
    D, c, F = [max(0, 10 - p) for p in range(11)], 2, 12
    cubren = [p for p in range(11) if F <= (p - c) * D[p]]
    mejor = max(cubren, key=lambda p: D[p])
    print(f'Invento: en {miles(modelos)} modelos, ningún precio que no pase del coste de fabricar permite '
          f'inventar. En los {miles(viables)} en que algún precio lo permite, cualquiera de esos precios da '
          f'más acceso.')
    print(f'  Con demanda 10 − p, coste 2 e inventar a coste {F}, permiten inventar los precios de '
          f'{cubren[0]} a {cubren[-1]}. El de más acceso es {mejor}, con {D[mejor]} ventas; a precio {c} se '
          f'venderían {D[c]} si el medicamento existiera, pero nadie lo inventaría.')


# pacto, fuera del margen, regla común, fuerza o garantía rota, daño a un ajeno
CASOS = {
    'competidor': (0, 0, 0, 0, 1),
    'bar único': (0, 1, 0, 0, 1),
    'cártel sin ley': (1, 1, 0, 0, 1),
    'cártel con ley': (1, 1, 1, 0, 1),
    'gremio': (0, 0, 1, 0, 1),
    'sindicato': (1, 1, 0, 0, 1),
    'sindicato ante empleador único': (1, 0, 0, 0, 1),
    'invento': (0, 1, 0, 0, 0),
    'garantía': (1, 1, 0, 1, 1),
}
CRITERIOS = {
    'consentimiento': lambda pa, fu, re, vi, da: vi,
    'no dañar': lambda pa, fu, re, vi, da: vi or da,
    'precio justo': lambda pa, fu, re, vi, da: vi or fu,
    'juego limpio': lambda pa, fu, re, vi, da: vi or re,
    'pacto fuera del margen': lambda pa, fu, re, vi, da: vi or (pa and fu),
}


def casos():
    injusto = {k: {c: bool(f(*r)) for c, r in CASOS.items()} for k, f in CRITERIOS.items()}
    parte = lambda c: (0, 0, 0, int(c == 'garantía'), 0)
    compone = {k for k, f in CRITERIOS.items()
               if all(f(*parte(c)) or not f(*r) for c, r in CASOS.items() if r[0])}
    distingue = {k for k in CRITERIOS if injusto[k]['cártel sin ley'] != injusto[k]['bar único']}
    carteles = {k for k in CRITERIOS if injusto[k]['cártel sin ley'] and injusto[k]['cártel con ley']
                and not injusto[k]['competidor']}
    libres = {k for k in CRITERIOS if not injusto[k]['bar único'] and not injusto[k]['invento']}
    assert compone == {'consentimiento'} and distingue == {'pacto fuera del margen'}
    assert carteles == {'precio justo', 'pacto fuera del margen'}
    assert libres == {'consentimiento', 'juego limpio', 'pacto fuera del margen'}
    assert CASOS['sindicato'] == CASOS['cártel sin ley']
    assert [k for k in CRITERIOS if injusto[k]['competidor']] == ['no dañar']
    print('Casos: ✗ injusto, · lícito; columnas: ' + ', '.join(CRITERIOS) + '.')
    for c in CASOS:
        print(f'  {c:<31}' + ' '.join('✗' if injusto[k][c] else '·' for k in CRITERIOS))
    print('  Sólo el consentimiento cumple la composición. Sólo el pacto fuera del margen distingue el cártel '
          'sin ley del bar único. Condenan los dos cárteles sin condenar al competidor el precio justo y el '
          'pacto fuera del margen; de ellos, sólo el segundo deja libres al bar único y al invento. El '
          'sindicato ante empresas que compiten tiene los mismos rasgos que el cártel sin ley.')


if __name__ == '__main__':
    mercado()
    cartel()
    invento()
    casos()
