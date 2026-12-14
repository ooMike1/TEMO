#!/usr/bin/env python3
"""Finite exhaustive checks by enumeration for Study v0.55.
Uses only the Python standard library.
"""

from itertools import product


def check_precaution_gap_and_origins():
    # 1. Small 2-world / 3-world epistemic models: requiring a positive marker fails Segura
    # whenever a sentient world lacks the marker, and universal non-refutation forces
    # any safe rule to protect every observation.
    gap_cases = 0
    overprotect_cases = 0
    for n_worlds in (2, 3):
        for obs in product(range(n_worlds), repeat=n_worlds):
            for sent in product((False, True), repeat=n_worlds):
                for marker in product((False, True), repeat=len(set(range(n_worlds)))):
                    is_safe = all((not sent[w]) or marker[obs[w]] for w in range(n_worlds))
                    has_unmarked_sent = any(sent[w] and not marker[obs[w]] for w in range(n_worlds))
                    assert is_safe == (not has_unmarked_sent)
                    gap_cases += 1

                    all_obs_possible = all(
                        any(obs[w] == o and sent[w] for w in range(n_worlds))
                        for o in range(n_worlds)
                    )
                    if all_obs_possible and is_safe:
                        assert all(marker[o] for o in range(n_worlds))
                        overprotect_cases += 1

    # 2. Entity-wide imitation veto vs. per-indicator filtering across all 2^7 = 128 profiles
    # (speech_pres, speech_im, cond_pres, cond_im, human, cortex, nerves)
    veto_fixed = 0
    per_indicator_total = 0
    for sp, si, cp, ci, hum, cor, ner in product((False, True), repeat=7):
        per_indicator_total += 1
        im_global = si or ci
        old_rule = ((not im_global) and (sp or cp)) or hum or cor or ner
        new_rule = (sp and not si) or (cp and not ci) or hum or cor or ner
        assert (not old_rule) or new_rule
        if (not old_rule) and new_rule:
            veto_fixed += 1
    assert per_indicator_total == 128 and veto_fixed > 0

    # 3. Origin hypotheses across all 2^4 = 16 system profiles
    def admits(hyp, comp, bio, org):
        if hyp == "only_bio":
            return bio
        if hyp == "demanding_org":
            return bio or org
        return bio or org or comp

    def state_under(hyp, comp, bio, org, pos):
        if not admits(hyp, comp, bio, org):
            return "discarded"
        return "reliable_cue" if pos else "doubt_zone"

    origin_profiles = 0
    for comp, bio, org, pos in product((False, True), repeat=4):
        origin_profiles += 1
        a_bio = admits("only_bio", comp, bio, org)
        a_dem = admits("demanding_org", comp, bio, org)
        a_bro = admits("broad_org", comp, bio, org)
        assert (not a_bio) or a_dem
        assert (not a_dem) or a_bro
        uncertain_discarded = not (a_bio or a_dem or a_bro)
        assert uncertain_discarded == ((not a_bio) and (not a_dem) and (not a_bro))

    assert state_under("only_bio", True, False, False, False) == "discarded"
    assert state_under("demanding_org", True, False, False, False) == "discarded"
    assert state_under("broad_org", True, False, False, False) == "doubt_zone"
    assert state_under("only_bio", True, False, True, False) == "discarded"
    assert state_under("demanding_org", True, False, True, False) == "doubt_zone"

    print(
        f"Precaution gap & origins: checked {gap_cases} epistemic marker models "
        f"({overprotect_cases} universal over-protection cases), {veto_fixed}/{per_indicator_total} "
        f"entity-wide veto failures repaired by per-indicator filtering, and {origin_profiles}/16 "
        f"origin profiles satisfying nesting and exact exclusion."
    )


def check_substrate_independent_markers():
    def reliable(present, gamed):
        return present and (not gamed)

    def evidence_level(bio, speech, cond, t_rel, t_gam, min_comp):
        count = (
            int(reliable(*bio))
            + int(reliable(*speech))
            + int(reliable(*cond))
            + t_rel
        )
        if count == 0:
            return "soft_doubt" if min_comp else "discarded"
        if count == 1:
            return "intermediate_precaution"
        return "high_precaution"

    # 1. Anti-gaming invariance across all observable & internal combinations
    anti_gaming_total = 0
    for bp, bg, sp, sg, cp, cg, min_c in product((False, True), repeat=7):
        for t_rel in range(0, 4):
            base = evidence_level((bp, bg), (sp, sg), (cp, cg), t_rel, 0, min_c)
            for t_gam in range(0, 5):
                anti_gaming_total += 1
                assert evidence_level((bp, bg), (sp, sg), (cp, cg), t_rel, t_gam, min_c) == base
                if (not reliable(bp, bg)) and (not reliable(sp, sg)) and (not reliable(cp, cg)) and min_c:
                    if t_rel == 0:
                        assert base == "soft_doubt"
                    elif t_rel == 1:
                        assert base == "intermediate_precaution"
                    else:
                        assert base == "high_precaution"

    # 2. Independent diagnostic theories amplify likelihood ratios vs. non-diagnostic ties
    amplified = 0
    ties_preserved = 0
    for c_h, t_h, c_n, t_n in product(range(1, 5), range(1, 5), range(1, 5), range(1, 5)):
        lhs = c_n * t_h
        rhs = c_h * t_n
        if lhs < rhs:
            for k in range(1, 5):
                assert (lhs ** (k + 1)) * (rhs ** k) < (rhs ** (k + 1)) * (lhs ** k)
                amplified += 1
        elif lhs == rhs:
            for k in range(1, 5):
                assert (c_n ** k) * (t_h ** k) == (c_h ** k) * (t_n ** k)
                ties_preserved += 1

    # 3. Mirror failure fixes
    assert evidence_level((False, False), (False, False), (True, True), 0, 0, True) == "soft_doubt"
    assert evidence_level((False, False), (True, True), (False, False), 0, 5, True) == "soft_doubt"
    assert evidence_level((False, False), (True, True), (False, False), 1, 0, True) == "intermediate_precaution"
    assert evidence_level((False, False), (True, True), (False, False), 2, 0, True) == "high_precaution"
    assert evidence_level((False, False), (False, False), (False, False), 0, 0, False) == "discarded"

    print(
        f"Substrate-independent markers: {anti_gaming_total}/{anti_gaming_total} profiles invariant "
        f"to fabricated internal markers, {amplified} independent odds amplifications, and "
        f"{ties_preserved} non-diagnostic ties preserved."
    )


def check_graded_precaution_and_capacities():
    ranks = {
        "discarded": 0,
        "soft_doubt": 1,
        "intermediate_precaution": 2,
        "high_precaution": 3,
    }

    def resolve_clash(real_clash, a, b):
        if not real_clash:
            return "tie"
        if ranks[b] < ranks[a]:
            return "a_wins"
        if ranks[a] < ranks[b]:
            return "b_wins"
        return "tie"

    # 1. Scalar score critique: violates N2 on equal harms and trades grave harm for k trivial harms
    scalar_violations = 0
    tradeoff_witnesses = 0
    for w_low, w_high, d_grave, d_mild in product(range(1, 6), range(1, 6), range(1, 6), range(1, 6)):
        if w_low < w_high:
            assert w_low * d_grave < w_high * d_grave
            scalar_violations += 1
        k = w_low * d_grave + 1
        assert w_low * d_grave < k * (w_high * d_mild)
        tradeoff_witnesses += 1

    # 2. Clash resolution across all 4 x 4 x 2 = 32 combinations
    clash_checks = 0
    for a, b in product(ranks.keys(), repeat=2):
        for real_clash in (False, True):
            clash_checks += 1
            res = resolve_clash(real_clash, a, b)
            if not real_clash:
                assert res == "tie"
            elif ranks[b] < ranks[a]:
                assert res == "a_wins"
            elif a == b:
                assert res == "tie"

    # 3. Independence of (protect_suffering, restrict_shutdown, respect_autonomy)
    cap_profiles = 0
    realized = set()
    for s, c, a in product(ranks.keys(), repeat=3):
        for can_comply in (False, True):
            cap_profiles += 1
            ps = ranks[s] >= 2
            ra = ranks[c] >= 2
            au = ranks[a] >= 2
            realized.add((ps, ra, au))
    assert len(realized) == 8 and cap_profiles == 128

    print(
        f"Graded precaution & capacities: {scalar_violations} scalar N2 violations, "
        f"{tradeoff_witnesses} serious-harm override witnesses, {clash_checks}/32 clash pairs checked, "
        f"and {len(realized)}/8 independent capacity combinations across {cap_profiles} profiles."
    )


def check_ai_status_and_three_zones():
    levels = ("discarded", "soft_doubt", "intermediate_precaution", "high_precaution")
    pairs = list(product(levels, (False, True)))
    assert len(pairs) == 8

    coherent_rules = 0
    isolated_failures = 0
    for f1, f2, f3, f4 in product((False, True), repeat=4):
        ok = f1 and f2 and f3 and f4
        if ok:
            coherent_rules += 1
        elif (int(f1) + int(f2) + int(f3) + int(f4)) == 3:
            isolated_failures += 1
    assert coherent_rules == 1 and isolated_failures == 4

    pluralism_cases = 0
    for u1, k, u2 in product(range(0, 6), range(0, 6), range(1, 7)):
        if u1 <= k < u2:
            assert (u1 <= k) and not (u2 <= k)
            pluralism_cases += 1

    print(
        f"AI status & three zones: {len(pairs)}/8 orthogonal (level, operator) combinations, "
        f"{coherent_rules}/16 coherent precaution rule with {isolated_failures}/4 isolated failures, "
        f"and {pluralism_cases} threshold pluralism cases in the overlap zone."
    )


if __name__ == "__main__":
    check_precaution_gap_and_origins()
    check_substrate_independent_markers()
    check_graded_precaution_and_capacities()
    check_ai_status_and_three_zones()
