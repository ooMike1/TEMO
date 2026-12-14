#!/usr/bin/env python3
"""Finite exhaustive checks by enumeration for Study v0.60.
Uses only the Python standard library.
"""

import re
from fractions import Fraction
from itertools import chain, combinations, product
from pathlib import Path


def no_worse(x, y):
    return all(a <= b for a, b in zip(x, y))


def ruled_out(x, options):
    return any(no_worse(y, x) and y != x for y in options)


def every_ranking(n):
    """Every way of ranking n options, ties included: 0 is the best position."""
    return [r for r in product(range(n), repeat=n) if set(r) == set(range(max(r) + 1))]


def one_best(sizes, levels):
    """Every loss that falls all the way to one size and rises all the way after it, with that size."""
    for p in range(sizes):
        for t in product(range(levels), repeat=sizes):
            if all(t[s + 1] < t[s] for s in range(p)) and all(t[s] < t[s + 1] for s in range(p, sizes - 1)):
                yield p, t


def far(p, x):
    return sum((a - b) ** 2 for a, b in zip(p, x))


def check_aims_and_band():
    # 1-3. Every set of two or three aims, over four sizes
    sizes = range(4)
    aims = list(one_best(4, 4))
    rankings = every_ranking(4)
    societies = single = seen = out = 0
    for number in (2, 3):
        for chosen in product(aims, repeat=number):
            peaks = [p for p, _ in chosen]
            losses = [tuple(t[s] for _, t in chosen) for s in sizes]
            left = [s for s in sizes if not ruled_out(losses[s], losses)]
            assert left == list(range(min(peaks), max(peaks) + 1))
            assert (len(left) == 1) == (len(set(peaks)) == 1)
            if number == 2:
                pairs = [(a, b) for a, b in product(sizes, repeat=2) if no_worse(losses[a], losses[b])]
                strict = [(a, b) for a, b in pairs if (b, a) not in pairs]
                count_all = [r for r in rankings if all(r[a] < r[b] for a, b in strict)]
                assert left == [s for s in sizes if any(r[s] == 0 and r.count(0) == 1 for r in count_all)]
            else:
                fewer = [x[:2] for x in losses]
                assert {s for s in sizes if not ruled_out(fewer[s], fewer)} <= set(left)
                assert peaks[2] in left
            societies += 1
            single += len(left) == 1
            seen += len(sizes)
            out += len(sizes) - len(left)

    # 4. Votes between two sizes, with up to four people
    votes = 0
    for number in (1, 2, 3, 4):
        for people in product(aims, repeat=number):
            stands = []
            for s in sizes:
                beaten = any(2 * sum(t[o] < t[s] for _, t in people) > number for o in sizes)
                more = sum(s < p for p, _ in people)
                less = sum(p < s for p, _ in people)
                assert beaten == (2 * more > number or 2 * less > number)
                if not beaten:
                    stands.append(s)
            assert stands
            votes += 1

    # 5. Two measures
    inside = both = 0
    grid = list(product(range(4), repeat=2))
    for p, q in combinations(grid, 2):
        for x in grid:
            if all(min(a, b) <= c <= max(a, b) for a, b, c in zip(p, q, x)):
                inside += 1
                both += any(far(p, y) < far(p, x) and far(q, y) < far(q, x) for y in grid)

    def some_stands(ideals, packages):
        return any(all(sum(far(p, y) < far(p, x) for p in ideals) < 2 for y in packages) for x in packages)

    assert not some_stands([(0, 0), (2, 0), (0, 2)], list(product(range(8), repeat=2)))
    unstable = []
    for steps in (1, 2, 3):
        packages = list(product(range(-1, 2 * steps + 2), repeat=2))
        trios = list(combinations(product((0, steps, 2 * steps), repeat=2), 3))
        aligned = [(c - a) * (f - b) == (d - b) * (e - a) for (a, b), (c, d), (e, f) in trios]
        fails = [not some_stands(ideals, packages) for ideals in trios]
        assert not any(x and y for x, y in zip(fails, aligned))
        unstable.append(sum(fails))
    assert unstable[-1] == len(trios) - sum(aligned)

    print(
        f"Aims and band: {societies} sets of two or three aims over four sizes; of {seen} sizes, {out} are ruled out, "
        f"exactly those below the lowest best size or above the highest, and in {single} sets a single size is left; "
        f"in {votes} groups of up to four people, the sizes that withstand every majority are those that no more than "
        f"half would raise and no more than half would lower, and there is always one; with two measures, {both} of "
        f"the {inside} packages inside both bands would be changed by both aims; of {len(trios)} trios with their "
        f"ideals one, two, or three steps apart, no package withstands a majority in {unstable[0]}, {unstable[1]}, and "
        f"{unstable[2]}, and with three steps only the {sum(aligned)} aligned ones have one that does."
    )


def refuted(error, data, p):
    """The data show a fall on the way to p, or a rise after it, larger than two errors."""
    return any(
        (a <= b <= p and y + 2 * error < x) or (p <= a <= b and x + 2 * error < y)
        for (a, x), (b, y) in product(data, repeat=2)
    )


def check_what_data_can_rule_out():
    # 1-2. Every set of up to three observations of five sizes, against every curve with one best size
    # over those five and the next one, which nobody has tried
    sizes = range(6)
    curves = {p: [] for p in sizes}
    for g in product(range(-1, 5), repeat=6):
        for p in sizes:
            if all(g[s] <= g[s + 1] for s in range(p)) and all(g[s] >= g[s + 1] for s in range(p, 5)):
                curves[p].append(g)
    observations = list(product(range(5), range(4)))
    sets = refutations = only_one = none_left = 0
    for data in chain.from_iterable(combinations(observations, n) for n in range(4)):
        for error in (0, 1):
            left = []
            for p in sizes:
                fits = any(all(abs(g[s] - y) <= error for s, y in data) for g in curves[p])
                assert fits == (not refuted(error, data, p))
                if fits:
                    left.append(p)
            assert not left or left == list(range(left[0], left[-1] + 1))
            tried = {s for s, _ in data}
            if len(left) == 1:
                assert left[0] + 1 in tried and (left[0] == 0 or left[0] - 1 in tried)
                only_one += 1
            for s in range(3):
                results = [[y for a, y in data if a == s + k] for k in range(3)]
                if any(x + 2 * error < y > z + 2 * error for x, y, z in product(*results)):
                    assert left in ([s + 1], [])
            sets += 1
            refutations += len(sizes) - len(left)
            none_left += not left

    # 3. Any shape: a size that was not tried may always be the only best one
    untried = 0
    for data in chain.from_iterable(combinations(observations, n) for n in range(4)):
        if len({s for s, _ in data}) < len(data):
            continue
        for p in set(sizes) - {s for s, _ in data}:
            curve = [0] * 6
            for s, y in data:
                curve[s] = y
            curve[p] = max(curve) + 1
            assert all(curve[s] == y for s, y in data) and all(curve[s] < curve[p] for s in sizes if s != p)
            untried += 1

    # 4. Two countries with the same curve, except that one does better at every size
    comparisons = wrong = 0
    for p, loss in one_best(5, 5):
        for ahead in range(4):
            for a, b in product(range(5), repeat=2):
                misled = refuted(0, [(a, -loss[a]), (b, ahead - loss[b])], p)
                assert ahead or not misled
                comparisons += 1
                wrong += misled

    print(
        f"What the data can rule out: {sets} sets of up to three observations with two sizes of error; what some curve "
        f"with one best size fits is exactly what the data do not refute, and what is left has no holes; "
        f"{refutations} sizes are ruled out, and a single one is left in {only_one} sets, always with its neighbors "
        f"tried; {none_left} sets fit no such curve; with any shape, none of the {untried} untried sizes can be ruled "
        f"out; of {comparisons} comparisons between two countries with the same best size, {wrong} rule it out, none "
        f"of them when neither country is ahead of the other."
    )


def check_how_many_functions():
    # 1. Every society with up to four functions that relieve 0 to 2 people and force 0 to 2
    societies = numbers = out = gaps = better = 0
    for n in (1, 2, 3, 4):
        states = list(product((0, 1), repeat=n))
        for functions in product(product(range(3), repeat=2), repeat=n):
            loss = {
                e: (sum(r for x, (r, _) in zip(e, functions) if not x), sum(b for x, (_, b) in zip(e, functions) if x))
                for e in states
            }
            best = {x for x in set(loss.values()) if not ruled_out(x, set(loss.values()))}
            left = {sum(e) for e in states if loss[e] in best}
            free = sum(r > 0 and b == 0 for r, b in functions)
            useless = sum(r == 0 and b > 0 for r, b in functions)
            assert left == set(range(free, n - useless + 1))
            societies += 1
            numbers += n + 1
            out += n + 1 - len(left)

            # 3. The burden, unlike the number, may leave a gap
            burdens = {b for _, b in loss.values()}
            good = {b for _, b in best}
            gaps += any(min(good) < b < max(good) for b in burdens - good)

            # 2. One function carried out instead of a better one
            if n == 3:
                for e in states:
                    for i, j in product(range(3), repeat=2):
                        (r, b), (r2, b2) = functions[i], functions[j]
                        if e[i] and not e[j] and r <= r2 and b2 <= b and (r, b) != (r2, b2):
                            swapped = tuple(1 if k == j else 0 if k == i else x for k, x in enumerate(e))
                            assert sum(swapped) == sum(e) and ruled_out(loss[e], [loss[swapped]])
                            better += 1

    loss = {e: (sum(r for x, r in zip(e, (1, 2)) if not x), sum(b for x, b in zip(e, (3, 1)) if x))
            for e in product((0, 1), repeat=2)}
    assert {b for x in loss.values() if not ruled_out(x, loss.values()) for b in x[1:]} == {0, 1, 4}

    # 4. Functions that depend on one another
    together = {e: (0 if all(e) else 5, sum(e)) for e in product((0, 1), repeat=2)}
    assert {sum(e) for e, x in together.items() if not ruled_out(x, together.values())} == {0, 2}
    any_set = 0
    for n in (1, 2, 3, 4):
        for kept in chain.from_iterable(combinations(range(n + 1), k) for k in range(1, n + 2)):
            loss = {
                e: (n - sum(e), sum(e)) if sum(e) in kept else (n - kept[0] + 1, kept[0] + 1)
                for e in product((0, 1), repeat=n)
            }
            assert {sum(e) for e, x in loss.items() if not ruled_out(x, loss.values())} == set(kept)
            any_set += 1

    print(
        f"How many functions: {societies} societies; of {numbers} numbers of functions, {out} are ruled out, always "
        f"below those that relieve somebody and force nobody or above those that relieve somebody; the burden leaves "
        f"a gap in {gaps} of the societies; {better} exchanges for a better function keep the number and rule out the "
        f"State they start from; if functions depend on one another, {any_set} of the {any_set} sets of numbers are "
        f"exactly those not ruled out in some society."
    )


def check_population_and_packages():
    # 1. Copies of a society
    copied = 0
    for people in chain.from_iterable(product(range(4), repeat=n) for n in (1, 2, 3)):
        for k in (1, 2, 3, 4):
            assert max(people * k) == max(people) and sum(people * k) == k * sum(people)
            copied += 1

    # 2. The share of income that is exactly enough for n people
    shares = 0
    for fixed, each, income, n in product(range(5), range(4), range(1, 6), range(1, 7)):
        share = Fraction(fixed + each * n, income * n)
        for other in range(1, 10):
            needed, collected = fixed + each * other, share * income * other
            if fixed:
                assert (needed <= collected) == (other >= n) and (needed == collected) == (other == n)
            else:
                assert needed == collected
            shares += 1

    # 3-4. One fee for each function, or one for all of them
    societies = same = cases = fewer = accepted = 0
    for functions, people in ((2, 3), (3, 2)):
        for values in product(product(range(4), repeat=people), repeat=functions):
            whole = [sum(v[i] for v in values) for i in range(people)]
            lowest = [min(v) for v in values]
            assert sum(lowest) <= min(whole)
            coincide = any(all(v[i] == m for v, m in zip(values, lowest)) for i in range(people))
            assert (sum(lowest) == min(whole)) == coincide
            societies += 1
            same += coincide
            for fees in product(range(3), repeat=functions):
                together = {i for i in range(people) if whole[i] < sum(fees)}
                apart = {i for i in range(people) if any(v[i] < c for v, c in zip(values, fees))}
                assert together <= apart
                cases += 1
                fewer += together < apart
            for budget in range(min(whole) + 3):
                assert all(budget <= w for w in whole) == (budget <= min(whole))
                accepted += budget <= min(whole)
            for costs in product(*(range(m + 1) for m in lowest)):
                assert sum(m - c for m, c in zip(lowest, costs)) <= min(whole) - sum(costs)

    print(
        f"Population and packages: {copied} groups of copies need the same power and proportional money; in {shares} "
        f"comparisons, the share that is exactly enough for one population is enough for another if it is larger, or "
        f"if there is no fixed cost; in {societies} societies, the package collects without forcing anyone at least as "
        f"much as its functions one by one, and exactly the same in the {same} where one person values each of them "
        f"least; of {cases} sets of fees, the package forces fewer people in {fewer} and never more; {accepted} "
        f"budgets are accepted by everyone with no alternative, up to the lowest value of the whole."
    )


def check_limits_and_ways_out():
    # 1. The most functions that fit under each set of caps, each adding one or two units to its measure
    limits = closed = 0
    for ways in (2, 3):
        for caps in product((None, 0, 1, 2), repeat=ways):
            most = 0
            for n in range(1, 8):
                fits = any(
                    all(cap is None or used <= cap for cap, used in zip(caps, amounts))
                    for amounts in product(range(n + 1), repeat=ways)
                    if sum(amounts) == n
                )
                most = n if fits else most
            assert most == (7 if None in caps else sum(caps))
            limits += 1
            closed += None not in caps
    heavier = 0
    for caps in product(range(3), repeat=2):
        for n in (1, 2, 3):
            for amounts in product(product((1, 2), repeat=2), repeat=n):
                for chosen in product((0, 1), repeat=n):
                    used = [sum(a[w] for a, c in zip(amounts, chosen) if c == w) for w in (0, 1)]
                    if no_worse(used, caps):
                        assert n <= sum(caps)
                        heavier += 1

    # 2. What the same functions cost people in each way
    changes = dearer = capped = 0
    for costs in product(product(range(1, 4), repeat=2), repeat=3):
        total = {c: sum(cost[w] for cost, w in zip(costs, c)) for c in product((0, 1), repeat=3)}
        cheapest = [c for c in total if all(cost[w] == min(cost) for cost, w in zip(costs, c))]
        for start, end in product(cheapest, total):
            assert total[start] <= total[end]
            assert (total[start] == total[end]) == (end in cheapest)
            changes += start != end
            dearer += total[start] < total[end]
        for c in total:
            assert 3 <= total[c]
            capped += 1

    # 3. Two States ranked in opposite order by two measures
    pairs = opposite = 0
    for a, b in combinations(product(range(4), repeat=3), 2):
        pairs += 1
        opposite += any(x < y for x, y in zip(a, b)) and any(x > y for x, y in zip(a, b))

    print(
        f"Limits and ways out: of {limits} sets of caps, the {closed} that leave no measure open bound the number of "
        f"functions by the sum of the caps, and in the rest as many as one likes fit; {heavier} States with functions "
        f"that add more also respect the sum; of {changes} changes of way that keep the functions, none costs people "
        f"less than the cheapest one and {dearer} cost more; {capped} total costs are at least the number of "
        f"functions; of {pairs} pairs of States with three measures, {opposite} are ranked in opposite order by two of "
        f"them."
    )


def check_evidence_register():
    # Consistency of the document only: the truth of the sources is not checked here
    text = (Path(__file__).parent / "study_v60.md").read_text(encoding="utf-8")
    register, sources = text.split("\n## Sources\n")
    rows = re.findall(r"^\| (\d+) \|(.+)\| \*\*([YND])\*\* \|$", register, re.M)
    assert [int(number) for number, _, _ in rows] == list(range(1, len(rows) + 1))
    verdicts = {v: sum(row[2] == v for row in rows) for v in "YND"}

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
        f"**{len(rows)} factual questions: {verdicts['Y']} are answered yes, {verdicts['N']} no, "
        f"and {verdicts['D']} depend on conditions" in register
    )

    print(
        f"Evidence register: {len(rows)} factual questions ({verdicts['Y']} yes, {verdicts['N']} no, "
        f"{verdicts['D']} depend), {len(entries)} sources ({levels['full text']} read in full or in the relevant "
        f"part, {levels['abstract']} as abstracts, {levels['secondary']} through a secondary page), every cited "
        f"link listed and every source cited."
    )


if __name__ == "__main__":
    check_aims_and_band()
    check_what_data_can_rule_out()
    check_how_many_functions()
    check_population_and_packages()
    check_limits_and_ways_out()
    check_evidence_register()
