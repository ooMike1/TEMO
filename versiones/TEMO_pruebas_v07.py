"""Enumeraciones exhaustivas sobre dominios pequeños del tratado v0.7."""
from itertools import product


def simetria():
    pares = tuple(product(range(2), repeat=2))
    anonimas = []
    for valores in product(range(2), repeat=4):
        regla = dict(zip(pares, valores))
        if all(regla[i, j] == regla[1-i, 1-j] for i, j in pares):
            anonimas.append(valores)
    assert set(anonimas) == {(x, y, y, x) for x, y in pares}
    return f"{len(anonimas)} de 16 reglas de dos roles son anónimas"


def compresion():
    # Cuatro contextos equiprobables. Los dos primeros emiten una señal,
    # los dos últimos, otra. Se enumeran todas las tablas de referencia.
    distribucion = [0, 0, 0]
    for referencia in product(range(2), repeat=4):
        errores = [sum(tabla[i//2] != r for i, r in enumerate(referencia))
                   for tabla in product(range(2), repeat=2)]
        cota = sum(referencia[i] != referencia[i+1] for i in (0, 2))
        assert min(errores) == cota
        distribucion[cota] += 1
    assert distribucion == [4, 8, 4]
    return f"referencias con mínimo de 0, 1 y 2 errores: {distribucion}"


def etapas():
    perfiles = tuple(product(range(2), repeat=2))

    def pago(k, p, i):
        return 1 + k if p[i] == k else 0

    def direccion(k, p):
        return 1 + int(bool(k and all(p)))

    def nash(k, p):
        for i in range(2):
            for a in range(2):
                desv = list(p)
                desv[i] = a
                if pago(k, desv, i) > pago(k, p, i):
                    return False
        return True

    soluciones = [(k, r) for k in range(2) for r in product(perfiles, repeat=2)
                  if all(nash(j, r[j]) for j in range(2))
                  and all(direccion(j, r[j]) <= direccion(k, r[k]) for j in range(2))]
    assert soluciones == [(1, ((0, 0), (1, 1)))]
    return "1 solución por etapas entre 32 planes completos"


def auxilio():
    # Cada subconjunto representa las personas atendidas por un plan.
    coberturas = [set(), {0}, {1}, {0, 1}]
    menus = 0
    for planes in product(coberturas, repeat=3):
        for cualificada in product((False, True), repeat=3):
            alternativas = [p for p, via in zip(planes, cualificada) if via]
            permitidos = [p for p in planes if not any(p < q for q in alternativas)]
            assert permitidos
            if any(alternativas):
                assert all(permitidos)
            if set() in planes and {0} in alternativas and {1} in alternativas:
                if {0, 1} not in planes:
                    assert {0} in permitidos and {1} in permitidos
            menus += 1
    assert menus == 512
    return f"{menus} menús de auxilio con dos víctimas y tres planes"


def comparaciones_de_auxilio():
    perfiles = list(product(range(4), repeat=2))
    pesos = list(product(range(1, 5), repeat=2))
    mejoras = 0
    for (a, r), (b, s) in product(perfiles, repeat=2):
        acuerdo = all(p*a + q*r < p*b + q*s for p, q in pesos)
        domina = a <= b and r <= s and (a, r) != (b, s)
        assert acuerdo == domina
        mejoras += acuerdo
    assert mejoras == 84
    return f"{mejoras} mejoras comunes en 256 comparaciones de auxilio con 16 ponderaciones"


def informacion_y_eleccion():
    perdidas = tuple(product(range(3), repeat=2))
    tablas = 0
    for ramas in product(perdidas, repeat=3):
        mejor_fija = min(sum(a for a, _ in ramas), sum(b for _, b in ramas))
        segun_senal = sum(min(a, b) for a, b in ramas)
        cambia = any(a < b for a, b in ramas) and any(b < a for a, b in ramas)
        assert (segun_senal < mejor_fija) == cambia
        tablas += 1
    return f"{tablas} tablas de tres señales contrastadas con las dos decisiones fijas"


def excepciones_certificables():
    # Dos señales, cuatro estados y todas las valoraciones binarias posibles.
    tablas = list(product((False, True), repeat=4))
    inaccesibles = 0
    for senal, mejora in product(tablas, repeat=2):
        compatibles = [[t for t in range(4) if senal[t] == senal[s]] for s in range(4)]
        algun_certificado = any(all(mejora[t] for t in celda) for celda in compatibles)
        senales_con_fallo = {observada for observada, mejor in zip(senal, mejora) if not mejor}
        falla_en_cada_celda = set(senal) == senales_con_fallo
        assert (not algun_certificado) == falla_en_cada_celda
        inaccesibles += falla_en_cada_celda
    return f"{inaccesibles} de {len(tablas)**2} pares de señal y valoración impiden todo certificado"


if __name__ == "__main__":
    for prueba in (simetria, compresion, etapas, auxilio, comparaciones_de_auxilio, informacion_y_eleccion, excepciones_certificables):
        print(prueba())
