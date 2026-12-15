#!/usr/bin/env python3
"""Finite checks for Study v0.62: a definition of a just society, its rivals on the
same cases, the minimum of opportunities, the threshold of what is obligatory, respect
between societies, and the model society of v0.42.
Written from the prose of the study, not from the Lean files.
Uses only the Python standard library.
"""

import re
from dataclasses import dataclass, replace
from itertools import product
from pathlib import Path

HERE = Path(__file__).resolve().parent
LEAN = HERE.parent / "lean" / "Estudio_v62"
STUDY = HERE / "study_v62.md"
ANA, BRUNO = 0, 1
PEOPLE = (ANA, BRUNO)


@dataclass(frozen=True)
class Burden:
    """A burden laid on someone, and the facts behind it."""
    informed: bool = False
    could_refuse: bool = False
    accepted: bool = False
    competent: bool = False
    respects_others: bool = False
    stops_harm: bool = False      # a harm that this same person causes or threatens
    repairs: bool = False         # a harm that this person, or the activity they share, caused
    cares: bool = False           # for someone who cannot decide, in their own interest
    within_limits: bool = False
    common: bool = False          # a common contribution
    cost: int = 0
    leaves_vital: bool = False
    by_force: bool = True
    author_would_accept: bool = False


@dataclass(frozen=True)
class Harm:
    size: int
    received: int
    fault: bool
    acknowledged: bool
    irreparable: bool = False


@dataclass(frozen=True)
class Society:
    members: tuple = PEOPLE
    threshold: int = 0
    imposed: tuple = ()           # pairs (person, burden), inside or outside
    let_off: tuple = ()           # pairs (person, burden) it should impose by its own rule and does not
    harms: tuple = ()
    vital: int = 1
    options: tuple = ((1, 1), (1, 1))
    can_use: tuple = (True, True)
    has_means: bool = True
    good: tuple = (0, 0)


def agreed(b):
    return all((b.informed, b.could_refuse, b.accepted, b.competent))


def reasons(b, care, threshold, inside):
    """The valid reasons that a burden has."""
    found = set()
    if agreed(b) and b.respects_others:
        found.add("accepted")
    if b.within_limits:
        if b.stops_harm:
            found.add("stops a harm")
        if b.repairs:
            found.add("repairs")
        if care and b.cares:
            found.add("cares")
    if inside and b.common and b.leaves_vital and not b.cost > threshold:
        found.add("common contribution")
    return found


def can_say_no(options, vital):
    """Whatever is turned down, another option is left that pays for what is vital."""
    real = {i for i, left in enumerate(options) if left >= vital}
    return all(real - {turned_down} for turned_down in range(len(options) + 1))


def points(s, care=False):
    """Which of the four points a society meets."""
    valid = [(x in s.members, bool(reasons(b, care, s.threshold, x in s.members))) for x, b in s.imposed]
    same_rule = not {b for _, b in s.imposed} & {b for _, b in s.let_off}
    repaired = all((h.irreparable or h.received >= h.size) and (h.acknowledged or not h.fault) for h in s.harms)
    minimum = not s.has_means or all(can_say_no(s.options[x], s.vital) for x in s.members if s.can_use[x])
    return (same_rule and all(ok for inside, ok in valid if inside), repaired, minimum,
            all(ok for inside, ok in valid if not inside))


def just(s, care=False):
    return all(points(s, care))


STOP = Burden(stops_harm=True, within_limits=True, author_would_accept=True)
REPAIR = Burden(repairs=True, within_limits=True, author_would_accept=True)
CARE = Burden(cares=True, within_limits=True, author_would_accept=True)
CORNERED = Burden(informed=True, accepted=True, competent=True, respects_others=True, by_force=False)


def fee(cost, leaves_vital=True):
    return Burden(common=True, cost=cost, leaves_vital=leaves_vital, author_would_accept=True)


def both(b):
    return ((ANA, b), (BRUNO, b))


def check_definition():
    assert not can_say_no((1,), 1) and can_say_no((1, 1), 1) and not can_say_no((1, 0), 1) and not can_say_no((), 1)
    lists = [o for n in range(4) for o in product(range(3), repeat=n)]
    for options in lists:
        assert can_say_no(options, 1) == (sum(left >= 1 for left in options) >= 2)
    assert just(Society()) and just(Society(members=(), options=((), ())))
    assert reasons(replace(STOP, common=True, cost=9), False, 0, True) == {"stops a harm"}
    free = replace(CORNERED, could_refuse=True)
    assert reasons(free, False, 0, True) == {"accepted"}
    for fact in ("informed", "could_refuse", "accepted", "competent", "respects_others"):
        assert not reasons(replace(free, **{fact: False}), False, 0, True)
    assert not any(reasons(replace(b, within_limits=False), True, 9, True) for b in (STOP, REPAIR, CARE))
    assert just(Society(harms=(Harm(2, 0, True, True, True),)))            # beyond repair, but acknowledged
    assert not just(Society(harms=(Harm(2, 2, True, False),)))             # paid, but not acknowledged
    failing = [Society(imposed=((BRUNO, Burden()),)),
               Society(harms=(Harm(2, 1, False, False),)),
               Society(options=((1, 1), (1,))),
               Society(members=(ANA,), imposed=((BRUNO, Burden()),))]
    for i, s in enumerate(failing):
        assert points(s) == points(s, True) == tuple(j != i for j in range(4))
    assert just(Society(members=(ANA,), threshold=1, imposed=((ANA, fee(1)), (BRUNO, STOP)),
                        harms=(Harm(2, 2, True, True),)))
    swapped = 0
    kinds = (Burden(), STOP, fee(1))
    for members, who, b, let, opts in product(((), (ANA,), (BRUNO,), PEOPLE), PEOPLE, kinds, (None,) + kinds,
                                              product(((1,), (1, 1)), repeat=2)):
        s = Society(members=members, threshold=1, imposed=((who, b),),
                    let_off=((1 - who, let),) if let else (), options=opts)
        t = replace(s, members=tuple(1 - m for m in members), imposed=((1 - who, b),),
                    let_off=((who, let),) if let else (), options=opts[::-1])
        assert just(s) == just(t)
        swapped += 1
    print(f"Definition: {len(lists)} lists of options, 4 points each failing alone, "
          f"{swapped} societies with the names swapped.")


# Each case: name, the society, and the good of each person in the alternative.
CASES = (
    ("1", Society(imposed=((BRUNO, STOP),), good=(3, 1)), (0, 3)),
    ("2", Society(imposed=((BRUNO, Burden(by_force=False)),), good=(3, 1)), (1, 4)),
    ("3", Society(good=(4, 1)), (2, 2)),
    ("4", Society(imposed=((BRUNO, Burden()),), good=(9, 0)), (4, 4)),
    ("5", Society(imposed=both(REPAIR), harms=(Harm(10, 10, False, False),), good=(3, 3)), (5, 0)),
    ("6", Society(threshold=1, imposed=((BRUNO, fee(1)),), let_off=((ANA, fee(1)),), good=(4, 2)), (3, 3)),
    ("7", Society(imposed=both(STOP), good=(2, 2)), (0, 0)),
    ("8", Society(imposed=((BRUNO, CORNERED),), options=((1, 1), (1, 0)), good=(5, 1)), (3, 3)),
    ("9", Society(imposed=((BRUNO, Burden()),), good=(4, 1)), (3, 3)),
    ("10", Society(has_means=False, options=((0,), (0,)), good=(1, 1)), (1, 1)),
    ("11a", Society(good=(3, 3)), (3, 3)),
    ("11b", Society(threshold=2, imposed=both(fee(2)), good=(3, 3)), (3, 3)),
    ("12", Society(imposed=((BRUNO, CARE),), can_use=(True, False), options=((1, 1), ()), good=(3, 3)), (3, 1)),
    ("13a", Society(can_use=(True, False), options=((1, 1), ()), good=(5, 0)), (4, 1)),
    ("13b", Society(threshold=1, imposed=((ANA, fee(1)),), can_use=(True, False), options=((1, 1), ()),
                    good=(4, 1)), (5, 0)),
    ("14", Society(imposed=((BRUNO, Burden(author_would_accept=True)),), good=(3, 0)), (3, 3)),
    ("15", Society(members=(ANA,), threshold=2, imposed=((BRUNO, fee(1)),), good=(3, 3)), (3, 1)),
    ("16", Society(members=(ANA,), imposed=((BRUNO, STOP),), good=(3, 1)), (0, 3)),
)

# Greatest sum, worst-off, no force, no force completed, swapped places, ours, ours with care.
EXPECTED = """1 Y Y n Y Y Y Y
2 n Y Y Y n n n
3 Y n Y Y Y Y Y
4 Y n n n n n n
5 Y Y n Y Y Y Y
6 Y n n n Y n n
7 Y Y n Y Y Y Y
8 Y n Y Y n n n
9 n n n n n n n
10 Y Y Y Y Y Y Y
11a Y Y Y Y Y Y Y
11b Y Y n n Y Y Y
12 Y Y n n Y n Y
13a Y n Y Y Y Y Y
13b Y Y n n Y Y Y
14 n n n n Y n n
15 Y Y n n Y n n
16 Y Y n Y Y Y Y"""


def verdicts(s, other):
    forced = [b for _, b in s.imposed if b.by_force]
    return (sum(s.good) >= sum(other),
            min(s.good) >= min(other),
            all(agreed(b) for b in forced),
            all(reasons(b, False, 0, False) for b in forced) and points(s)[1],
            all(b.author_would_accept for _, b in s.imposed),
            just(s), just(s, True))


def check_cases():
    table = {name: verdicts(s, other) for name, s, other in CASES}
    expected = {row.split()[0]: tuple(c == "Y" for c in row.split()[1:]) for row in EXPECTED.splitlines()}
    assert list(table) == list(expected)
    for name in table:
        assert table[name] == expected[name], (name, table[name])
    cells = sum(map(len, table.values()))
    print(f"Cases: {len(table)} rows, {cells // len(table)} definitions, {cells} verdicts.")
    return table


def check_lean_table(table):
    """The table that Lean proves is the one computed here."""
    source = (LEAN / "RivalDefinitions.lean").read_text(encoding="utf-8")
    body = source.split("def tabla", 1)[1].split("\n\n", 1)[0]
    rows = [tuple(c == "J" for c in r.split(", ")) for r in re.findall(r"\[([JI](?:, [JI]){6})\]", body)]
    assert rows == list(table.values())
    print(f"Lean table: {len(rows)} rows equal to the computed ones.")


def check_study_table(table):
    """The table printed in the study is the one computed here."""
    text = STUDY.read_text(encoding="utf-8")
    rows = dict(re.findall(r"^\| (\d+[ab]?)\. [^|]*\|((?: (?:just|unjust) \|){7})", text, re.M))
    assert list(rows) == list(table)
    for name, cells in rows.items():
        assert tuple(c.strip() == "just" for c in cells.split("|")[:-1]) == table[name], name
    print(f"Study table: {len(rows)} rows equal to the computed ones.")


def check_opportunities():
    """Being able to refuse an agreement needs a real alternative, and that is not all of point 3."""
    lists = [o for n in range(4) for o in product(range(3), repeat=n)]
    agreement = replace(CORNERED, could_refuse=True)
    bound = new_premise = unequal = 0
    for mine, yours, b in product(lists, lists, (None, agreement, CORNERED, STOP)):
        s = Society(imposed=((BRUNO, b),) if b else (), options=(mine, yours))
        linked = all(can_say_no(s.options[x], s.vital) for x, c in s.imposed if c.could_refuse)
        first, _, third, _ = points(s)
        if first and linked and b in (agreement, CORNERED):
            assert can_say_no(yours, 1)
            bound += 1
        new_premise += first and linked and not third
        unequal += third and mine != yours
    assert bound and new_premise and unequal
    print(f"Opportunities: {bound} agreements, all with a real alternative; {new_premise} societies meet point 1 "
          f"and not point 3; {unequal} meet point 3 with unequal opportunities.")


def check_threshold_and_respect():
    raised = abroad = 0
    for u, v, cost, vital, inside, b in product(range(4), range(4), range(4), (True, False), (True, False),
                                                (None, STOP, Burden())):
        b = b or fee(cost, vital)
        s = Society(members=PEOPLE if inside else (ANA,), threshold=u, imposed=((BRUNO, b),))
        t = replace(s, threshold=v)
        if u <= v and just(s):
            assert just(t)
            raised += 1
        if not inside:
            assert just(s) == just(t) == (b == STOP)    # nobody's threshold counts abroad
            abroad += 1
        if b == STOP:
            assert just(s)                              # whoever harms others may be stopped
        elif b.common:
            assert just(s) == (inside and vital and cost <= u)
        else:
            assert not just(s)
    for u in range(4):
        assert just(Society(threshold=u, imposed=both(fee(u))))
    inward = Society(members=(ANA,), threshold=1, imposed=((BRUNO, fee(1)),))
    assert points(inward) == (True, True, True, False)
    def licences(allows):
        return [allows(u, v) + allows(v, u) for u in range(4) for v in range(u + 1, 4)]
    less, different = licences(lambda u, v: v < u), licences(lambda u, v: u != v)
    assert set(less) == {1} and set(different) == {2}   # «it asks for less»: one way; «it is different»: both
    print(f"Threshold: {raised} just societies stay just with a higher one; {abroad} burdens abroad ignore it; "
          f"{len(different)} pairs of different thresholds, with one licence each or two.")


def fund_charge(quota, takes_part, agreed_to, benefit):
    """The shared fund of v0.39: whoever takes part pays at most what they gain; outsiders pay nothing."""
    if takes_part:
        return min(quota, benefit)
    return quota if agreed_to else 0


def check_model_society():
    lists = [o for n in range(4) for o in product(range(2), repeat=n)]
    societies = fair = 0
    for quota, benefit, options in product(range(6), range(6), lists):
        mine, yours = fund_charge(quota, True, False, benefit), fund_charge(quota, False, False, 0)
        imposed = []
        if mine:
            imposed.append((ANA, Burden(repairs=True, within_limits=mine <= benefit)))
        if yours:
            imposed.append((BRUNO, Burden()))
        settlement = Harm(10, 4 + (10 - 4), True, True)
        s = Society(members=(ANA,), imposed=tuple(imposed), harms=(settlement,), options=(options, ()))
        one, two, three, four = points(s)
        assert one and two and four and three == can_say_no(options, 1) == just(s)
        societies += 1
        fair += three
    assert 0 < fair < societies
    print(f"Fund and settlement of v0.39: {societies} combinations of quota, benefit and options meet "
          f"points 1, 2 and 4; {fair} also meet point 3.")


if __name__ == "__main__":
    check_definition()
    table = check_cases()
    check_opportunities()
    check_threshold_and_respect()
    check_model_society()
    check_lean_table(table)
    check_study_table(table)
