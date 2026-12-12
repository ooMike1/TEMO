"""Modelos finitos de Estudio v0.6. Ejecutar con Python 3, sin dependencias."""
from fractions import Fraction
from itertools import product

B = (0, 1)
pares = tuple(product(B, repeat=2))


def verifica(nombre, condicion):
    if not condicion:
        raise AssertionError(nombre)
    print("OK |", nombre)


def menus():
    """Sin suponer transitividad, completitud ni irreflexividad del juicio."""
    casos = 0
    for f, mala, relacion in product(pares, pares, product(B, repeat=4)):
        factibles = {a for a in B if f[a]}
        superiores = {c: {a for a in factibles if relacion[2*a+c]} for c in B}
        maximales = {c for c in factibles if not superiores[c]}
        cobertura = all(superiores[c] for c in factibles if mala[c])
        seguridad = not any(mala[c] for c in maximales)
        if cobertura != seguridad:
            raise AssertionError((f, mala, relacion))
        casos += 1
    verifica(f"Cobertura exacta en {casos} menús, clasificaciones y relaciones", casos == 256)

    # Eliminar cada premisa. Acción 1 mala; en el primer perfil existe reparación.
    def condiciones(f, quejas, juicio, c):
        mejora = lambda a: quejas[a] < quejas[c]  # inclusión propia de conjuntos
        return (all(not juicio(a, c) for a in f),
                any(mejora(a) for a in f),
                all(not mejora(a) or juicio(a, c) for a in f))

    q = (set(), {0, 1})
    escenarios = [
        ((0, 1), q, lambda a, c: a < c),  # elige contra juicio
        ((1,), q, lambda a, c: False),    # reparación inaccesible
        ((0, 1), q, lambda a, c: a > c),  # prioridad material
    ]
    for i, datos in enumerate(escenarios):
        verifica(f"Retirar sólo la premisa {('coherencia','reparabilidad','prioridad')[i]} permite elegir 1",
                 condiciones(*datos, 1) == tuple(j != i for j in range(3)))

    bienes = ((1, 2), (3, 0))  # material e integridad, dimensiones activas de v0.5
    comprobados = 0
    for wm, wi in product(range(7), repeat=2):
        valores = [wm*m + wi*i for m, i in bienes]
        optimas = {a for a in B if valores[a] == max(valores)}
        esperado = {0} if wi > wm else ({1} if wi < wm else set(B))
        if optimas != esperado:
            raise AssertionError((wm, wi, optimas))
        comprobados += 1
    verifica("49 pares de pesos, incluidos empate y ambos pesos positivos", comprobados == 49)

    # Mismo agente y menú. Buscar un par de acciones con pérdida propia,
    # mejora ajena y preferencia estricta en alguna deliberación accesible.
    propio, ajeno = (2, 1), (0, 1)
    escalas = (propio, ajeno)
    capaces = set()
    for accesibles in pares:
        if any(accesibles[d] and propio[a] < propio[b] and ajeno[b] < ajeno[a]
               and escalas[d][a] > escalas[d][b] for d, a, b in product(B, repeat=3)):
            capaces.add(accesibles)
    verifica("La capacidad de renunciar depende de las deliberaciones accesibles del mismo agente",
             capaces == {(0, 1), (1, 1)} and all(esc[d] == max(esc) for d, esc in enumerate(escalas)))



def experiencia():
    # Autoconocimiento factivo, sin psicología añadida. Buscar testigos por predicados.
    testigos = set()
    for datos in product(B, repeat=12):
        rep, mala, cree, hace, sabe, previa, miedo, error, intencion, culpa, bien, dano = datos
        if (cree and not mala) or (sabe and not hace) or (bien and mala):
            continue
        if rep and cree and not (hace or previa or miedo or intencion):
            testigos.add("anticipa")
        if rep and miedo and error and bien and hace and not (intencion or dano):
            testigos.add("teme dañar al ayudar")
        if rep and miedo and not error and cree and not hace:
            testigos.add("teme la autoría")
        if sabe and cree and not culpa:
            testigos.add("autor sin culpa sentida")
    verifica("Búsqueda en 4096 asignaciones afectivas con filtros de factividad", len(testigos) == 4)

    # Misma víctima y horizonte; comparamos el efecto de nuestro aviso si se
    # ha cursado o no otro aviso eficaz. El testigo puede equivocarse al respecto.
    def porvenir(avisa, otro_aviso):
        return (1, 2) if avisa or otro_aviso else (3, 0)  # sufrimiento, autonomía

    def hay_mejora(otro_aviso):
        con, sin = porvenir(True, otro_aviso), porvenir(False, otro_aviso)
        return con[0] <= sin[0] and con[1] >= sin[1] and con != sin

    sobreestima = {(creido, real) for creido, real in pares if hay_mejora(creido) and not hay_mejora(real)}
    verifica("Perspectiva de la víctima: un aviso previo ignorado elimina la mejora anticipada",
             sobreestima == {(0, 1)} and hay_mejora(False) and not hay_mejora(True))



def prudencia():
    # Filas = estados; columnas = omitir y actuar. Plan = acción por señal.
    matriz = ((5, 0), (1, 4))
    def frontera(estados):
        def domina(a, b):
            return (all(matriz[s][a] <= matriz[s][b] for s in estados)
                    and any(matriz[s][a] < matriz[s][b] for s in estados))
        return {a for a in B if not any(domina(b, a) for b in B)}

    verifica("Acción e inacción: la frontera prospectiva cambia al conocer el estado",
             frontera([0]) == {1} and frontera([1]) == {0} and frontera(B) == set(B)
             and matriz[0][1] == 0 < matriz[1][1] and matriz[1][1] > matriz[1][0])

    def peor(plan):
        return max(matriz[s][plan[s]] for s in B)
    ciegos = [(a, a) for a in B]
    base = min(map(peor, ciegos))
    informado = min(map(peor, pares))
    verifica("Políticas ciegas e informadas y coste de señal entre 0 y 7",
             (base, informado) == (4, 1) and
             all((informado + k < base) == (k < 3) for k in range(8)))
    verifica("Corrección voluntaria tras la señal sólo si es alcanzable",
             {p for p in pares if peor(p) == informado} == {(1, 0)} and
             peor((1, 1)) == 4)
    # Prueba independiente sobre TODAS las matrices de tamaño 2 × 2 con pérdidas 0..3.
    matrices = 0
    for valores in product(range(4), repeat=4):
        def resultado(plan):
            return max(valores[2*s + plan[s]] for s in B)
        if min(map(resultado, pares)) > min(map(resultado, ciegos)):
            raise AssertionError(valores)
        matrices += 1
    verifica("256 matrices de pérdidas: observar gratis y poder ignorar la señal", matrices == 256)


def juegos():
    # Enumerar desviaciones en la tabla de pagos de cada jugador, incluidas las indiferencias.
    def locales(tabla, p, i):
        for a in B:
            d = (a, p[1]) if i == 0 else (p[0], a)
            if tabla[d][i] > tabla[p][i]:
                return False
        return True

    def equilibrios(tabla):
        return {p for p in pares if all(locales(tabla, p, i) for i in B)}

    acoplado = {p: (int(p[0] == p[1]), int(p[0] != p[1])) for p in pares}
    coordinar = {p: (int(p[0] == p[1]),)*2 for p in pares}
    verifica("Mejores respuestas condicionadas en cada frontera", all(
        locales(acoplado, p, 0) == (p[0] == p[1]) and
        locales(acoplado, p, 1) == (p[1] != p[0]) for p in pares))
    verifica("Nash puros: ninguno en oposición, dos en coordinación",
             equilibrios(acoplado) == set() and equilibrios(coordinar) == {(0, 0), (1, 1)})
    ciclos = []
    for inicio in pares:
        p = inicio
        vistos = set()
        while p not in vistos:
            vistos.add(p)
            x, y = p
            p = (max(B, key=lambda a: acoplado[a, y][0]),
                 max(B, key=lambda b: acoplado[x, b][1]))
        ciclos.append(len(vistos) == 4 and p == inicio)
    verifica("Mejor respuesta simultánea, órbita completa desde cada perfil", all(ciclos))
    histograma = [0]*5
    for pagos in product(pares, repeat=4):
        puntos = equilibrios(dict(zip(pares, pagos)))
        histograma[len(puntos)] += 1
    print("   Juegos por número de Nash puros (0 a 4):", histograma)
    verifica("Enumeración de los 256 juegos binarios con pagos en {0,1}",
             histograma == [2, 44, 114, 80, 16])
    def registro(p):
        x, y = p
        return {(persona, t): (3*(1-y) if persona == 0 else 1 + 4*x*t)
                for persona in range(3) for t in B}
    def resumen(p):
        r = registro(p)
        return tuple(sum(r[i, t] for i in range(3)) for t in B)
    base, nuevo = resumen((0, 0)), resumen((1, 1))
    verifica("Tres personas por dos periodos: la ventaja inicial se invierte",
             base == (5, 5) and nuevo == (2, 10) and sum(base) < sum(nuevo))
    verifica("Una desviación rentable perjudica el resultado del horizonte",
             coordinar[1, 1][0] > coordinar[0, 1][0] and
             sum(resumen((1, 1))) > sum(resumen((0, 1))))


def justicia():
    # Aunque las partes consientan, son decisivas la vigencia y la situación de terceros.
    licencias = {datos for datos in product(B, repeat=6)
                 if all(datos[:4]) and not datos[4] and datos[5]}
    verifica("64 acuerdos: consentimiento completo, revocación y derechos de terceros",
             licencias == {(1, 1, 1, 1, 0, 1)})
    # La protección puede faltar en todos los casos pese a la igualdad de perfiles.
    invariantes = [r for r in pares if all(r[a] == r[b] for a, b in pares)]
    verifica("Con capacidad idéntica, la invariancia admite dos extensiones",
             invariantes == [(0, 0), (1, 1)] and [r for r in invariantes if r[0]] == [(1, 1)])
    cargas = ((3, 0), (0, 1))
    respeta = (True, False)
    minimo = min(B, key=lambda a: sum(cargas[a]))
    verifica("Beneficio agregado, rechazo y menú vacío", minimo == 1 and not respeta[minimo]
             and cargas[minimo][1] > cargas[0][1] and [a for a in [1] if respeta[a]] == [])
    # Por conducta: invasión física, bloqueo de salida. Sin consentimiento ni título.
    interferencias = [(True, False), (False, True), (False, False)]
    compatibles = [permisos for permisos in product(B, repeat=3)
                   if all(not permiso or not any(acto)
                          for permiso, acto in zip(permisos, interferencias))]
    verifica("Pozo: dos de ocho regímenes respetan N3 y discrepan sólo sobre omitir el aviso",
             compatibles == [(0, 0, 0), (0, 0, 1)])
    # (permiso de omitir, permiso de sancionar) tras filtrar por los dos principios.
    def regimenes(agresion, titulo):
        return {(omitir, sancionar) for omitir, sancionar in product(B, repeat=2)
                if not (agresion and omitir) and not (sancionar and not titulo)}

    verifica("Auxilio practicable sin conflicto: agresión o accidente, con o sin título para sancionar",
             regimenes(1, 0) == {(0, 0)} and regimenes(1, 1) == {(0, 0), (0, 1)}
             and regimenes(0, 0) == {(0, 0), (1, 0)} and regimenes(0, 1) == set(pares))
    bienes = ((1, 1, 1, 2), (1, 3, 1, 0))
    def debil(a, b):
        return all(x >= y for x, y in zip(bienes[a], bienes[b]))
    frontera = {a for a in B if not any(debil(b, a) and not debil(a, b) for b in B)}
    verifica("Dos maximales, ningún mayor", frontera == set(B) and
             not any(all(debil(a, b) for b in B) for a in B))


def solidaridad():
    # Necesidad, factibilidad, legitimidad y coste fijos en los ocho perfiles.
    # Enumerar todas las reglas de reconocimiento de razones sobre ese dominio.
    perfiles = list(product(B, repeat=3))  # agresión, vínculo, capacidad de corresponder
    compatibles = [regla for regla in product(B, repeat=len(perfiles)) if all(regla)]
    reciproca = tuple(puede for _, _, puede in perfiles)
    excepciones = {p for p, r in zip(perfiles, reciproca) if not r}
    verifica("256 reglas: exigir reciprocidad excluye cuatro perfiles cubiertos por solidaridad",
             compatibles == [(1,)*8] and reciproca not in compatibles and
             excepciones == {(0, 0, 0), (0, 1, 0), (1, 0, 0), (1, 1, 0)})

    # Accidente, desconocido sin reciprocidad, razón solidaria presente y sin
    # título sancionador. Variar si se acepta el umbral normativo del aviso.
    def admisibles(umbral, coste_minimo, sin_conflicto):
        return {(omitir, sancionar) for omitir, sancionar in pares
                if not sancionar and not (umbral and coste_minimo and sin_conflicto and omitir)}

    abiertos = {(0, 0), (1, 0)}
    verifica("El aviso sólo cierra la opción de omitir al aplicar el umbral sin conflicto",
             admisibles(0, 1, 1) == abiertos and admisibles(1, 1, 1) == {(0, 0)}
             and admisibles(1, 0, 1) == abiertos and admisibles(1, 1, 0) == abiertos)



def contratos():
    # Resolver desde la segunda etapa. Cada par contiene los saldos propios
    # de A y B. Fuera del intercambio ambos obtienen cero.
    def mejores_respuestas(futuro, coste_ruptura):
        saldos = {"cumplir": (4, 2 + futuro), "romper": (-2, 4 - coste_ruptura)}
        mejor = max(b for _, b in saldos.values())
        return {accion: saldo for accion, saldo in saldos.items() if saldo[1] == mejor}

    for futuro, coste in product(range(7), repeat=2):
        respuestas = mejores_respuestas(futuro, coste)
        esperadas = ({"cumplir"} if futuro + coste > 2 else
                     {"romper"} if futuro + coste < 2 else {"cumplir", "romper"})
        if respuestas.keys() != esperadas:
            raise AssertionError((futuro, coste, respuestas))
    verifica("49 escenarios de cumplimiento, indiferencia y ruptura",
             len(mejores_respuestas(1, 1)) == 2)

    # A desconoce el tipo de B. Se varía su frecuencia entre seis casos.
    alta = mejores_respuestas(3, 0)["cumplir"]
    baja = mejores_respuestas(0, 0)["romper"]
    saldos_a = [n * alta[0] + (6 - n) * baja[0] for n in range(7)]
    verifica("Aceptar con riesgo conocido: A gana en esperanza si la probabilidad de cumplimiento supera 1/3",
             [n for n, saldo in enumerate(saldos_a) if saldo > 0] == [3, 4, 5, 6]
             and saldos_a[2] == 0 and min(alta[1], baja[1]) > 0)


def juicio_anticipado():
    # Calcular los dos saldos esperados antes de restarlos y comprobar el umbral.
    casos = 0
    for v, m, s0, s1, r0, r1 in product(range(3), repeat=6):
        cumplir = 2 + v + m
        romper = Fraction((4 - s0 - r0) + (4 - s1 - r1), 2)
        margen = 2*(v + m - 2) + s0 + s1 + r0 + r1
        if 2*(cumplir - romper) != margen:
            raise AssertionError((v, m, s0, s1, r0, r1))
        casos += 1
    verifica("729 escenarios de interés futuro, motivación moral y juicio anticipado", casos == 729)


def autoridad_moral():
    # Para cada una de las 16 políticas de pronunciamiento, actualizar sólo
    # a partir de los contextos en los que la fuente formula el reproche.
    compatibles = {}
    for politica in product(B, repeat=4):
        seleccion = [c for c, reprocha in zip(pares, politica) if reprocha]
        if seleccion:
            compatibles[politica] = Fraction(sum(not cubierto for cubierto, _ in seleccion),
                                             len(seleccion))
    # Contrastar el criterio general con fracciones exactas en tablas acotadas.
    for a, b, c, d in product(range(4), repeat=4):
        if a + b > 0:
            sube = Fraction(a, a+b) > Fraction(a+c, a+b+c+d)
            if sube != (a*d > b*c):
                raise AssertionError((a, b, c, d))
    politica_del_caso = tuple(not (cubierto and informado) for cubierto, informado in pares)
    tras_conocer_cobertura = [not cubierto for (cubierto, _), reprocha in zip(pares, politica_del_caso)
                              if cubierto and reprocha]
    verifica("Crédito revisable: 1/2 inicial, 2/3 tras el reproche y 0 al verificar la cobertura",
             compatibles[(1, 1, 1, 1)] == Fraction(1, 2)
             and compatibles[politica_del_caso] == Fraction(2, 3)
             and tras_conocer_cobertura == [False]
             and set(compatibles.values()) == {0, Fraction(1, 3), Fraction(1, 2), Fraction(2, 3), 1})


if __name__ == "__main__":
    menus()
    experiencia()
    prudencia()
    juegos()
    justicia()
    solidaridad()
    contratos()
    juicio_anticipado()
    autoridad_moral()
