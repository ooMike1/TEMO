#!/usr/bin/env python3
"""Finite exhaustive checks by enumeration for Study v0.57.
Uses only the Python standard library.
"""

import re
from itertools import combinations, permutations, product
from pathlib import Path

BOOLS = (False, True)


def check_claim_strength_and_evidence():
    # 1. Every sample of up to 7 cases, completed in every way with up to 4 unseen cases
    samples = settled_for = settled_against = still_open = 0
    for n, r in product(range(8), range(5)):
        for seen in product(BOOLS, repeat=n):
            a, b = sum(seen), n - sum(seen)
            endings = [seen + rest for rest in product(BOOLS, repeat=r)]
            usual = {2 * sum(cases) > len(cases) for cases in endings}
            assert (usual == {True}) == (b + r < a)
            assert (usual == {False}) == (a + r <= b)
            assert not b or not any(all(cases) for cases in endings)
            assert not a or all(any(cases) for cases in endings)
            samples += 1
            settled_for += usual == {True}
            settled_against += usual == {False}
            still_open += len(usual) == 2

    # 2. Majority cycles with strict rankings of three options, for three and five voters
    def beats(profile, x, y):
        return 2 * sum(rank[x] < rank[y] for rank in profile) > len(profile)

    counts = {}
    for voters in (3, 5):
        total = cycles = 0
        for profile in product(permutations(range(3)), repeat=voters):
            cyclic = any(
                all(beats(profile, loop[i], loop[(i + 1) % 3]) for i in range(3))
                for loop in ((0, 1, 2), (0, 2, 1))
            )
            winner = any(all(beats(profile, x, y) for y in range(3) if y != x) for x in range(3))
            assert cyclic != winner
            total += 1
            cycles += cyclic
        counts[voters] = (cycles, total)
    assert counts[3] == (12, 216)

    print(
        f"Claim strength: {samples} partial samples completed in every way "
        f"({settled_for} settle the tendency, {settled_against} settle against it, {still_open} stay open); "
        f"majority cycles in {counts[3][0]}/{counts[3][1]} profiles of three voters and "
        f"{counts[5][0]}/{counts[5][1]} of five."
    )


def check_system_wide_oversight():
    HONEST, CORRUPT = 0, 1

    def equilibria(alone, honest, collusion):
        def pay(own, other):
            return honest if own == HONEST else alone if other == HONEST else collusion

        return {
            (a, b)
            for a, b in product((HONEST, CORRUPT), repeat=2)
            if pay(a, b) >= pay(1 - a, b) and pay(b, a) >= pay(1 - b, a)
        }

    def outcomes(law, ceiling):  # payoffs of v0.40 with recall
        return equilibria(1, 2, 1 if law <= ceiling else 4)

    both, honest_only = {(HONEST, HONEST), (CORRUPT, CORRUPT)}, {(HONEST, HONEST)}

    # 1. General payoffs of v0.53 when citizens do not mobilize
    payoffs = 0
    for alone, honest, collusion in product(range(7), repeat=3):
        if alone <= honest <= collusion:
            assert both <= equilibria(alone, honest, collusion)
            payoffs += 1

    # 2. Every set of up to three watchers (capacity 0-4, reliable or captured)
    watcher_sets = hidden_from_citizens = captured_sets = 0
    for k, n in product(range(4), range(4)):
        for watchers in product(product(range(5), BOOLS), repeat=n):
            reliable = [cap for cap, ok in watchers if ok]
            best, split = max([k] + reliable), k + sum(reliable)
            assert k <= best <= split
            watcher_sets += 1
            if not reliable:
                assert best == split == k
                captured_sets += 1
            for law in range(k + 1, best + 1):
                assert outcomes(law, k) == both and outcomes(law, best) == honest_only
                hidden_from_citizens += 1
            for floor in range(7):
                assert any(floor <= law <= best for law in range(7)) == (floor <= best)

    # 3. Every set of up to three owned watchers, after capturing any single owner
    ownerships = survives = single_owner = 0
    for k, n in product(range(3), range(4)):
        for watchers in product(product(range(3), range(5)), repeat=n):
            after = [max([k] + [cap for owner, cap in watchers if owner != d]) for d in range(4)]
            if len({owner for owner, _ in watchers}) == 1:
                assert after[watchers[0][0]] == k
                single_owner += 1
            for law in range(k + 1, 6):
                covered = all(law <= cap for cap in after)
                assert covered == any(
                    v[0] != w[0] and law <= min(v[1], w[1]) for v, w in product(watchers, repeat=2)
                )
                ownerships += 1
                survives += covered

    print(
        f"System-wide oversight: both outcomes are equilibria in {payoffs} payoff triples; "
        f"{watcher_sets} citizen-and-watcher systems checked ({captured_sets} fully captured), "
        f"{hidden_from_citizens} laws opaque to the citizen but covered by a watcher; "
        f"{survives}/{ownerships} laws stay covered after capturing any one owner, and "
        f"{single_owner} single-owner systems fall back to the citizen."
    )


def check_trust_without_enforcement():
    # 1. Every group of up to five people giving back 0-4, for every advance 1-3
    groups = pays = pays_despite_defectors = safe = 0
    for advance, n in product(range(1, 4), range(1, 6)):
        for returned in product(range(5), repeat=n):
            net = sum(r - advance for r in returned)
            assert (net > 0) == (n * advance < sum(returned))
            assert all(r - advance >= 0 for r in returned) == (min(returned) >= advance)
            assert net <= 0 or max(returned) > advance
            assert any(returned) or net < 0
            groups += 1
            pays += net > 0
            pays_despite_defectors += net > 0 and 0 in returned
            safe += min(returned) >= advance

    # 2. An accepted promise p leaves a gain to both sides exactly when advance + 1 < value
    promises = 0
    for advance, value in product(range(1, 13), repeat=2):
        assert any(advance < p < value for p in range(14)) == (advance + 1 < value)
        promises += advance + 1 < value

    # 3. Average return in the draft of Johnson and Mislin: 0.365 of what is available
    assert 2 * 365 < 1000 < 3 * 365

    print(
        f"Trust without enforcement: {groups} groups, trust pays in {pays} "
        f"({pays_despite_defectors} of them with someone who gives nothing back) and every act is safe in {safe}; "
        f"{promises}/144 pairs admit a promise that gains both sides; a return of 0.365 of the amount available "
        f"gives back {3 * 0.365:.3f} of what was sent if it is tripled and {2 * 0.365:.2f} if it is doubled."
    )


def check_gradual_harm():
    # 1. Threshold reading: harm max(0, load - u)
    threshold_cases = 0
    for u, load in product(range(1, 9), range(17)):
        harm = max(0, load - u)
        assert (harm == 0) == (load <= u)
        assert all(max(0, less - u) == harm for less in range(load) if load <= u)
        threshold_cases += 1

    # 2. Gradual reading: every strictly increasing harm on loads 0-5 with values up to 9
    curves = reductions = disagreements = overruns = 0
    for values in combinations(range(1, 10), 5):
        harm = (0,) + values
        curves += 1
        for load in range(6):
            assert (harm[load] == 0) == (load == 0)
            assert harm[load] >= load
            for less in range(load):
                assert harm[less] < harm[load]
                reductions += 1
            if load:
                assert 0 < sum(harm[load] <= tolerance for tolerance in range(10)) < 10
                disagreements += 1
        for tolerance in range(harm[1], 5):
            assert harm[tolerance + 1] > tolerance
            overruns += 1

    # 3. Both readings: a shared limit n * q <= c bounds the harm
    limits = 0
    readings = [(0,) + v for v in combinations(range(1, 10), 5)] + [
        tuple(max(0, load - u) for load in range(6)) for u in range(1, 6)
    ]
    for harm, c, n, q in product(readings, range(6), range(6), range(6)):
        if n * q <= c:
            assert harm[n * q] <= harm[c]
            limits += 1

    print(
        f"Gradual harm: {threshold_cases} threshold cases; {curves} gradual curves with {reductions} reductions "
        f"that always help, {disagreements} loads on which two tolerances disagree, and {overruns} tolerances "
        f"overrun by acts tolerable one by one; {limits} shared limits bound the harm under both readings."
    )


def check_evidence_register():
    # Consistency of the document only: the truth of the sources is not checked here
    text = (Path(__file__).parent / "study_v57.md").read_text(encoding="utf-8")
    register, sources = text.split("\n## Sources\n")
    rows = re.findall(r"^\| (\d+) \|(.+)\| \*\*([HPN])\*\* \|$", register, re.M)
    assert [int(number) for number, _, _ in rows] == list(range(1, len(rows) + 1))
    verdicts = {v: sum(row[2] == v for row in rows) for v in "HPN"}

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
    assert all(links(body) and re.search(r"\]\((estudio|study)_v\d+\.md\)", body) for _, body, _ in rows)
    assert (
        f"**{len(rows)} factual premises: {verdicts['H']} hold, {verdicts['P']} hold in part, "
        f"and {verdicts['N']} fail as general rules" in register
    )

    print(
        f"Evidence register: {len(rows)} factual premises ({verdicts['H']} hold, {verdicts['P']} in part, "
        f"{verdicts['N']} not a general rule), {len(entries)} sources ({levels['full text']} read in full or in "
        f"the relevant part, {levels['abstract']} as abstracts, {levels['secondary']} through a secondary page), "
        f"every cited link listed and every source cited."
    )


if __name__ == "__main__":
    check_claim_strength_and_evidence()
    check_system_wide_oversight()
    check_trust_without_enforcement()
    check_gradual_harm()
    check_evidence_register()
