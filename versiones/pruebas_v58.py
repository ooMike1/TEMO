#!/usr/bin/env python3
"""Finite exhaustive checks by enumeration for Study v0.58.
Uses only the Python standard library.
"""

import re
from fractions import Fraction
from itertools import chain, combinations_with_replacement, product
from pathlib import Path


def pays(case, power):
    """Harming pays: the gain is not below everything that would be lost."""
    gain, *restraint = case
    return gain >= sum(restraint) + power


def least_power(society):
    """Smallest power with which harming pays nobody, found by trying them in order."""
    return next(s for s in range(99) if not any(pays(case, s) for case in society))


def societies(cases, size):
    return chain.from_iterable(combinations_with_replacement(cases, n) for n in range(size + 1))


def check_gap_and_needed_power():
    cases = list(product(range(5), range(3), range(2), range(2)))  # gain, morality, exclusion, defense
    need = {(case,): least_power((case,)) for case in cases}
    checked = no_power = tolerated = copies = 0
    for society in societies(cases, 3):
        needed = least_power(society)
        assert needed == max((max(0, c[0] + 1 - sum(c[1:])) for c in society), default=0)
        assert needed == max((need[(c,)] for c in society), default=0)
        uncovered = [sum(pays(c, s) for c in society) for s in range(6)]
        assert uncovered == sorted(uncovered, reverse=True)
        assert (uncovered[0] > 0) == (needed > 0)
        for d in range(4):
            reinforced = [(g, m + d, e, v) for g, m, e, v in society]
            assert least_power(reinforced) == max(0, needed - d)
        checked += 1
        no_power += needed == 0
        tolerated += uncovered[0] > 0
        if len(society) == 2:
            for k, t in product(range(1, 5), range(3)):
                larger = society * k
                cases_open = sum(pays(c, 0) for c in larger)
                assert least_power(larger) == needed
                assert (cases_open > k * t) == (uncovered[0] > t)
                assert not needed or k <= t or cases_open > t
                copies += 1

    print(
        f"Gap and needed power: {checked} societies of up to three cases; {no_power} need no power and "
        f"{tolerated} need it or not according to the number of uncovered cases they accept; "
        f"each unit of restraint saves one unit of power in every one; {copies} enlarged societies need the "
        f"same power, and the same answer when tolerance is a share."
    )


def check_reputation_and_scale():
    # 1. Average loss over every sequence of later partners, for small groups
    averages = 0
    for n, N in product(range(4), range(1, 5)):
        for r in range(1, 6):
            refused = [sum(p < r for p in partners) for partners in product(range(N), repeat=n)]
            assert Fraction(sum(refused), len(refused)) == Fraction(n * min(r, N), N)
            averages += len(refused)

    # 2. Fixed reach: enough exactly below one size. Proportional reach: enough at every size
    settings = with_ceiling = proportional = 0
    for g, b, n, r in product(range(1, 7), range(1, 5), range(5), range(1, 6)):
        enough = [Fraction(b * n * min(r, N), N) > g for N in range(1, b * n * r + 3)]
        assert enough == sorted(enough, reverse=True) and not enough[-1]
        assert all(enough[N - 1] == (g < b * n) for N in range(1, min(r, len(enough)) + 1))
        assert n or not any(enough)
        settings += 1
        with_ceiling += any(enough)
    for g, b, n, c, N in product(range(1, 5), range(1, 4), range(5), range(1, 5), range(1, 61)):
        if g * c < b * n:
            assert Fraction(b * n * -(-N // c), N) > g
            proportional += 1

    # 3. Nested groups: names to know at each level, and levels needed
    levels = next(h for h in range(99) if 10**h >= 10_000_000_000)
    assert levels == 10

    print(
        f"Reputation and scale: {averages} sequences of partners average to the formula; {settings} settings with "
        f"a fixed reach, {with_ceiling} of them enough up to an exact size and the rest at none; {proportional} "
        f"cases with news reaching one in c are enough at every size; ten names at each of {levels} levels "
        f"reach {10**levels} people."
    )


def stable_profiles(n, pay):
    """Every contribution profile in which nobody gains by changing alone."""
    found = []
    for profile in product((0, 1), repeat=n):
        total = sum(profile)
        if all(pay(x, total) >= pay(1 - x, total + 1 - 2 * x) for x in profile):
            found.append(total)
    return found


def check_voluntary_public_goods():
    proportional = better_together = threshold = two_outcomes = 0
    pledges = provided = turned = free_riders = ties = 0

    def every_pledge(n, c, worth, k):
        """Pledges with minimum k, with bonuses 1-3, for a good worth worth(x) with x contributions."""
        nonlocal pledges, provided, free_riders, ties
        gain = worth(k) - c
        for bonus in range(1, 4):

            def pledge(x, total):
                return worth(total) - c * x if total >= k else bonus * x

            expected = {k} if gain > 0 else {k - 1} if gain < 0 else {k - 1, k}
            assert set(stable_profiles(n, pledge)) == expected
            assert gain <= 0 or k == n or pledge(1, k) < pledge(0, k)
            pledges += gain != 0
            ties += gain == 0
            provided += gain > 0
            free_riders += gain > 0 and k < n

    for n, m, c in product(range(1, 7), range(5), range(1, 7)):
        if m < c:
            assert stable_profiles(n, lambda x, total: m * total - c * x) == [0]
            proportional += 1
            better_together += c < m * n
            before = provided
            for k in range(1, n + 1):
                every_pledge(n, c, lambda total: m * total, k)
            assert (provided > before) == (c < m * n)
            turned += provided > before

    for n, v, c in product(range(1, 7), range(1, 6), range(1, 6)):
        for k in range(1, n + 1):
            if v != c:
                plain = set(stable_profiles(n, lambda x, total: v * (total >= k) - c * x))
                assert plain == ({k} | ({0} if k >= 2 else set()) if c < v else {0})
                threshold += 1
                two_outcomes += len(plain) == 2
            every_pledge(n, c, lambda total: v * (total >= k), k)

    print(
        f"Voluntary public goods: without an agreement, nobody contributing is the only stable profile in all "
        f"{proportional} proportional goods ({better_together} in which all would gain by contributing, and a pledge "
        f"provides the good in those {turned} and in no other), and {two_outcomes} of {threshold} threshold goods "
        f"have two stable outcomes; {pledges} pledges have one outcome each: {provided} provide the good without "
        f"paying any bonus ({free_riders} with someone who benefits without paying), and {pledges - provided} do "
        f"not provide it and pay the bonus to whoever signed; in {ties} ties both outcomes are stable."
    )


def check_judges_without_state():
    # 1. Retaliation with every perception that adds 1-3 units depending on the size of the blow
    def blows(feel, h, turns):
        blow = feel(feel(h)) - h
        for _ in range(turns):
            yield blow
            blow = feel(blow)

    exchanges = ended = 0
    for extra in product(range(1, 4), repeat=5):
        feel = lambda x: x + extra[min(x, 4)]
        for h in range(1, 5):
            seen = list(blows(feel, h, 12))
            assert all(a < b for a, b in zip(seen, seen[1:])) and all(x >= t + 2 for t, x in enumerate(seen))
            for tolerance in range(13):
                assert any(x <= tolerance for x in seen) == (seen[0] <= tolerance)
                exchanges += 1
                ended += seen[0] <= tolerance
    assert all(not any(blows(lambda x: x, h, 12)) for h in range(20))

    # 2. Networks: every strength tried for every triple of gains
    gains, strengths = range(-4, 5), range(-6, 7)
    triples = always_closes = open_peace = self_enforcing = 0
    for ignore, undercut, enter in product(gains, repeat=3):
        peace = {f for f in strengths if f > ignore}
        closed = {f for f in strengths if f > undercut and f > enter}
        triples += 1
        assert (peace <= closed) == (undercut <= ignore and enter <= ignore)
        always_closes += peace <= closed
        free = {f for f in peace - closed if f >= 0}
        assert bool(free) == any(ignore < x and x >= 0 for x in (undercut, enter))
        open_peace += bool(free)
        if ignore < 0:
            assert 0 in peace and (0 not in closed or (undercut < 0 and enter < 0))
            self_enforcing += 1

    print(
        f"Judges without a State: {exchanges} exchanges of blows, {ended} ended by letting the first excess go and "
        f"none later; of {triples} networks, {always_closes} can close the market whenever they keep the peace, "
        f"{open_peace} can keep it with an open market, and {self_enforcing} need no common force."
    )


def check_power_and_its_guardian():
    powers = range(7)
    growing = list(combinations_with_replacement(range(6), 7))  # every non-decreasing temptation
    cases = list(product(range(6), range(3)))
    count = {"not needed": 0, "needed and controllable": 0, "needed and not controllable": 0}
    for temptation, control, (gain, morality) in product(growing, range(1, 6), cases):
        case = (gain, morality)
        complete = {s for s in powers if not pays(case, s) and temptation[s] < control}
        least = least_power([case])
        assert bool(complete) == (temptation[least] < control)
        ceiling = max((s for s in powers if temptation[s] < control), default=-1)
        assert complete == {s for s in powers if least <= s <= ceiling}
        kind = "not needed" if not least else "needed and controllable" if complete else "needed and not controllable"
        count[kind] += 1
    assert all(count.values())

    # Without the assumption that temptation grows, the least power may fail and a larger one work
    exceptions = sum(
        temptation[1] >= control and any(temptation[s] < control for s in range(2, 4))
        for temptation in product(range(4), repeat=4)
        for control in range(1, 4)
    )

    # Power that displaces at least as much restraint as it adds
    displaced = 0
    for gain, restraint, e, s in product(range(8), range(8), range(1, 4), range(12)):
        if restraint <= gain:
            assert (gain < max(0, restraint - e * s) + s) == (gain < s)
            displaced += 1

    print(
        f"Power and its guardian: {sum(count.values())} combinations of temptation, control, and gap "
        f"({count['not needed']} need no power, {count['needed and controllable']} need one that can be controlled, "
        f"{count['needed and not controllable']} need one that cannot); {exceptions} exceptions if temptation may "
        f"fall with power; {displaced} cases in which power has to replace the restraint it displaces."
    )


def check_evidence_register():
    # Consistency of the document only: the truth of the sources is not checked here
    text = (Path(__file__).parent / "study_v58.md").read_text(encoding="utf-8")
    register, sources = text.split("\n## Sources\n")
    rows = re.findall(r"^\| (\d+) \|(.+)\| \*\*([FAD])\*\* \|$", register, re.M)
    assert [int(number) for number, _, _ in rows] == list(range(1, len(rows) + 1))
    verdicts = {v: sum(row[2] == v for row in rows) for v in "FAD"}

    entries = [line for line in sources.splitlines() if line.startswith("- ")]
    levels = {
        level: sum(line.endswith(f"[{level}]") for line in entries)
        for level in ("full text", "abstract", "secondary")
    }

    def links(part):
        return set(re.findall(r"\]\((https?://[^)\s]+)\)", part))

    assert links(register) <= links(sources)
    assert all(links(entry) & links(register) for entry in entries)
    assert sum(levels.values()) == len(entries)
    assert all(links(body) for _, body, _ in rows)
    assert (
        f"**{len(rows)} factual questions: {verdicts['F']} speak for the need, {verdicts['A']} against it, "
        f"and {verdicts['D']} depend on conditions" in register
    )

    print(
        f"Evidence register: {len(rows)} factual questions ({verdicts['F']} for the need, {verdicts['A']} against, "
        f"{verdicts['D']} depend), {len(entries)} sources ({levels['full text']} read in full or in the relevant "
        f"part, {levels['abstract']} as abstracts, {levels['secondary']} through a secondary page), every cited "
        f"link listed and every source cited."
    )


if __name__ == "__main__":
    check_gap_and_needed_power()
    check_reputation_and_scale()
    check_voluntary_public_goods()
    check_judges_without_state()
    check_power_and_its_guardian()
    check_evidence_register()
