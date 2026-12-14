#!/usr/bin/env python3
"""Finite exhaustive checks by enumeration for Study v0.59.
Uses only the Python standard library.
"""

import re
from itertools import chain, combinations, combinations_with_replacement, permutations, product
from pathlib import Path


def no_worse(x, y):
    return all(a <= b for a, b in zip(x, y))


def every_ranking(n):
    """Every way of ranking n options, ties included: 0 is the best position."""
    return [r for r in product(range(n), repeat=n) if set(r) == set(range(max(r) + 1))]


RANKINGS = {n: every_ranking(n) for n in range(1, 5)}


def values_for(options):
    """Rankings that never count an advantage against an option, and those that also count everything."""
    pairs = [(i, j) for i, j in product(range(len(options)), repeat=2) if no_worse(options[i], options[j])]
    respect = [r for r in RANKINGS[len(options)] if all(r[i] <= r[j] for i, j in pairs)]
    strict = [(i, j) for i, j in pairs if (j, i) not in pairs]
    return respect, [r for r in respect if all(r[i] < r[j] for i, j in strict)]


def ruled_out(x, options):
    return any(no_worse(y, x) and y != x for y in options)


def check_values_and_frontier():
    # 1-2. Every ranking of every set of up to four options
    grids = list(product(range(3), repeat=2)), list(product(range(2), repeat=3))
    sets = options_seen = discarded = tried = 0
    for grid in grids:
        for options in chain.from_iterable(combinations(grid, n) for n in range(1, 5)):
            respect, count_all = values_for(options)
            out = [ruled_out(x, options) for x in options]
            for i, x in enumerate(options):
                assert any(r[i] == 0 and r.count(0) == 1 for r in count_all) == (not out[i])
                assert any(not out[j] and all(r[j] <= r[i] for r in respect) for j in range(len(options)))
                assert all(r[i] == 0 for r in count_all) == all(no_worse(x, y) for y in options)
            sets += 1
            options_seen += len(options)
            discarded += sum(out)
            tried += len(count_all)

    # 3. Compromises that no weighted sum finds. Weights up to the largest difference are enough
    weights = [w for w in product(range(4), repeat=2) if any(w)]
    never_by_sums = only_by_worst = 0
    for options in combinations(product(range(4), repeat=2), 3):
        found = set()
        for w in weights:
            total = {x: w[0] * x[0] + w[1] * x[1] for x in options}
            found |= {x for x in options if total[x] == min(total.values())}
        for x in options:
            if x not in found and not ruled_out(x, options):
                never_by_sums += 1
                only_by_worst += all(max(x) < max(y) for y in options if y != x)
    assert only_by_worst

    # 4. One more thing that counts
    kept = back = 0
    for options in chain.from_iterable(combinations(product(range(3), repeat=3), n) for n in range(1, 4)):
        rest = {y[1:] for y in options}
        for x in options:
            before = ruled_out(x[1:], rest)
            if not before and sum(y[1:] == x[1:] for y in options) == 1:
                assert not ruled_out(x, options)
                kept += 1
            back += before and not ruled_out(x, options)
    assert back

    print(
        f"Values and frontier: {sets} sets of options and {tried} rankings that count everything; of {options_seen} "
        f"options, {discarded} are ruled out and no ranking puts them alone in first place, and the other "
        f"{options_seen - discarded} are the only best one for some ranking; {never_by_sums} options are not ruled "
        f"out and no weighted sum finds them, {only_by_worst} of them the only best for the smallest greatest loss; "
        f"counting one more thing keeps {kept} options and brings back {back}."
    )


def check_three_states():
    expected = {(1, 0, 2): 0, (1, 2, 0): 0, (0, 1, 2): 1, (0, 2, 1): 2, (2, 0, 1): 2, (2, 1, 0): 2}
    # what is chosen instead if only one number, the one on the right, is zero (section 7)
    changes = {
        ((1, 0, 2), 1): 1, ((1, 2, 0), 1): 1, ((0, 1, 2), 0): 0, ((0, 1, 2), 3): 2,
        ((0, 2, 1), 2): 1, ((2, 0, 1), 2): 1, ((2, 1, 0), 2): 0,
    }
    combinations_seen = agreed = first_step = second_step = positive = one_zero = 0
    by_pattern = {}
    for uncovered, forced, below, forced_more in product(range(4), repeat=4):
        # losses: without protection, forced though they harm nobody, below the minimum
        states = [(uncovered, 0, below), (0, forced, below), (0, forced + forced_more, 0)]
        _, count_all = values_for(states)
        for_all = any(all(r[i] == 0 for r in count_all) for i in range(3))
        assert for_all == (uncovered == below == 0 or (forced == 0 and (below == 0 or forced_more == 0)))
        assert all(r[1] <= r[0] for r in count_all) == (forced == 0)
        assert all(r[2] <= r[1] for r in count_all) == (forced_more == 0)
        combinations_seen += 1
        agreed += for_all
        first_step += forced == 0
        second_step += forced_more == 0

        pattern = tuple(bool(x) for x in (uncovered, forced, below, forced_more))
        answers = []
        for order in permutations(range(3)):
            keys = [tuple(state[i] for i in order) for state in states]
            answers.append(tuple(k <= l for k, l in product(keys, repeat=2)))
            if sum(pattern) >= 3:
                chosen = expected[order]
                if not all(pattern):
                    chosen = changes.get((order, pattern.index(False)), chosen)
                assert [i for i in range(3) if keys[i] == min(keys)] == [chosen]
        assert by_pattern.setdefault(pattern, answers) == answers
        positive += all(pattern)
        one_zero += sum(pattern) == 3

        assert (sum(states[1]) <= sum(states[0])) == (forced <= uncovered)
        assert (sum(states[2]) <= sum(states[1])) == (forced_more <= below)

    print(
        f"Three States: {combinations_seen} combinations of the four numbers; in {agreed} some State is the best for "
        f"every value; in {first_step} every value accepts the first step and in {second_step} the second; in the "
        f"{positive} with all four positive, the six orders of priority give the same answers, and in the {one_zero} "
        f"with only one at zero, the answer changes just where section 7 says; in all of them, each order depends "
        f"only on which numbers are zero ({len(by_pattern)} patterns)."
    )


def person_rules(payments):
    """Every rule for one person: what they enjoy and pay for each answer of theirs and of somebody else."""
    profiles = list(product((0, 1), repeat=2))
    cells = list(product((0, 1), payments))
    for choice in product(cells, repeat=4):
        yield dict(zip(profiles, choice))


def left(rule, worth, mine, other):
    enjoys, pays = rule[mine, other]
    return worth * enjoys - pays


def lying_never_pays(rule, values):
    return all(left(rule, values[b], b, o) >= left(rule, values[b], 1 - b, o) for b, o in product((0, 1), repeat=2))


def check_paying_without_knowing():
    # 1-3. Every rule for one person, as others may answer one thing or the other
    rules = three_conditions = 0
    for low, high in combinations(range(4), 2):
        values = low, high
        most = dict.fromkeys(("all", "left out", "lies", "loses"), low - 9)
        for rule in person_rules(range(-1, high + 2)):
            rules += 1
            keeps = all(enjoys for enjoys, _ in rule.values())
            honest = lying_never_pays(rule, values)
            nobody_loses = all(left(rule, values[b], b, o) >= 0 for b, o in rule)
            pays = rule[1, 1][1]
            if keeps and honest:
                assert all(rule[0, o][1] == rule[1, o][1] for o in (0, 1))
                most["loses"] = max(most["loses"], pays)
            if keeps and nobody_loses:
                most["lies"] = max(most["lies"], pays)
            if honest and nobody_loses:
                most["left out"] = max(most["left out"], pays)
            if keeps and honest and nobody_loses:
                assert all(p <= low for _, p in rule.values())
                most["all"] = max(most["all"], pays)
                three_conditions += 1
        assert most == {"all": low, "left out": high, "lies": high, "loses": high + 1}

    # 4. Exemptions
    exemptions = same_cost = 0
    for (low, high), fee, substitute in product(combinations(range(5), 2), range(6), range(6)):
        rule = {(b, o): (1, fee if b else substitute) for b, o in product((0, 1), repeat=2)}
        assert lying_never_pays(rule, (low, high)) == (fee == substitute)
        exemptions += 1
        same_cost += fee == substitute

    # 5. Known values: every way of sharing a cost without anyone losing
    shared = 0
    for worth in product(range(5), repeat=3):
        costs = {sum(p) for p in product(*(range(w + 1) for w in worth))}
        assert costs == set(range(sum(worth) + 1))
        shared += 1

    print(
        f"Paying without knowing: {rules} rules for one person; in the {three_conditions} under which everyone still "
        f"enjoys it, lying never pays, and nobody loses, each pays the same whatever they say and at most the lowest "
        f"value; giving up any one condition reaches the highest; of {exemptions} exemptions, lying never pays in the "
        f"{same_cost} that cost the same as the fee; {shared} triples of known values share every cost up to their sum."
    )


def pays_to_harm(case, power):
    gain, *restraint = case
    return gain >= sum(restraint) + power


def check_sources_that_force_nobody():
    # 1. The most each person can be charged without being forced, for every rule
    rules = 0
    for (low, high), owed in product(combinations(range(3), 2), range(3)):
        most = {True: 0, False: 0}
        for rule in person_rules(range(owed + high + 2)):
            rules += 1
            if not all(enjoys for enjoys, _ in rule.values()):
                continue
            if any(pays > owed + (high if b else low) for (b, _), (_, pays) in rule.items()):
                continue
            most[True] = max(most[True], rule[1, 1][1])
            if lying_never_pays(rule, (low, high)):
                most[False] = max(most[False], rule[1, 1][1])
        assert most == {True: owed + high, False: owed + low}

    # 2. How many are forced by an equal fee
    fees = nobody = 0
    for ceilings in product(range(4), repeat=3):
        forced = [sum(top < fee for top in ceilings) for fee in range(6)]
        assert forced == sorted(forced)
        for fee in range(6):
            assert (forced[fee] == 0) == (fee <= min(ceilings))
            for i in range(3):
                raised = [top + (i == j) for j, top in enumerate(ceilings)]
                assert sum(top < fee for top in raised) <= forced[fee]
            fees += 1
            nobody += forced[fee] == 0

    # 3. Fines, with the societies of v0.58
    cases = list(product(range(5), range(3), range(2), range(2)))
    societies = fines_dry = 0
    for society in chain.from_iterable(combinations_with_replacement(cases, n) for n in range(4)):
        uncovered = [sum(pays_to_harm(case, s) for case in society) for s in range(7)]
        needed = uncovered.index(0)
        fines = [s * u for s, u in enumerate(uncovered)]
        assert not any(fines[needed:])
        assert any(fines) == (needed > 1)
        if needed > 1:
            assert all(uncovered[s] for s in range(7) if fines[s] == max(fines))
            fines_dry += 1
        societies += 1

    # 4. Two readings of "do not subjugate"
    readings = apart = 0
    for takes_part, accepted, benefit, fee in product((0, 1), (0, 1), range(4), range(1, 4)):
        by_acceptance = bool(accepted)
        by_advantage = bool(accepted or (takes_part and fee <= benefit))
        if not takes_part and not accepted:
            assert not by_acceptance and not by_advantage
        assert by_advantage or not by_acceptance
        assert (by_advantage and not by_acceptance) == bool(takes_part and fee <= benefit and not accepted)
        readings += 1
        apart += by_advantage != by_acceptance

    print(
        f"Sources that force nobody: in {rules} rules, the most each one can be charged is what they owe plus the "
        f"lowest value, or the highest if they tell the truth anyway; of {fees} equal fees, {nobody} force nobody; "
        f"in {societies} societies the sanction that covers every case collects nothing, and in the {fines_dry} where "
        f"some sanction collects, the one that collects the most leaves a victim; the two readings of N3 differ in "
        f"{apart} of {readings} cases."
    )


def victims(protectors, people):
    uncovered = sum(not any(case in covers for covers, _ in protectors) for case in people)
    return uncovered + sum(harm for _, harm in protectors)


def check_rivals_and_conduct():
    covers = [frozenset(c for c in range(3) if bits >> c & 1) for bits in range(8)]
    protectors = list(product(covers, range(3)))
    places = [(0, 1, 2), (0, 0, 1), (0, 0, 0)]
    bans = lowers = harmless = refusals = 0
    markets = all_ruled_out = exceptions = 0
    for people, own, size in product(places, protectors, range(3)):
        for rivals in combinations_with_replacement(protectors, size):
            # 1 and 5. Banning the first one, with the others active, and refusing a common judge
            only_theirs = sum(c in own[0] and not any(c in q for q, _ in rivals) for c in people)
            without, with_it = victims(rivals, people), victims((own, *rivals), people)
            assert (without < with_it) == (only_theirs < own[1])
            bans += 1
            lowers += without < with_it
            if not own[1]:
                assert with_it <= without and (with_it == without) == (only_theirs == 0)
                harmless += 1
            for extra in range(3):
                refusing = victims(((own[0], own[1] + extra), *rivals), people)
                assert with_it <= refusing and (without < refusing) == (only_theirs < own[1] + extra)
                refusals += 1

            # 2-3. The first one bans: every rival, only those who harm, or nobody
            peaceful = [r for r in rivals if not r[1]]
            by_conduct = victims((own, *peaceful), people)
            assert by_conduct <= victims((own,), people)
            markets += 1
            all_ruled_out += bool(peaceful)
            if all(not harm or sum(c in q for c in people) <= harm for q, harm in rivals):
                assert by_conduct <= with_it
            exceptions += by_conduct > with_it
    assert exceptions

    # 4. Allowing a single one by name
    permissions = neutral = 0
    for n in range(1, 5):
        for conduct in product(range(3), repeat=n):
            treats_alike = all((p == 0) == (q == 0) for p, q in product(range(n), repeat=2) if conduct[p] == conduct[q])
            assert treats_alike == (conduct.count(conduct[0]) == 1)
            permissions += 1
            neutral += treats_alike

    print(
        f"Rivals and conduct: of {bans} bans of one protector, {lowers} lower the number of victims, none of them "
        f"among the {harmless} of a harmless one; {refusals} refusals of a common judge never help; in {markets} "
        f"markets, banning by conduct leaves no more victims than banning every rival, and {all_ruled_out} with a "
        f"harmless rival rule out the second; in {exceptions}, banning nobody leaves fewer victims still; of "
        f"{permissions} permissions by name, {neutral} treat equal conduct equally."
    )


def check_one_law_several_hands():
    # 1-2. Every list of hands: + does its job, ! abuses, - blocks
    def right(k, hands):
        with_cause = hands.count("+") + hands.count("!")
        return with_cause >= k and hands.count("!") < k

    lists = {n: [h for h in product("+!-", repeat=n)] for n in range(8)}
    decisions = 0
    for n, k in product(range(8), range(9)):
        for hands in lists[n]:
            support = [sum(h == "!" or (h == "+" and cause) for h in hands) for cause in (False, True)]
            assert (support[0] < k <= support[1]) == right(k, hands)
            assert right(k, hands) == (hands.count("!") < k and k + hands.count("-") <= n)
            decisions += 1
    withstand = 0
    for n, t in product(range(8), range(5)):
        rules = [k for k in range(9) if all(right(k, h) for h in lists[n] if n - h.count("+") <= t)]
        assert bool(rules) == (2 * t < n)
        assert n != 2 * t + 1 or rules == [t + 1]
        withstand += bool(rules)

    # 3. Dividing the power that closes the largest gap
    divisions = 0
    for gap, t in product(range(1, 41), range(6)):
        hands, hand = 2 * t + 1, (gap + t) // (t + 1)
        acting = (t + 1) * hand
        assert gap <= acting <= gap + t and hands * hand < 2 * acting
        for rebels in range(hands + 1):
            assert (rebels * hand < (hands - rebels) * hand) == (rebels <= t)
        divisions += 1

    # 4. Two laws that clash in both directions, over three kinds of conduct
    laws = list(product((0, 1), repeat=3))
    clashes = third_law = one_way = 0
    for first, second, a, b in product(laws, laws, range(5), range(5)):
        for k in range(1, a + b + 1):
            applied = tuple(int(a * x + b * y >= k) for x, y in zip(first, second))
            if no_worse(first, second) or no_worse(second, first):
                # one law only adds to the other: what is applied is always one of them
                assert applied in (first, second)
                one_way += 1
                continue
            assert (applied == first) == (b < k <= a) and (applied == second) == (a < k <= b)
            clashes += 1
            third_law += applied not in (first, second)

    # 5. The purse
    purses = stoppable = 0
    for other, fee, cost, people in product(range(6), range(4), range(6), range(6)):
        can_stop = any(other + fee * (people - j) < cost for j in range(people + 1))
        assert can_stop == (other < cost)
        purses += 1
        stoppable += can_stop

    print(
        f"One law, several hands: {decisions} decisions match the condition; of 40 combinations of hands and "
        f"failures, {withstand} have a rule that withstands them; {divisions} divided powers cover the gap, contain "
        f"as many rebels as planned without any other control, and no more; of {clashes} decisions between two "
        f"clashing laws, {third_law} apply a third that nobody holds, and none of the {one_way} in which one law only "
        f"adds to the other; of {purses} powers, those who pay can stop {stoppable}."
    )


def check_evidence_register():
    # Consistency of the document only: the truth of the sources is not checked here
    text = (Path(__file__).parent / "study_v59.md").read_text(encoding="utf-8")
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
    check_values_and_frontier()
    check_three_states()
    check_paying_without_knowing()
    check_sources_that_force_nobody()
    check_rivals_and_conduct()
    check_one_law_several_hands()
    check_evidence_register()
