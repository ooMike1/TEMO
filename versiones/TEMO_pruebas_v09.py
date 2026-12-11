"""Enumeraciones exhaustivas sobre dominios pequeños del tratado v0.9."""
from itertools import product


def forzado(admisibles):
    # Lo común a todos los regímenes admisibles, representados como máscaras de bits.
    comun = -1
    for r in admisibles:
        comun &= r
    return comun


def mascara(bits):
    return sum(1 << i for i in bits)


def ruta_identidad(n, dueno, importa):
    # Regímenes de razones entre n etapas; el caso (x, y) ocupa el bit n·x + y.
    # Devuelve la prudencia plena, «sólo importa» y la conjunción de ambas premisas.
    prudencia = mascara(n * x + y for x in range(n) for y in range(n) if dueno[y] == dueno[x])
    implica = [(1 << n * x + y, 1 << n * x + z) for x, y, z in product(range(n), repeat=3)
               if y != z and importa[x][y] <= importa[x][z]]

    def solo_importa(r):
        return all(not r & a or r & b for a, b in implica)
    return prudencia, solo_importa, lambda r: r & prudencia == prudencia and solo_importa(r)


def identidad():
    # Tres etapas repartidas entre personas de las cinco formas posibles; la relación
    # decisiva vale 2 con la propia etapa y 0, 1 o 2 en los demás pares.
    repartos = ((0, 0, 0), (0, 0, 1), (0, 1, 0), (0, 1, 1), (0, 1, 2))
    pares = [(x, y) for x in range(3) for y in range(3) if x != y]
    modelos = alcanza = estable = varias = 0
    for dueno in repartos:
        for valores in product(range(3), repeat=6):
            importa = [[2] * 3 for _ in range(3)]
            for (x, y), v in zip(pares, valores):
                importa[x][y] = v
            egoismo, _, admisible = ruta_identidad(3, dueno, importa)
            comun = forzado(r for r in range(1 << 9) if admisible(r))
            caracterizacion = mascara(3 * x + z for x, z in product(range(3), repeat=2)
                                      if any(dueno[y] == dueno[x] and importa[x][y] <= importa[x][z] for y in range(3)))
            assert comun == caracterizacion
            salto = all(importa[x][z] < importa[x][y] for x, y, z in product(range(3), repeat=3)
                        if dueno[y] == dueno[x] and dueno[z] != dueno[x])
            assert admisible(egoismo) == salto
            # Con más de una persona, la ruta alcanza a otra exactamente cuando no hay salto.
            otra = any(comun >> 3 * x + z & 1 for x, z in product(range(3), repeat=2) if dueno[z] != dueno[x])
            assert otra == (len(set(dueno)) > 1 and not salto)
            modelos += 1
            alcanza += otra
            estable += salto
            varias += salto and len(set(dueno)) > 1
    # Ejemplo de Lean: 0, 1 y 2 son Ana hoy, mañana y de anciana; 3 es Bruno.
    dueno = (0, 0, 0, 1)
    conexion = [[2 if x == y else 1 if {x, y} in ({0, 1}, {1, 2}) else 0 for y in range(4)] for x in range(4)]
    continuidad = [[int(dueno[x] == dueno[y]) for y in range(4)] for x in range(4)]
    _, solo_conexion, admisible = ruta_identidad(4, dueno, conexion)
    assert forzado(r for r in range(1 << 16) if admisible(r)) >> 3 & 1
    egoismo, _, admisible = ruta_identidad(4, dueno, continuidad)
    assert admisible(egoismo) and not egoismo >> 3 & 1
    # Segunda salida: atender sólo a las etapas conectadas; Ana de anciana (2) y Bruno (3) quedan fuera.
    umbral = mascara(4 * x + y for x, y in product(range(4), repeat=2) if conexion[x][y] >= 1)
    assert solo_conexion(umbral) and not umbral >> 2 & 1 and not umbral >> 3 & 1
    return (f"Identidad: en {modelos} modelos lo forzado coincide con la caracterización; la ruta alcanza a otra persona"
            f" en {alcanza} y el egoísmo es coherente en {estable} ({varias} con más de una persona),"
            " exactamente cuando la frontera es un salto")


def publicidad():
    personas = range(3)
    casos = list(product(personas, repeat=2))
    bit = {c: 1 << i for i, c in enumerate(casos)}
    publicas = 0
    for r in range(1 << 9):
        tiene = lambda a, b: bool(r & bit[(a, b)])
        publica = all(tiene(c, b) for a, b, c in product(personas, repeat=3) if tiene(a, b))
        neutral = any(all(tiene(a, b) == (b in F) for a, b in casos)
                      for F in ({b for b in personas if m >> b & 1} for m in range(8)))
        assert publica == neutral
        publicas += publica
    # Punto de partida: cada agente respecto de su propio sufrimiento; se recorren los ocho conjuntos de agentes.
    agentes = [{x for x in personas if m >> x & 1} for m in range(8)]
    for agente in agentes:
        anclas = sum(bit[(x, x)] for x in agente)
        publicas_con_anclas = [r for r in range(1 << 9) if r & anclas == anclas and
                               all(r & bit[(c, b)] for a, b, c in product(personas, repeat=3) if r & bit[(a, b)])]
        assert forzado(publicas_con_anclas) == sum(bit[(a, b)] for a, b in casos if b in agente)
    # Fundamento: los casos con el mismo rasgo de quien sufre valen igual.
    for rasgo, agente in product(product((False, True), repeat=3), agentes):
        clases = [sum(bit[(a, b)] for a, b in casos if rasgo[b] == v) for v in (False, True)]
        anclas = sum(bit[(x, x)] for x in agente)
        comun = forzado(r for r in range(1 << 9)
                        if r & anclas == anclas and all(r & c in (0, c) for c in clases))
        assert comun == sum(bit[(a, b)] for a, b in casos if any(rasgo[x] == rasgo[b] for x in agente))
    # Interpelación: b se dirige a c y c le entiende; se recorren los pares distintos.
    distintos = [(b, c) for b, c in casos if b != c]
    combinaciones = 0
    for interpela, entiende, agente in product(range(1 << 6), range(1 << 6), agentes):
        llega = {(b, c) for i, (b, c) in enumerate(distintos) if interpela >> i & 1}
        entendido = {(c, b) for i, (c, b) in enumerate(distintos) if entiende >> i & 1}
        exigido = sum(bit[(x, x)] for x in agente) | sum(bit[(c, b)] for b, c in llega if (c, b) in entendido)
        comun = forzado(r for r in range(1 << 9) if r & exigido == exigido)
        assert comun == sum(bit[(c, b)] for c, b in casos
                            if (c == b and c in agente) or ((b, c) in llega and (c, b) in entendido))
        combinaciones += 1
    return (f"Publicidad: de 512 relaciones, {publicas} son públicas y son las neutrales; con el punto de partida sólo"
            " se fuerza la razón respecto de los agentes; el fundamento alcanza exactamente a quien comparte el rasgo"
            f" con algún agente; la interpelación coincide en {combinaciones} combinaciones")


def exigencia():
    # Dos personas y dos clases de pretensión; el triple (a, c, k) ocupa el bit 4·a + 2·c + k.
    trios = list(product(range(2), repeat=3))
    combinaciones = 0
    for exige_m, competente in product(range(1 << 8), range(4)):
        exige = lambda a, b, k: exige_m >> 4 * a + 2 * b + k & 1
        exigido = 0
        for a, b, c, k in product(range(2), repeat=4):
            if exige(a, b, k) and competente >> c & 1:
                exigido |= 1 << 4 * a + 2 * c + k
        comun = forzado(d for d in range(1 << 8) if d & exigido == exigido)
        assert comun == sum(1 << 4 * a + 2 * c + k for a, c, k in trios
                            if any(exige(a, b, k) for b in range(2)) and competente >> c & 1)
        combinaciones += 1
    # Ejemplo de Lean: Ana (0) exige abstención (0) a Bruno (1); 3 es el animal.
    debe = lambda a, c, k: a == 0 and k == 0 and c != 3
    assert debe(0, 2, 0) and not debe(0, 3, 0) and not debe(0, 1, 1) and not debe(2, 1, 0)
    return f"Exigencia: en {combinaciones} combinaciones de exigencias y competencias lo forzado coincide con la caracterización"


def rutas():
    # Escena común: 0 Ana, 1 Bruno, 2 Carla, 3 un animal. Se calcula a quién alcanza Ana por cada ruta.
    personas = range(4)
    casos = list(product(personas, repeat=2))
    bit = {c: 1 << i for i, c in enumerate(casos)}

    def desde_ana(r):
        return {b for b in personas if r & bit[(0, b)]}

    # Punto de partida común: cada agente (Ana, Bruno, Carla) respecto de su propio sufrimiento.
    anclas = sum(bit[(x, x)] for x in range(3))

    def por_fundamento(rasgo):
        clases = [sum(bit[(a, b)] for a, b in casos if rasgo[b] == v) for v in (False, True)]
        return desde_ana(forzado(r for r in range(1 << 16)
                                 if r & anclas == anclas and all(r & c in (0, c) for c in clases)))

    sufrir, humanidad = (True,) * 4, (True, True, True, False)
    interpelado = anclas | bit[(0, 1)]
    alcance = {
        "sufrimiento": por_fundamento(sufrir),
        "humanidad": por_fundamento(humanidad),
        "interpelación": desde_ana(forzado(r for r in range(1 << 16) if r & interpelado == interpelado)),
        "exigencia": {c for c in personas if c != 3},
    }
    assert alcance == {"sufrimiento": {0, 1, 2, 3}, "humanidad": {0, 1, 2},
                       "interpelación": {0, 1}, "exigencia": {0, 1, 2}}
    # Contramodelo conjunto: razón fundada en la humanidad y deber mínimo de la exigencia.
    razon = sum(bit[(a, b)] for a, b in casos if humanidad[b])
    assert razon & interpelado == interpelado and not any(razon & bit[(a, 3)] for a in personas)
    return ("Rutas: desde Ana, el sufrimiento alcanza a 4, la humanidad a 3, la interpelación a 2 y la exigencia a 3;"
            " sólo el sufrimiento alcanza al animal")


if __name__ == "__main__":
    for prueba in (identidad, publicidad, exigencia, rutas):
        print(prueba())
