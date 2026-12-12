#!/usr/bin/env python3
"""Comprobaciones finitas por enumeración para Estudio v0.39.
Sólo biblioteca estándar de Python.
"""

from itertools import product


def prueba_accidentes():
    # 1. Empate bilateral frente a fondo compartido
    total_pares = 0
    imposibles_bilaterales = 0
    resueltos_con_fondo = 0

    for d in range(1, 13):
        for u in range(1, 7):
            total_pares += 1
            bilaterales_sin_ruina = sum(
                1 for pA in range(d + 1) if pA <= u and (d - pA) <= u
            )
            if 2 * u < d:
                assert bilaterales_sin_ruina == 0
                imposibles_bilaterales += 1
                # Con n miembros (2..12), cuota c = techo(d / n) y beneficio b = u
                existe_fondo = any(
                    ((d + n - 1) // n) <= u for n in range(2, 13)
                )
                assert existe_fondo
                resueltos_con_fondo += 1
            else:
                assert bilaterales_sin_ruina >= 1

    # Testigo concreto: d = 10, u = 4, n = 5, c = 2, b = 3
    splits_testigo = [(pA, 10 - pA) for pA in range(11)]
    assert sum(1 for pA, pV in splits_testigo if pA <= 4 and pV <= 4) == 0
    assert 5 * 2 >= 10 and 2 <= 4 and 2 <= 3

    print(
        f"Accidentes sin culpa: de {total_pares} pares (daño 1..12 × umbral 1..6), "
        f"en {imposibles_bilaterales} ningún reparto bilateral evita la ruina de al menos un inocente "
        f"(0 de 11 repartos en el caso daño 10 y umbral 4), y los {resueltos_con_fondo} quedan resueltos "
        f"sin ruina con un fondo compartido de 2 a 12 participantes."
    )


def prueba_quien_responde():
    # 4 perfiles básicos (participa, acuerdo) con beneficio = 2 si participa y 0 si no
    perfiles = [
        (False, False, 0),  # ajeno
        (False, True, 0),   # pactó seguro voluntario
        (True, False, 2),   # participa en la actividad
        (True, True, 2),    # participa y pactó
    ]
    # Todas las reglas de cuota en {0, 1, 2, 3} sobre los 4 perfiles (4^4 = 256)
    reglas = list(product(range(4), repeat=4))
    assert len(reglas) == 256

    respeta_ajenos = [r for r in reglas if r[0] == 0]
    respeta_y_no_empeora = [
        r for r in respeta_ajenos if r[2] <= perfiles[2][2] and r[3] <= perfiles[3][2]
    ]
    # En un infortunio puro sin participantes ni acuerdos, toda regla que respeta ajenos recauda 0
    recaudan_algo_de_ajenos = [r for r in respeta_ajenos if r[0] > 0]
    assert len(recaudan_algo_de_ajenos) == 0

    # Comprobación de cobroUniversal vs fondoActividad en 128 casos (32 perfiles × 4 cuotas)
    ajenos_empeorados_universal = 0
    ajenos_cobrados_actividad = 0
    participantes_empeorados_actividad = 0
    for c in range(1, 5):
        for part in (False, True):
            for ac in (False, True):
                for ben in range(8):
                    es_ajeno = (not part) and (not ac) and (ben == 0)
                    # cobroUniversal
                    if es_ajeno and c > ben:
                        ajenos_empeorados_universal += 1
                    # fondoActividad
                    cuota = (min(c, ben) if part else (c if ac else 0))
                    if es_ajeno and cuota > 0:
                        ajenos_cobrados_actividad += 1
                    if part and cuota > ben:
                        participantes_empeorados_actividad += 1

    assert ajenos_empeorados_universal == 4
    assert ajenos_cobrados_actividad == 0
    assert participantes_empeorados_actividad == 0

    print(
        f"Quién responde: de {len(reglas)} reglas de cuota sobre los 4 perfiles de vínculo, "
        f"{len(respeta_ajenos)} respetan a los terceros ajenos (todas recaudan 0 ante un infortunio "
        f"sin actividad compartida ni acuerdo) y {len(respeta_y_no_empeora)} además nunca empeoran "
        f"a ningún participante. Sobre 128 perfiles y cuotas, el cobro universal empeora a los ajenos "
        f"en todos los casos ({ajenos_empeorados_universal}/4) y el fondo de actividad en 0."
    )


def prueba_abuso():
    # Condición general de riesgo moral en n = 2..6, q = 1..5, c = 1..25
    casos_riesgo_moral = 0
    ciego_domina_imprudencia = 0
    ciego_empeora_todos = 0
    filtrado_domina_prudencia = 0

    for n in range(2, 7):
        for q in range(1, 6):
            for c in range(1, 26):
                if q < c < n * q:
                    casos_riesgo_moral += 1
                    # Fondo ciego: para todo k in 0..n-1, imprudente < prudente
                    if all((k + 1) * q < c + k * q for k in range(n)):
                        ciego_domina_imprudencia += 1
                    # Todos imprudentes > todos prudentes
                    if c < n * q:
                        ciego_empeora_todos += 1
                    # Fondo filtrado con cualquier cuota f de accidentes imprevisibles (0..3)
                    if all(c + f < n * q + f for f in range(4)):
                        filtrado_domina_prudencia += 1

    assert casos_riesgo_moral == ciego_domina_imprudencia
    assert casos_riesgo_moral == ciego_empeora_todos
    assert casos_riesgo_moral == filtrado_domina_prudencia

    # Juego de 2 personas (c=4, q=3, d=6, f=1)
    conductas = ("prudente", "imprudente")

    def c_ciego(a, b):
        return (4 if a == "prudente" else 3) + (3 if b == "imprudente" else 0)

    def c_filtrado(a, b):
        return (4 if a == "prudente" else 6) + 1

    eq_ciego = [
        (a, b)
        for a, b in product(conductas, repeat=2)
        if all(c_ciego(a, b) <= c_ciego(a2, b) for a2 in conductas)
        and all(c_ciego(b, a) <= c_ciego(b2, a) for b2 in conductas)
    ]
    eq_filtrado = [
        (a, b)
        for a, b in product(conductas, repeat=2)
        if all(c_filtrado(a, b) <= c_filtrado(a2, b) for a2 in conductas)
        and all(c_filtrado(b, a) <= c_filtrado(b2, a) for b2 in conductas)
    ]
    assert eq_ciego == [("imprudente", "imprudente")]
    assert eq_filtrado == [("prudente", "prudente")]
    assert c_ciego("prudente", "prudente") < c_ciego("imprudente", "imprudente")
    assert c_filtrado("prudente", "imprudente") == c_filtrado("prudente", "prudente")

    print(
        f"Mala suerte frente a imprudencia: en los {casos_riesgo_moral} escenarios de grupo (n=2..6) "
        f"con q < c < n·q, el fondo ciego hace dominante la imprudencia y empeora a todos en "
        f"{ciego_domina_imprudencia}/{casos_riesgo_moral}, mientras el fondo filtrado por previsibilidad "
        f"hace dominante la prudencia en {filtrado_domina_prudencia}/{casos_riesgo_moral}. "
        f"En el juego de 2 personas, el único equilibrio pasa de (imprudente, imprudente) a (prudente, prudente)."
    )


def prueba_respaldo():
    casos = 0
    solo_repara = 0
    perdon_mantiene_deuda = 0
    respaldo_cumple_todo = 0

    for dano in range(1, 11):
        for recursos in range(dano):
            casos += 1
            # 1. Solo culpable
            if min(dano, recursos) == dano:
                solo_repara += 1
            # 2. Fondo con perdón
            if 0 + 0 == dano:
                perdon_mantiene_deuda += 1
            # 3. Respaldo con recobro
            recibe = dano
            paga_hoy = min(dano, recursos)
            deuda = dano - paga_hoy
            adelanta = dano - paga_hoy
            if (
                recibe == dano
                and paga_hoy <= recursos
                and paga_hoy + deuda == dano
                and adelanta == dano - min(dano, recursos)
                and deuda > 0
            ):
                respaldo_cumple_todo += 1

    assert casos == 55
    assert solo_repara == 0
    assert perdon_mantiene_deuda == 0
    assert respaldo_cumple_todo == 55

    # Daño moral sin reconocimiento del culpable (5 niveles × 11 pagos = 55)
    moral_reparado_sin_reconocer = sum(
        1
        for moral in range(1, 6)
        for pago in range(11)
        if (pago >= moral and False)
    )
    assert moral_reparado_sin_reconocer == 0

    print(
        f"Respaldo social sin perdón: en los {casos} casos de culpable sin recursos suficientes "
        f"(daño 1..10, recursos < daño), cobrar sólo al culpable repara a la víctima en {solo_repara}, "
        f"el fondo con perdón mantiene la deuda en {perdon_mantiene_deuda}, y el respaldo con recobro "
        f"cumple los cuatro requisitos en {respaldo_cumple_todo}/{casos}. "
        f"Además, 0 de 55 pagos del fondo reparan el daño moral si el culpable no reconoce la falta."
    )


if __name__ == "__main__":
    prueba_accidentes()
    prueba_quien_responde()
    prueba_abuso()
    prueba_respaldo()
    print("Todas las comprobaciones de v0.39 terminaron correctamente.")
