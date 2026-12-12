"""Enumeraciones exhaustivas sobre dominios pequeños del tratado v0.8."""
from fractions import Fraction
from itertools import product


def regimen_minimo():
    # Dos rescates incompatibles; un régimen es el conjunto de rescates que realiza.
    regimenes = [frozenset(r) for r in ((), (0,), (1,), (0, 1))]
    admisibles = [r for r in regimenes if 0 in r or 1 in r]
    forzado = frozenset.intersection(*admisibles)
    assert len(admisibles) == 3 and not forzado and forzado not in admisibles
    return "Deber disyuntivo: 3 de 4 regímenes admisibles, ningún rescate forzado y lo común incumple el deber"


def paridad():
    # Dos personas y dos momentos. Un caso es un par de etapas (quién, de quién).
    etapas = tuple(product(range(2), repeat=2))
    casos = tuple(product(etapas, repeat=2))
    diagonal = sum(1 << i for i, (x, y) in enumerate(casos) if x == y)
    total = 0
    for persona_irrelevante, momento_irrelevante in product((False, True), repeat=2):
        perfil = [(persona_irrelevante or x[0] == y[0], momento_irrelevante or x[1] == y[1])
                  for x, y in casos]
        clases = {}
        for i, p in enumerate(perfil):
            clases[p] = clases.get(p, 0) | (1 << i)

        def admisible(r):
            return r & diagonal == diagonal and all(r & c in (0, c) for c in clases.values())

        forzado, cuenta = (1 << len(casos)) - 1, 0
        for r in range(1 << len(casos)):
            if admisible(r):
                forzado &= r
                cuenta += 1
        prevision = sum(1 << i for i, (x, y) in enumerate(casos)
                        if (persona_irrelevante or x[0] == y[0]) and (momento_irrelevante or x[1] == y[1]))
        assert forzado == prevision and admisible(forzado)
        prudencia = casos.index(((0, 0), (0, 1)))
        altruismo = casos.index(((0, 0), (1, 0)))
        assert bool(forzado >> prudencia & 1) == momento_irrelevante
        assert bool(forzado >> altruismo & 1) == persona_irrelevante
        total += cuenta
    return f"{4 * (1 << len(casos))} relaciones sobre 16 pares de etapas: {total} admisibles y lo forzado coincide con la paridad"


def numero():
    # Grupos de 4 personas como máscaras de bits; un par (Y, X) significa «Y no es peor que X».
    n, grupos = 4, range(16)
    talla = [bin(g).count("1") for g in grupos]
    ampliar = {(y, x) for x in grupos for y in grupos if x & ~y == 0}
    sustituir = {(x & ~(1 << a) | 1 << b, x) for x in grupos for a in range(n) for b in range(n)
                 if x >> a & 1 and not x >> b & 1}
    anadir = {(x | 1 << b, x) for x in grupos for b in range(n) if not x >> b & 1}

    def encadenar(rel):
        rel = set(rel)
        for k in grupos:
            rel |= {(z, x) for z, y in rel if y == k for y2, x in rel if y2 == k}
        return rel

    def combinar(no_peor, mejor):
        while True:
            nuevo = mejor | {(z, x) for z, y in no_peor for y2, x in mejor if y == y2}
            if nuevo == mejor:
                return mejor
            mejor = nuevo

    por_numero = {(y, x) for x in grupos for y in grupos if talla[x] <= talla[y]}
    no_peor = encadenar(ampliar | sustituir)
    assert no_peor == por_numero
    assert combinar(no_peor, anadir) == {(y, x) for y, x in por_numero if talla[x] < talla[y]}
    assert (0b0110, 0b0001) not in ampliar | sustituir  # sin encadenar: {1, 2} frente a {0}
    assert (0b0010, 0b0001) not in encadenar(ampliar)  # sin sustituir
    assert (0b0011, 0b0001) not in encadenar(sustituir)  # sin ampliar
    faltan = len(por_numero - ampliar - sustituir)

    # Para «mejor», encadenar sobra y cada una de las otras cuatro premisas hace falta.
    estricto = {(y, x) for y, x in por_numero if talla[x] < talla[y]}
    assert combinar(ampliar | sustituir, anadir) == estricto
    rel = lambda f: {(y, x) for x in grupos for y in grupos if f(y, x)}
    incluido = lambda x, y: x & ~y == 0
    contramodelos = (  # sin ampliar, sin sustituir, sin añadir y sin combinar (lectura de Taurek)
        (rel(lambda y, x: talla[x] == talla[y]), rel(lambda y, x: talla[y] == talla[x] + 1)),
        (rel(lambda y, x: incluido(x, y)), rel(lambda y, x: incluido(x, y) and x != y)),
        (por_numero, set()),
        (rel(lambda y, x: not (incluido(y, x) and x != y)), rel(lambda y, x: incluido(x, y) and x != y)))
    for falta, (no_peor, mejor) in enumerate(contramodelos):
        cumple = (ampliar <= no_peor, sustituir <= no_peor, anadir <= mejor,
                  all((z, x) in mejor for z, y in no_peor for y2, x in mejor if y == y2))
        assert [not c for c in cumple] == [i == falta for i in range(4)] and not estricto <= mejor
        assert (encadenar(no_peor) == no_peor) == (falta < 3)  # los empates de Taurek no se encadenan
    return (f"16 grupos de 4 personas: las tres premisas fijan las {len(por_numero)} comparaciones por número;"
            f" sin encadenar faltan {faltan} y sin sustituir o sin ampliar también faltan;"
            f" para «mejor» encadenar sobra y las otras cuatro premisas hacen falta")


def urgencia():
    casos, con_titulo = 0, 0
    for instante, demora, cierre, grave, negativa, limitada in product(range(4), range(4), range(4),
                                                                      (False, True), (False, True), (False, True)):
        a_tiempo = instante + demora <= cierre
        presunto = not a_tiempo and grave and not negativa and limitada
        # Regímenes sobre (sacar del agua, esperar); sólo sacar es injerencia y nunca hay consentimiento.
        def respeta_pna(sacar, esperar, titulo):
            return not sacar or titulo
        permite_con_titulo = any(sacar and respeta_pna(sacar, esperar, presunto)
                                 for sacar, esperar in product((False, True), repeat=2))
        permite_sin_titulo = any(sacar and respeta_pna(sacar, esperar, False)
                                 for sacar, esperar in product((False, True), repeat=2))
        assert permite_con_titulo == presunto and not permite_sin_titulo
        assert not (a_tiempo and presunto)
        casos += 1
        con_titulo += presunto
    return f"{casos} urgencias: el rescate es admisible en {con_titulo} y en ninguna con respuesta a tiempo"


def silencio():
    def acredita(fiable):
        # ¿Prueba el silencio de todos que todos aceptan, en todo modelo que cumple la regla?
        vectores = list(product((False, True), repeat=len(fiable)))
        return all(all(acepta) for acepta, objeta in product(vectores, repeat=2)
                   if not any(objeta) and all(a or o or not f for f, a, o in zip(fiable, acepta, objeta)))

    assert all(acredita(f) == all(f) for f in product((False, True), repeat=2))
    simmons = sum(acredita((all(c),)) for c in product((False, True), repeat=4))

    # Turno y cercado: en el segundo calendario, Bruno espera a mañana para decidir.
    def certifica(uso, criterio):
        observa = lambda manana: (True, True, manana and uso == "turno")
        return all(criterio(m) for m in (False, True) if observa(m) == observa(False))

    acepta = lambda manana: not manana
    assert certifica("turno", acepta)
    assert not certifica("cercado", acepta) and not certifica("cercado", lambda m: not acepta(m))

    favorables = 0
    for a, b, c, d in product(range(8), repeat=4):  # aceptan y callan, aceptan y hablan, dudan y callan, dudan y hablan
        cruzado = b * c < a * d
        assert ((a + b) * (a + c) < a * (a + b + c + d)) == cruzado
        if a + c:
            assert (Fraction(a, a + c) > Fraction(a + b, a + b + c + d)) == cruzado
        favorables += cruzado
    return (f"Silencio: con dos personas acredita sólo si ambas son fiables; con las condiciones de Simmons,"
            f" en {simmons} de 16 combinaciones; el turno lo acredita y el cercado no;"
            f" es indicio favorable en {favorables} de 4096 muestras")


def prevision():
    def conflicto(menor, mayor, demora, cierre, t):
        return menor if t + demora <= cierre else mayor

    for menor, mayor, demora, cierre, ahora, despues in product(range(3), range(3), range(3), range(6), range(6), range(6)):
        if menor < mayor:
            agrava = conflicto(menor, mayor, demora, cierre, ahora) < conflicto(menor, mayor, demora, cierre, despues)
            assert agrava == (ahora + demora <= cierre < despues + demora)

    # Dos estados del mundo; la señal los distingue o no. Se recorren los cuatro regímenes de deberes.
    modelos = 0
    for cierres, distingue, legitimo, razonable, demora, ahora, despues in product(
            product(range(5), repeat=2), (False, True), product((False, True), repeat=2),
            product((False, True), repeat=2), range(3), range(4), range(5)):
        senal = (0, 1) if distingue else (0, 0)
        agrava = [conflicto(0, 1, demora, c, ahora) < conflicto(0, 1, demora, c, despues) for c in cierres]
        previsto = [all(agrava[y] for y in range(2) if senal[y] == senal[s]) for s in range(2)]
        admisibles = [d for d in product((False, True), repeat=2)
                      if all(d[s] or not (previsto[s] and legitimo[s] and razonable[s]) for s in range(2))]
        forzado = [all(d[s] for d in admisibles) for s in range(2)]
        cerrado = [all(ahora + demora <= cierres[y] < despues + demora for y in range(2) if senal[y] == senal[s])
                   and legitimo[s] and razonable[s] for s in range(2)]
        assert forzado == cerrado
        modelos += 1

    assert not conflicto(0, 1, 1, 0, 1) < conflicto(0, 1, 1, 0, 2)  # prever sin que sirva
    assert conflicto(0, 1, 1, 2, 1) < conflicto(0, 1, 1, 2, 3)  # servir sin poder prever: plazo corto
    assert not conflicto(0, 1, 1, 5, 1) < conflicto(0, 1, 1, 5, 3)  # plazo largo, indistinguible
    assert conflicto(0, 1, 1, 1, 0) < conflicto(0, 1, 1, 1, 2)  # Bruno debe objetar hoy
    return f"Previsión: esperar agrava sólo si el plazo sigue abierto y luego se cierra; {modelos} modelos de dos estados confirman el alcance exacto"


def prudente(opciones, estados, perdida, c):
    """Regla de v0.6: c es admisible y ninguna opción admisible la mejora sin empeorarla en algún estado."""
    return c in opciones and not any(
        all(perdida(s, a) <= perdida(s, c) for s in estados) and any(perdida(s, a) < perdida(s, c) for s in estados)
        for a in opciones)


def mal_menor():
    def conflicto(menor, mayor, demora, cierre, t):
        return menor if t + demora <= cierre else mayor

    for menor, mayor, demora, cierre, ahora, despues in product(range(3), range(3), range(3), range(6), range(6), range(6)):
        if menor <= mayor and ahora <= despues:  # en el plazo de dos niveles, esperar nunca mejora
            assert conflicto(menor, mayor, demora, cierre, ahora) <= conflicto(menor, mayor, demora, cierre, despues)

    # Pérdidas cualesquiera en que actuar ya nunca es peor. Casos: pares (estado, persona).
    casos = tuple(product(range(2), repeat=2))
    pares = [(ya, luego) for ya in range(3) for luego in range(3) if ya <= luego]
    modelos = 0
    for tabla, distingue, admisible in product(product(pares, repeat=len(casos)), (False, True), (False, True)):
        opciones = (True, False) if admisible else (False,)
        perdida = lambda i, ya: tabla[i][0 if ya else 1]
        for s in range(2):
            posibles = [i for i, (estado, _) in enumerate(casos) if not distingue or estado == s]
            posible = any(perdida(i, True) < perdida(i, False) for i in posibles)
            assert not admisible or prudente(opciones, posibles, perdida, True)
            assert (not prudente(opciones, posibles, perdida, False)) == (admisible and posible)
        modelos += 1

    cercado = lambda cercara, objetar: 1 if objetar else (2 if cercara else 0)
    assert all(prudente((True, False), (True, False), cercado, o) for o in (True, False))
    assert all(any(cercado(c, not o) < cercado(c, o) for c in (True, False)) for o in (True, False))
    incierto = lambda corto, ya: conflicto(0, 1, 1, 2 if corto else 5, 1 if ya else 3)
    assert not prudente((True, False), (True, False), incierto, False) and incierto(False, True) == incierto(False, False)
    return (f"Mal menor: en {modelos} modelos con dos estados y dos personas la regla prudente descarta esperar"
            " sólo si es posible agravar; en el cercado incierto las dos opciones son prudentes y ambas pueden fallar")


def imaginario():
    def domina(casos, perdida, a, c):
        return (all(perdida(x, a) <= perdida(x, c) for x in casos)
                and any(perdida(x, a) < perdida(x, c) for x in casos))

    def prudentes(opciones, casos, perdida):
        return {c for c in opciones if not any(domina(casos, perdida, a, c) for a in opciones)}

    opciones, estados = (0, 1), (0, 1)
    casos = [(eco, s) for eco in (False, True) for s in estados]  # directos y del eco
    modelos = cambia = invierte = 0
    for directo, eco, visible in product(product(range(3), repeat=4), product(range(3), repeat=4), (False, True)):
        vista = (lambda a: a) if visible else (lambda a: 0)
        con_eco = lambda x, a: eco[2 * x[1] + vista(a)] if x[0] else directo[2 * x[1] + a]
        suma = lambda s, a: directo[2 * s + a] + eco[2 * s + vista(a)]
        solo = lambda s, a: directo[2 * s + a]
        for a, c in product(opciones, repeat=2):
            if vista(a) == vista(c):  # lo que no se ve no enseña
                assert domina(casos, con_eco, a, c) == domina(estados, solo, a, c)
            if any(solo(s, c) < solo(s, a) for s in estados):  # el eco no impone
                assert not domina(casos, con_eco, a, c)
        invierte += any(domina(estados, solo, a, c) and domina(estados, suma, c, a)
                        for a, c in product(opciones, repeat=2))
        if not visible:
            assert prudentes(opciones, casos, con_eco) == prudentes(opciones, estados, solo)
        cambia += prudentes(opciones, casos, con_eco) != prudentes(opciones, estados, solo)
        modelos += 1
    assert cambia and invierte

    # Asamblea (1) o privado (0): mismo efecto directo; sólo la asamblea se ve y enseña a hablar.
    asamblea = lambda x, a: (0 if a else 1) if x[0] else 1
    assert prudentes(opciones, estados, lambda s, a: 1) == {0, 1} and prudentes(opciones, casos, asamblea) == {1}
    # Plazo incierto: actuar ya (1) por mera posibilidad se ve y enseña a actuar por sospecha.
    def conflicto(cierre, t):
        return 0 if t + 1 <= cierre else 1
    plazo = lambda corto, ya: conflicto(2 if corto else 5, 1 if ya else 3)
    sospecha = lambda x, a: a if x[0] else plazo(x[1], a)
    assert prudentes(opciones, estados, plazo) == {1} and prudentes(opciones, casos, sospecha) == {0, 1}
    assert prudentes(opciones, estados, lambda s, a: plazo(s, a) + a) == {0}

    # H1 en el cercado: Bruno debía hablar en los dos calendarios; se recorren los cuatro regímenes.
    for otorga, confia in product((False, True), repeat=2):
        admisibles = [r for r in product((False, True), repeat=2) if all(r[m] or not (otorga and confia) for m in range(2))]
        assert [all(r[m] for r in admisibles) for m in range(2)] == [otorga and confia] * 2
    return (f"Imaginario: en {modelos} modelos lo que no se ve no cambia nada y el eco nunca impone;"
            f" el eco cambia las opciones prudentes en {cambia} y sumarlo invierte una preferencia directa en {invierte};"
            " H1 depende sólo de la lectura común y de la confianza")


if __name__ == "__main__":
    for prueba in (regimen_minimo, paridad, numero, urgencia, silencio, prevision, mal_menor, imaginario):
        print(prueba())
