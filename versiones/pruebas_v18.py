"""Estudio v0.18 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Un modelo tiene n mundos y una observación que da a cada mundo uno de K resultados. Una afirmación
es un conjunto de mundos. Los casos y los puentes repiten, con código propio, los de
Estudio_v18/Precaucion.lean.
"""
from fractions import Fraction
from itertools import product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def no_refuta(obs, P, w):
    return any(obs[v] == obs[w] and P[v] for v in range(len(obs)))


def decide(obs, P, w):
    return all(P[v] for v in range(len(obs)) if obs[v] == obs[w])


def no(P):
    return tuple(not p for p in P)


def modelos(N, K, k):
    """Observaciones y k afirmaciones sobre n mundos, para n de 1 a N."""
    for n in range(1, N + 1):
        for obs in product(range(K), repeat=n):
            for afirmaciones in product(product((False, True), repeat=n), repeat=k):
                yield obs, afirmaciones


def supera(obs, P, w):
    return any(decide(obs, no(P), u) for u in range(len(obs))) and no_refuta(obs, P, w)


def saber(N=5, K=3):
    total = contrarios = ambas = 0
    for obs, (P,) in modelos(N, K, 1):
        for w in range(len(obs)):
            total += 1
            acepta = no_refuta(obs, P, w) and no_refuta(obs, no(P), w)
            assert acepta == (not decide(obs, P, w) and not decide(obs, no(P), w))
            assert not decide(obs, P, w) or P[w]
            assert not (decide(obs, P, w) and decide(obs, no(P), w))
            contrarios += acepta
            ambas += supera(obs, P, w) and supera(obs, no(P), w)
    prueba, P = (0, 1, 1, 2), (True, True, False, False)
    assert supera(prueba, P, 1) and supera(prueba, no(P), 1)
    tetera = (0, 0)
    assert all(no_refuta(tetera, (True, False), w) and no_refuta(tetera, (False, True), w) for w in range(2))
    print(f'Saber: en {miles(total)} casos (mundo, observación y afirmación, hasta {N} mundos y {K} resultados), '
          f'«cierto mientras no se refute» acepta una afirmación y su contraria exactamente cuando lo que se ve '
          f'no decide ninguna; ocurre en {miles(contrarios)}. Lo decidido es siempre verdadero y nunca se '
          f'decide una afirmación junto con su contraria.')
    print(f'  En {miles(ambas)} casos, una afirmación y su contraria superan la misma prueba, que podía '
          f'refutar a las dos. Con una observación que no distingue mundos, como la de la tetera, no se '
          f'refuta ni que exista ni que no.')


def indicio(N=8):
    total = definidos = eleva = 0
    for sc, ss, nc, ns in product(range(N + 1), repeat=4):
        total += 1
        cruzado = (sc + ss) * (sc + nc) < sc * (sc + ss + nc + ns)
        assert cruzado == (ss * nc < sc * ns)
        assert cruzado == (nc * (sc + ss) < sc * (nc + ns))
        if sc + nc and sc + ss and nc + ns:
            definidos += 1
            despues, antes = Fraction(sc, sc + nc), Fraction(sc + ss, sc + ss + nc + ns)
            assert (despues > antes) == cruzado == (Fraction(sc, sc + ss) > Fraction(nc, nc + ns))
        if ss == ns == 0:
            assert not cruzado
        eleva += cruzado
    assert Fraction(3, 3 + 7) == Fraction(3 + 0, 3 + 0 + 7 + 0)
    print(f'Indicio: en {miles(total)} muestras con hasta {N} seres de cada clase, la señal eleva la proporción '
          f'de los que sienten exactamente cuando es más frecuente entre ellos; lo hace en {miles(eleva)}. En las '
          f'{miles(definidos)} en que las proporciones existen, Python lo comprueba con fracciones exactas.')
    print('  La señal de quien la muestra siempre no eleva nada: si 3 de 10 sienten y los 10 la muestran, la '
          'proporción sigue en 3 de 10.')


def mentes(N=4, K=2):
    modelos_validos = 0
    for obs, (cree, siente, otro) in modelos(N, K, 3):
        n = range(len(obs))
        if not all(cree[v] == cree[w] for v in n for w in n if obs[v] == obs[w]):
            continue
        if not all(any(obs[v] == obs[w] and otro[v] != otro[w] for v in n) for w in n):
            continue
        modelos_validos += 1
        for w in n:
            if not cree[w]:
                continue
            zombi = any(obs[v] == obs[w] and cree[v] and not siente[v] for v in n)
            assert decide(obs, siente, w) == (not zombi)
            assert not all(siente[v] for v in n if cree[v]) or decide(obs, siente, w)
            assert not decide(obs, otro, w) and not decide(obs, no(otro), w)
            for k in product((False, True), repeat=K):
                assert any(obs[v] == obs[w] and k[obs[v]] != otro[v] for v in n)
                if k[obs[w]]:
                    assert not all(otro[v] for v in n if k[obs[v]])
    obs, cree, siente = (0, 0), (True, True), (True, False)
    assert siente[0] and not decide(obs, siente, 0)
    print(f'Mentes: en {miles(modelos_validos)} modelos con hasta {N} mundos que cumplen el acceso a la propia '
          f'creencia y la simetría, quien cree que siente lo sabe exactamente si ningún mundo igual lo hace creer '
          f'sin sentir. Lo que se ve no decide si el otro siente, todo criterio falla en algún mundo igual y '
          f'ningún puente vale en todos los mundos.')


def precaucion(N=4, K=3):
    total = exactos = 0
    for obs, (siente,) in modelos(N, K, 1):
        n = range(len(obs))
        total += 1
        prec = tuple(any(obs[v] == o and siente[v] for v in n) for o in range(K))
        assert all(prec[obs[w]] == no_refuta(obs, siente, w) for w in n)
        seguras = [k for k in product((False, True), repeat=K) if all(k[obs[w]] for w in n if siente[w])]
        assert prec in seguras and all(k[o] for k in seguras for o in range(K) if prec[o])
        hay = any(all(siente[w] for w in n if k[obs[w]]) for k in seguras)
        decidido = all(siente[v] == siente[w] for v in n for w in n if obs[v] == obs[w])
        assert hay == decidido
        exactos += decidido
    print(f'Precaución: en {miles(total)} modelos con hasta {N} mundos y {K} resultados, proteger mientras no se '
          f'refute que siente es seguro y toda regla segura lo incluye. Hay una regla segura y exacta en los '
          f'{miles(exactos)} modelos en que lo que se ve decide si siente, y sólo en ellos.')


# dice, cuerpo humano, corteza, nervios, conducta flexible, habla y conducta imitadas
CASOS = {
    'adulto': (1, 1, 1, 1, 1, 0),
    'bebé': (0, 1, 1, 1, 1, 0),
    'paciente sin respuesta': (0, 1, 1, 1, 0, 0),
    'perro': (0, 0, 1, 1, 1, 0),
    'pulpo': (0, 0, 0, 1, 1, 0),
    'robot que aprende': (0, 0, 0, 0, 1, 0),
    'programa que conversa': (1, 0, 0, 0, 0, 1),
}
PUENTES = ['testimonio', 'cuerpo humano', 'corteza', 'nervios', 'conducta']


def protege(c):
    di, hu, co, ne, cd, im = CASOS[c]
    return bool((di or cd) and not im or hu or co or ne)


def casos():
    incluye = {p: {c: bool(CASOS[c][i]) for c in CASOS} for i, p in enumerate(PUENTES)}
    firmes = ('adulto', 'bebé', 'perro')
    assert [p for p in PUENTES if all(incluye[p][c] for c in firmes)] == ['corteza', 'nervios', 'conducta']
    assert all(any(protege(c) and not incluye[p][c] for c in CASOS) for p in PUENTES)
    assert [c for c in CASOS if not protege(c)] == ['programa que conversa']
    assert [p for p in PUENTES if incluye[p]['programa que conversa']] == ['testimonio']
    pasos = [('adulto', 'bebé'), ('bebé', 'paciente sin respuesta'), ('bebé', 'perro'), ('perro', 'pulpo'),
             ('pulpo', 'robot que aprende')]
    separa = [[i for i in range(6) if CASOS[a][i] != CASOS[b][i]] for a, b in pasos]
    assert separa == [[0], [4], [1], [2], [3]]
    print('Casos: ✓ siente según el puente, · no; columnas: ' + ', '.join(PUENTES) + ', precaución.')
    for c in CASOS:
        print(f'  {c:<23}' + ' '.join('✓' if incluye[p][c] else '·' for p in PUENTES) +
              (' ✓' if protege(c) else ' ·'))
    print('  Cada indicio es lo único que separa dos casos: el habla, al adulto del bebé; la conducta, al bebé '
          'del paciente; el cuerpo humano, al bebé del perro; la corteza, al perro del pulpo; los nervios, al '
          'pulpo del robot. Sólo la corteza, los nervios y la conducta incluyen al adulto, al bebé y al perro. '
          'Cada puente deja fuera a alguien que la precaución protege, y ésta sólo deja fuera al programa, que '
          'sólo el testimonio incluye.')


if __name__ == '__main__':
    saber()
    indicio()
    mentes()
    precaucion()
    casos()
