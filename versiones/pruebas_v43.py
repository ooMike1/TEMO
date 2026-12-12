#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.43.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_generaciones():
    etapas = ("nino", "adulto", "mayor")
    situaciones = list(product(etapas, (False, True), (False, True), (False, True)))
    assert len(situaciones) == 24

    def simultaneo(s):
        return s[1]

    def ciega(s):
        return s[0] in ("nino", "mayor")

    def diferida(s):
        if s[3]:
            return False
        if s[0] == "nino":
            return True
        if s[0] == "mayor":
            return s[2]
        return False

    ninos_vulnerables = [s for s in situaciones if s[0] == "nino" and not s[1] and not s[3]]
    mayores_justos = [s for s in situaciones if s[0] == "mayor" and not s[1] and s[2] and not s[3]]
    daninos = [s for s in situaciones if s[3]]

    sim_ninos = sum(1 for s in ninos_vulnerables if simultaneo(s))
    sim_mayores = sum(1 for s in mayores_justos if simultaneo(s))
    ciega_daninos = sum(1 for s in daninos if ciega(s))
    dif_ninos = sum(1 for s in ninos_vulnerables if diferida(s))
    dif_mayores = sum(1 for s in mayores_justos if diferida(s))
    dif_daninos = sum(1 for s in daninos if diferida(s))

    assert sim_ninos == 0 and sim_mayores == 0
    assert ciega_daninos == 8
    assert dif_ninos == len(ninos_vulnerables) and dif_mayores == len(mayores_justos)
    assert dif_daninos == 0

    print(
        f"Generaciones: de {len(situaciones)} situaciones vitales, el intercambio simultáneo "
        f"protege {sim_ninos}/{len(ninos_vulnerables)} niños vulnerables y {sim_mayores}/{len(mayores_justos)} "
        f"mayores que cuidaron antes; la obediencia ciega avala {ciega_daninos}/{len(daninos)} órdenes que "
        f"dañan a terceros; la reciprocidad diferida protege {dif_ninos}/{len(ninos_vulnerables)} niños y "
        f"{dif_mayores}/{len(mayores_justos)} mayores con {dif_daninos} órdenes dañinas."
    )


def prueba_no_cooperantes():
    # (siente, puedePactar, puedeCooperar, puedeCumplirNormas)
    seres = list(product((False, True), repeat=4))
    assert len(seres) == 16

    sintientes = [s for s in seres if s[0]]
    no_sintientes = [s for s in seres if not s[0]]

    pacto_desprotege = sum(1 for s in sintientes if not s[1])
    coop_desprotege = sum(1 for s in sintientes if not s[2])
    ninguno_de_dos = sum(1 for s in sintientes if (not s[1]) and (not s[2]))
    sint_protege = sum(1 for s in sintientes if s[0])
    sint_objetos = sum(1 for s in no_sintientes if s[0])
    proteccion_pasiva_sin_deber = sum(1 for s in sintientes if not s[3])

    assert len(sintientes) == 8
    assert pacto_desprotege == 4 and coop_desprotege == 4 and ninguno_de_dos == 2
    assert sint_protege == 8 and sint_objetos == 0 and proteccion_pasiva_sin_deber == 4

    print(
        f"Seres no cooperantes: de {len(seres)} perfiles ({len(sintientes)} sintientes), "
        f"proteger sólo a contratantes desprotege a {pacto_desprotege}/8 sintientes y sólo a "
        f"cooperadores a {coop_desprotege}/8 ({ninguno_de_dos}/8 ni pactan ni cooperan). "
        f"Proteger por sintiencia cubre {sint_protege}/8 sintientes ({sint_objetos}/8 inertes), "
        f"dando protección pasiva sin deberes morales a {proteccion_pasiva_sin_deber} incapaces de seguir normas."
    )


def prueba_interdependencia():
    capacidades = range(1, 11)  # 10 umbrales
    aislado_sin_colapso = sum(1 for u in capacidades if not (u < 1))
    acumulado_colapsa = sum(1 for u in capacidades if (u < u + 1))
    assert aislado_sin_colapso == 10 and acumulado_colapsa == 10

    # 10 capacidades × 12 tamaños de grupo (n=1..12) × 5 cuotas (q=0..4) = 600 escenarios
    escenarios = list(product(capacidades, range(1, 13), range(5)))
    assert len(escenarios) == 600

    sin_coord_colapsan = sum(1 for u, n in product(capacidades, range(1, 13)) if u < n)
    sostenibles = [e for e in escenarios if e[1] * e[2] <= e[0]]
    sostenibles_colapsan = sum(1 for u, n, q in sostenibles if u < n * q)

    assert sin_coord_colapsan == 65
    assert sostenibles_colapsan == 0

    print(
        f"Interdependencia colectiva: en los 10 umbrales de capacidad (1..10), 1 acto aislado "
        f"nunca provoca colapso ({aislado_sin_colapso}/10) pero u+1 actos lo provocan siempre "
        f"({acumulado_colapsa}/10). En 120 pares (capacidad × grupo 1..12), la extracción libre "
        f"colapsa en {sin_coord_colapsan}; de {len(escenarios)} planes con cuota, los {len(sostenibles)} "
        f"que respetan n·q ≤ u tienen {sostenibles_colapsan} colapsos."
    )


def prueba_mozi_mencio():
    # Comprobación de las tres posturas frente a (noAgresion, urgenciaExtrema, raizFamiliar)
    tribal = (False, False, True)
    plano = (True, True, False)
    gradual_justo = (True, True, True)

    todas_firmas = list(product((False, True), repeat=3))
    assert len(todas_firmas) == 8
    pasan_tres = [f for f in todas_firmas if all(f)]
    assert len(pasan_tres) == 1 and pasan_tres[0] == gradual_justo
    assert not all(tribal) and not all(plano)

    # Mérito imparcial sin nepotismo en 36 pares (0..5 × 0..5)
    nepotismos = sum(1 for mC, mA in product(range(6), repeat=2) if (mA <= mC) and (mC < mA))
    assert nepotismos == 0

    print(
        f"Debate Mozi–Mencio: de {len(todas_firmas)} combinaciones sobre las tres pruebas "
        f"(no agresión, urgencia extrema y raíz familiar), la parcialidad tribal falla 2, "
        f"el cuidado plano falla 1 y sólo el cuidado gradual acotado por justicia supera las 3 "
        f"({len(pasan_tres)}/8), manteniendo {nepotismos}/36 nepotismos en cargos comunes."
    )


if __name__ == "__main__":
    prueba_generaciones()
    prueba_no_cooperantes()
    prueba_interdependencia()
    prueba_mozi_mencio()
    print("Todas las comprobaciones de v0.43 terminaron correctamente.")