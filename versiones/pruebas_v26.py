"""Estudio v0.26 · Comprobaciones finitas independientes. Sólo biblioteca estándar.

Se cuentan casos posibles en los que una afirmación H es verdadera o falsa. Cada caso tiene un
origen y quien juzga tiene o no la intuición. Todo se calcula por enumeración, con fracciones
exactas, no con las definiciones ni las pruebas de Estudio_v26.
"""
from fractions import Fraction
from itertools import product


def miles(n):
    return f'{n:,}'.replace(',', '.')


def frec(casos, h, intuye):
    """Fracción de los casos con H = h en que se tiene la intuición."""
    sel = [c for c in casos if c[0] == h]
    return Fraction(sum(map(intuye, sel)), len(sel))


def origen():
    O = range(3)
    poblaciones = independientes = indicios = tercera = 0
    for cuentas in product(range(3), repeat=6):
        casos = [(h, o) for (h, o), k in zip(product((True, False), O), cuentas) for _ in range(k)]
        if not any(c[0] for c in casos) or all(c[0] for c in casos):
            continue
        poblaciones += 1
        p = {(h, o): frec(casos, h, lambda c, o=o: c[1] == o) for h in (True, False) for o in O}
        indep = all(p[True, o] == p[False, o] for o in O)
        independientes += indep
        for f in product((False, True), repeat=3):
            sube = frec(casos, True, lambda c: f[c[1]]) - frec(casos, False, lambda c: f[c[1]])
            if indep:
                assert sube == 0
            if sube > 0:
                indicios += 1
                assert any(f[o] and p[True, o] > p[False, o] for o in O)
        if indep:
            for g in product((False, True), repeat=6):
                regla = dict(zip(product((True, False), O), g))
                tercera += frec(casos, True, lambda c: regla[c]) > frec(casos, False, lambda c: regla[c])
    print(f'Origen: de {poblaciones} poblaciones con 3 orígenes, en {independientes} el origen no '
          'sigue a la verdad, y ninguna intuición que salga sólo del origen es allí indicio. En '
          f'{miles(indicios)} pares de población y regla la intuición es indicio, y siempre hay un '
          f'origen que la produce y es más frecuente donde H es verdadera. Con reglas que miran la '
          f'verdad, {miles(tercera)} pares son indicio aunque el origen no la siga.')


def acuerdo():
    casos = refuerza = 0
    for tH, tN in product(range(1, 4), repeat=2):
        for cH, cN in product(range(tH + 1), range(tN + 1)):
            pobH = [True] * cH + [False] * (tH - cH)
            pobN = [True] * cN + [False] * (tN - cN)
            uno = (Fraction(cH, tH), Fraction(cN, tN))
            for k in range(1, 4):
                todosH = Fraction(sum(all(t) for t in product(pobH, repeat=k)), tH ** k)
                todosN = Fraction(sum(all(t) for t in product(pobN, repeat=k)), tN ** k)
                assert (todosH, todosN) == (uno[0] ** k, uno[1] ** k)
                assert (todosH > todosN) == (uno[0] > uno[1]) and (todosH == todosN) == (uno[0] == uno[1])
                copiasH = Fraction(sum(all([x] * k) for x in pobH), tH)
                copiasN = Fraction(sum(all([x] * k) for x in pobN), tN)
                assert (copiasH, copiasN) == uno
                if k == 3 and 0 < uno[1] < uno[0]:
                    refuerza += todosH / todosN > uno[0] / uno[1]
                casos += 1
    print(f'Acuerdo: en {casos} casos con hasta 3 personas, el acuerdo de personas independientes '
          'tiene las frecuencias de una elevadas al número de personas, y es indicio si y sólo si '
          'lo es la intuición de una. Si todas copian un mismo origen, coincidir no añade nada. '
          f'Con 3 personas, el acuerdo refuerza el indicio en los {refuerza} casos en que una sola '
          'era indicio sin ser segura. Ejemplo: 2/3 frente a 1/3 da un cociente de 2; tres '
          'personas independientes que coinciden dan 8/27 frente a 1/27, un cociente de 8.')


def imponerse():
    tipos = list(product((True, False), repeat=3))  # (H, origen, deseo)
    poblaciones = contra = 0
    for elegidos in product((0, 1), repeat=len(tipos)):
        casos = [t for t, e in zip(tipos, elegidos) if e]
        if not any(c[0] for c in casos) or all(c[0] for c in casos):
            continue
        poblaciones += 1
        intuye = lambda c: c[1]
        par = any(x[2] == y[2] and intuye(x) != intuye(y) for x in casos for y in casos)
        funcion = any(all(intuye(c) == f[c[2]] for c in casos)
                      for f in ({True: u, False: v} for u, v in product((False, True), repeat=2)))
        assert not (par and funcion)
        indep = all(frec(casos, True, lambda c, o=o: c[1] == o) == frec(casos, False, lambda c, o=o: c[1] == o)
                    for o in (True, False))
        if indep:
            assert frec(casos, True, intuye) == frec(casos, False, intuye)
            contra += par and any(intuye(c) and c[2] for c in casos)
    print(f'Lo que se impone: de {poblaciones} poblaciones, en {contra} la intuición va contra el '
          'deseo y no es función de él, sale sólo de un origen que no sigue a la verdad y no es '
          'indicio. Una pareja de casos con el mismo deseo e intuición distinta nunca deja que la '
          'intuición sea función del deseo.')


def relato():
    casos = debil = 0
    K = 3
    for a, a2, b, b2 in product(range(4), repeat=4):
        if a + a2 == 0 or b + b2 == 0:
            continue
        eH, eN = Fraction(a, a + a2), Fraction(b, b + b2)
        for r1, r0 in product(range(K + 1), repeat=2):
            rH = Fraction(a * r1 + a2 * r0, (a + a2) * K)
            rN = Fraction(b * r1 + b2 * r0, (b + b2) * K)
            if r1 == r0 or eH == eN:
                assert rH == rN
            if r0 < r1:
                assert (rH > rN) == (eH > eN)
            if eH >= eN and rN > 0 and eN > 0:
                assert rH / rN <= eH / eN
                debil += rH / rN < eH / eN
            casos += 1
    print(f'Relato: en {miles(casos)} casos, un relato que se haría igual sin la experiencia no es '
          'indicio, y si la experiencia no lo es, el relato tampoco. Si se cuenta más con la '
          'experiencia, el relato es indicio si y sólo si ella lo es, y su cociente nunca supera '
          f'el de la experiencia; es menor en {miles(debil)} casos.')


if __name__ == '__main__':
    origen()
    acuerdo()
    imponerse()
    relato()
    print('Todas las comprobaciones de v0.26 terminaron correctamente.')
