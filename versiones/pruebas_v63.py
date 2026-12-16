#!/usr/bin/env python3
"""Finite checks for Study v0.63: the Turing test and consciousness. Whether passing or
failing proves anything, when passing is a clue, and what the test changes in the care owed.
Written from the prose of the study, not from the Lean files.
Uses only the Python standard library.
"""

import re
from fractions import Fraction
from itertools import product
from pathlib import Path

STUDY = Path(__file__).resolve().parent / "study_v63.md"
BOOLS = (False, True)


def proof():
    """Worlds: what is seen (one of three looks, each with its test result) and whether the being feels."""
    models = symmetric = 0
    kinds = set()
    for size in range(1, 5):
        for result in product(BOOLS, repeat=3):
            for worlds in product(product(range(3), BOOLS), repeat=size):
                models += 1
                passers = [feels for look, feels in worlds if result[look]]
                failers = [feels for look, feels in worlds if not result[look]]
                proves, rules_out = all(passers), not any(failers)
                # «Whoever passes feels» and «whoever feels passes», read off the worlds.
                assert proves == (not any(result[look] and not feels for look, feels in worlds))
                assert rules_out == all(result[look] for look, feels in worlds if feels)
                if passers and failers:
                    kinds.add((proves, rules_out))
                if all((look, not feels) in worlds for look, feels in worlds):
                    symmetric += 1
                    assert not (passers and proves) and not (failers and rules_out)
    assert kinds == set(product(BOOLS, repeat=2))
    print(f"Proof: {models} models; passing and failing prove or not in the 4 combinations; "
          f"in the {symmetric} symmetric ones, neither proves anything.")


def moves(sp, sf, np, nf):
    """How passing and failing move the share of those who feel: -1, 0 or 1 each."""
    total = sp + sf + np + nf
    def sign(feel, shown):
        if not shown:
            return 0
        diff = Fraction(feel, shown) - Fraction(sp + sf, total)
        return (diff > 0) - (diff < 0)
    return sign(sp, sp + np), sign(sf, sf + nf)


def clue():
    groups = opposite = 0
    for g in product(range(7), repeat=4):
        groups += 1
        up, down = moves(*g)
        assert up == -down
        opposite += up != 0
        sp, sf, np, nf = g
        if sp + np == 0 or sf + nf == 0:
            assert (up, down) == (0, 0)
    mixes = {1: 0, 0: 0, -1: 0}
    own_speech = 0
    for a, b, x, y, u, v in product(range(6), repeat=6):
        # Machines: those that feel and those that do not pass at the same rate.
        if x + y and u + v and Fraction(x, x + y) != Fraction(u, u + v):
            # Without that premise, comparing people with machines is no longer enough.
            if a + b:
                gap = Fraction(a, a + b) - Fraction(u, u + v)
                own_speech += moves(a + x, b + y, u, v)[0] != (gap > 0) - (gap < 0)
            continue
        assert moves(a, b, 0, 0) == moves(x, y, u, v) == (0, 0)
        together = moves(a + x, b + y, u, v)[0]
        if a + b and u + v:
            gap = Fraction(a, a + b) - Fraction(u, u + v)
            assert together == (gap > 0) - (gap < 0)
        else:
            assert together == 0
        mixes[together] += 1
    assert all(mixes.values()) and own_speech
    assert [moves(*g)[0] for g in ((9, 1, 2, 8), (8, 2, 8, 2), (6, 4, 8, 2))] == [1, 0, -1]
    # Jones and Bergen (2025): GPT-4.5 with a persona was taken for the person 73 times in 100,
    # and so the person 27. «Feels» stands here for «is the person».
    assert moves(27, 73, 73, 27)[0] == -1 and moves(44, 56, 56, 44)[0] == -1
    assert moves(77, 23, 23, 77)[0] == 1
    print(f"Clue: {groups} groups, {opposite} where passing and failing move the share, always in opposite "
          f"directions; {sum(mixes.values())} mixtures of people and imitators: passing counts in favour in "
          f"{mixes[1]}, against in {mixes[-1]}, says nothing in {mixes[0]}. If passing depends on feeling, "
          f"comparing the two rates fails in {own_speech} mixtures.")


def level(signs, complex_enough):
    """Signs are pairs (present, imitated). Doubt, intermediate or high, or ruled out."""
    reliable = sum(present and not imitated for present, imitated in signs)
    return ("high" if reliable > 1 else "intermediate" if reliable else
            "doubt" if complex_enough else "ruled out")


def care():
    order = ["ruled out", "doubt", "intermediate", "high"]
    pairs = list(product(BOOLS, repeat=2))
    profiles = raised = 0
    for others in product(pairs, repeat=4):      # body, conduct and two internal signs
        for enough in BOOLS:
            profiles += 1
            silent = level([(False, False), *others], enough)
            copied = level([(True, True), *others], enough)
            own = level([(True, False), *others], enough)
            assert copied == silent
            assert order.index(own) >= order.index(silent)
            if any(p and not i for p, i in others):
                assert silent in ("intermediate", "high")
            else:
                assert own == "intermediate"
            raised += own != silent
    none = [(False, False)] * 4
    assert level([(True, True), *none], True) == level([(False, False), *none], True) == "doubt"
    # Two reliable signs, body and conduct, are enough for the highest level without speech.
    assert level([(False, False), (True, False), (True, False), *none[2:]], True) == "high"
    print(f"Care: {profiles} profiles; imitated speech never changes the level, and speech of one's own "
          f"raises it in {raised}.")


# Says it feels, human body, cortex, nervous system, flexible conduct, imitated (v0.18).
CASES = {
    "Adult who speaks": (1, 1, 1, 1, 1, 0), "Baby": (0, 1, 1, 1, 1, 0),
    "Patient who responds to nothing": (0, 1, 1, 1, 0, 0), "Dog": (0, 0, 1, 1, 1, 0),
    "Octopus": (0, 0, 0, 1, 1, 0), "Robot that learns by itself to avoid damage": (0, 0, 0, 0, 1, 0),
    "Program that learned to talk from texts written by people": (1, 0, 0, 0, 0, 1),
}


def cases():
    rows = {}
    for name, (says, body, cortex, nerves, conduct, imitated) in CASES.items():
        protected = bool(body or cortex or nerves or (not imitated and (says or conduct)))
        rows[name] = (bool(says), protected)     # whoever can converse is taken to pass
    assert [n for n, (p, c) in rows.items() if p and not c] == [list(CASES)[-1]]
    left_out = [n for n, (p, c) in rows.items() if c and not p]
    assert left_out == list(CASES)[1:6]
    table = {m[0].strip(): (m[1] == "✓", m[2] == "✓")
             for m in re.findall(r"^\| ([^|]+) \| ([✓·]) \| ([✓·]) \|", STUDY.read_text("utf-8"), re.M)}
    assert table == rows, "the table of the study differs"
    print(f"Cases: {len(rows)} rows equal to the table of the study; a rule that protects only those who pass "
          f"leaves out {len(left_out)}.")


if __name__ == "__main__":
    proof()
    clue()
    care()
    cases()
