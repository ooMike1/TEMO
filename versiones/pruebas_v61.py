#!/usr/bin/env python3
"""Finite checks for Study v0.61: the dictionary register, the sense tables,
and exhaustive enumerations of the models.
Uses only the Python standard library.
"""

import re
from itertools import product
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
STUDY = HERE / "study_v61.md"
LEAN_SOURCES = "\n".join(f.read_text(encoding="utf-8") for f in sorted((HERE.parent / "lean").rglob("*.lean")))
LANGS = ("en", "es", "ca", "fr", "de", "zh", "ja")
COLUMNS = ["Concept", "Lang", "Word", "Dictionary", "Entry", "Sense", "Quote", "URL", "Date", "Assigned sense"]


def read_table(path, heading):
    """The first Markdown table after a heading, as a list of dicts keyed by its header."""
    lines = path.read_text(encoding="utf-8").splitlines()
    start = lines.index(heading)
    rows = []
    for line in lines[start + 1:]:
        if not line.startswith("|"):
            if rows:
                break
            continue
        cells = [c.strip().replace("\\|", "|") for c in re.split(r"(?<!\\)\|", line.strip())[1:-1]]
        if all(re.fullmatch(r":?-+:?", c) for c in cells):
            continue
        rows.append(cells)
    header, *body = rows
    assert all(len(r) == len(header) for r in body), "row with the wrong number of cells"
    return [dict(zip(header, r)) for r in body]


def front_pages(lang):
    names = ["SYNTHESIS.md", "README.md"] if lang == "en" else [f"SYNTHESIS.{lang}.md", f"README.{lang}.md"]
    return "\n".join((ROOT / n).read_text(encoding="utf-8") for n in names)


def check_dictionary_register():
    rows = read_table(STUDY, "## Dictionary register")
    assert rows and list(rows[0]) == COLUMNS, list(rows[0]) if rows else "empty register"
    pages = {lang: front_pages(lang).lower() for lang in LANGS}
    for r in rows:
        assert all(r[c] for c in COLUMNS), r
        assert r["Lang"] in LANGS, r
        assert r["URL"].startswith("https://"), r
        assert re.fullmatch(r"\d{4}-\d{2}-\d{2}", r["Date"]), r
        kind, _, reason = r["Assigned sense"].partition(":")
        if kind in ("excluded", "not checked"):
            assert reason.strip(), r
        else:
            assert re.fullmatch(r"[a-z][a-zA-Z]*", r["Assigned sense"]), r
        assert (r["Quote"] == "—") == (kind in ("excluded", "not checked")), r
        assert r["Quote"].startswith("[") == r["Quote"].endswith("]"), r
        assert r["Word"].lower() in pages[r["Lang"]], (r["Lang"], r["Word"])
    concepts = sorted({c for r in rows for c in cell(r["Concept"])})
    for c in concepts:
        assert {r["Lang"] for r in rows if c in cell(r["Concept"])} == set(LANGS), c
    summaries = {r["Dictionary"] for r in rows if r["Quote"].startswith("[")}
    assert summaries == {r["Dictionary"] for r in rows if r["Lang"] in ("en", "es")}, summaries
    excluded = sum(r["Assigned sense"].startswith("excluded:") for r in rows)
    unchecked = sum(r["Assigned sense"].startswith("not checked:") for r in rows)
    print(
        f"Dictionary register: {len(rows)} rows from {len({r['Dictionary'] for r in rows})} dictionaries, "
        f"{len(concepts)} concepts, {excluded} excluded, {unchecked} not checked."
    )
    return rows


def assigned(rows):
    """Senses assigned in the register, by (concept, language); excluded rows left out."""
    out = {}
    for r in rows:
        if ":" not in r["Assigned sense"]:
            for c in cell(r["Concept"]):
                out.setdefault((c, r["Lang"]), set()).add(r["Assigned sense"])
    return out


def synthesis_lines(lang):
    name = "SYNTHESIS.md" if lang == "en" else f"SYNTHESIS.{lang}.md"
    return (ROOT / name).read_text(encoding="utf-8").splitlines()


def occurs(form, line):
    """The form occurs in the line as a whole word; in scripts written without spaces, as a substring."""
    if form.isascii() or all(c.isalpha() and ord(c) < 0x2E80 for c in form.replace(" ", "")):
        return re.search(rf"(?<!\w){re.escape(form)}(?!\w)", line, re.I) is not None
    return form in line


def check_premise_sentences(rows):
    """Each premise a module reads names, per language, the form its sentence uses: the form is in
    that line of the synthesis, and a form tied to a register word reads that word's senses. Every
    register word of these concepts is the word of some premise."""
    table = read_table(STUDY, "## Premise sentences")
    words = {(c, r["Lang"], r["Word"]) for r in rows for c in cell(r["Concept"])}
    lines = {lang: synthesis_lines(lang) for lang in LANGS}
    tied, unchecked = set(), []
    for r in table:
        n = int(r["Line"])
        for lang in LANGS:
            text = r[lang]
            if text.endswith(" (not in the register)"):
                form, word = text[: -len(" (not in the register)")], None
                unchecked.append((r["Concept"], lang))
            else:
                form, _, word = text.partition(" → ")
                word = word or form
            assert occurs(form, lines[lang][n - 1]), (r["Concept"], lang, form, n)
            if word:
                assert (r["Concept"], lang, word) in words, (r["Concept"], lang, word)
                tied.add((r["Concept"], lang, word))
    concepts = {r["Concept"] for r in table}
    orphans = {w for w in words if w[0] in concepts} - tied
    assert not orphans, sorted(orphans)
    print(f"Premise sentences: {len(table)} premises, {len(tied)} words tied to their sentence, "
          f"{len(unchecked)} forms not in the register: {unchecked}.")


def cell(text):
    return set() if text == "—" else {x.strip() for x in text.split(",")}


def check_sense_tables(rows):
    senses = read_table(STUDY, "## Senses")
    joins = read_table(STUDY, "## Which senses each word joins")
    got = assigned(rows)
    used = {}
    for (concept, _), ss in got.items():
        for s in ss:
            used.setdefault(s, set()).add(concept)
    table = {r["Sense"]: r for r in senses}
    assert len(table) == len(senses), "a sense listed twice"
    assert set(table) == set(used), (set(used) - set(table), set(table) - set(used))
    for s, r in table.items():
        assert cell(r["Concept"]) == used[s], (s, r["Concept"], used[s])
        assert r["Gloss"] and r["Lean name"] and r["Same as"], r
        for name in re.findall(r"`[A-Za-z0-9_]+\.([A-Za-z0-9_.]+)`", r["Lean name"]):
            last = name.split(".")[-1]
            assert re.search(rf"^(def|theorem|structure|abbrev) {last}\b|^  {last} : ", LEAN_SOURCES, re.M), (s, name)
    concepts = sorted({c for c, _ in got})
    assert sorted(r["Concept"] for r in joins) == concepts, [r["Concept"] for r in joins]
    retained, same = [], []
    for r in joins:
        for lang in LANGS:
            assert cell(r[lang]) == got.get((r["Concept"], lang), set()), (r["Concept"], lang, r[lang])
        assert cell(r["Study"]) <= set(table), r
        (retained if len({frozenset(cell(r[k])) for k in ("Study",) + LANGS}) > 1 else same).append(r["Concept"])
    print(f"Concepts whose words differ: {', '.join(retained)}; same in all: {', '.join(same) or 'none'}.")
    return retained


def subsets(n):
    return list(product((False, True), repeat=n))


def check_words_with_several_senses():
    """Exhaustive check of the four parts of palabras_con_varios_sentidos."""
    cases = broad_only = shared_true = 0
    for ni, nx in product((2, 3), (2, 3)):
        I, X = range(ni), range(nx)
        families = [tuple(tuple(bits[i * nx:(i + 1) * nx]) for i in I) for bits in subsets(ni * nx)]
        for s in families:
            amp = lambda c, x: any(c[i] and s[i][x] for i in I)
            for c in subsets(ni):
                for Q in subsets(nx):
                    cases += 1
                    # 1. universal antecedent: broad premise = every sense
                    assert all(not amp(c, x) or Q[x] for x in X) == all(not c[i] or all(not s[i][x] or Q[x] for x in X) for i in I)
                    # 2. existential position: broad premise = some sense
                    assert any(amp(c, x) and Q[x] for x in X) == any(c[i] and any(s[i][x] and Q[x] for x in X) for i in I)
                    # 3. consequent: some sense gives the broad premise
                    some = any(c[i] and all(not Q[x] or s[i][x] for x in X) for i in I)
                    broad = all(not Q[x] or amp(c, x) for x in X)
                    assert not some or broad
                    broad_only += broad and not some
                # 4. «W does not give D»: exists x with W x and not D x
                for c2 in subsets(ni):
                    premise = any(amp(c, x) and not amp(c2, x) for x in X)
                    if all(not c[i] or c2[i] for i in I):
                        assert not premise
                    shares = any(c[i] and c2[i] for i in I)
                    every = all(not c[i] or not c2[j] or any(s[i][x] and not s[j][x] for x in X) for i in I for j in I)
                    if shares:
                        assert not every
                        shared_true += premise
    assert broad_only > 0 and shared_true > 0
    print(f"Words with several senses: {cases} cases; broad premise without any single sense in {broad_only}; "
          f"shared sense with the broad premise true in {shared_true}.")


LEAN_DICTIONARY = ROOT / "lean" / "Estudio_v61" / "Dictionary.lean"


def lean_joins():
    """The table `junta` of Dictionary.lean, as {(concept, lang): set of senses}."""
    rows = re.findall(r"^  \| \.(\w+), \.(\w+) => \[([^\]]*)\]", LEAN_DICTIONARY.read_text(encoding="utf-8"), re.M)
    return {(c, l): {x.strip().lstrip(".") for x in xs.split(",") if x.strip()} for c, l, xs in rows}


def check_lean_dictionary(rows):
    """The senses each word joins in Lean are exactly those of the register."""
    got = {(c.replace("State", "state"), l): v for (c, l), v in assigned(rows).items()}
    lean = lean_joins()
    assert lean == got, sorted(k for k in set(lean) | set(got) if lean.get(k) != got.get(k))
    print(f"Lean dictionary: {len(lean)} words agree with the register.")
    return got


def check_can_may_and_command(got):
    """poder_por_sentido: «ought implies can» and «being able does not give a right», by sense."""
    A = (0, 1)
    models = counter = 0
    readings = {l: got[("can", l)] for l in LANGS}
    readings["es, with permission"] = got[("can", "es")] | {"permitted"}  # everyday Spanish
    falls = set()
    for n in (1, 2):
        P, M = range(n), range(2)
        PA = [(j, x) for j in P for x in A]
        for d in subsets(len(PA)):
            debe = {pa for pa, b in zip(PA, d) if b}
            if any((j, x) in debe and (j, 1 - x) in debe for j, x in PA):
                continue
            for cb in subsets(2 * len(PA)):
                cumple = {(m,) + pa for (m, pa), b in zip(product(M, PA), cb) if b}
                puede = {pa for pa in PA if any((m,) + pa in cumple for m in M)}
                permite = {(j, x) for j, x in PA if (j, 1 - x) not in debe}
                for o in subsets(len(PA)):
                    otro = {pa for pa, b in zip(PA, o) if b}
                    models += 1
                    # 1. a coherent morality: every duty is «permitted»
                    assert debe <= permite
                    # 2. «ought implies can» rules out impossible duties only when «can» means «able»
                    for sense, holds in (("able", puede), ("permitted", permite), ("other", otro)):
                        if debe <= holds:
                            bad = any(pa in debe and pa not in puede for pa in PA)
                            assert sense != "able" or not bad
                            counter += bad and sense != "able"
                    # 3. broad reading of each language's word: an impossible duty survives
                    by_sense = {"able": puede, "permitted": permite}
                    for name, ss in readings.items():
                        broad = set().union(*(by_sense.get(s, otro) for s in ss))
                        if debe <= broad and not debe <= puede:
                            falls.add(name)
    assert counter > 0
    keeps = [l for l in LANGS if l not in falls]
    assert keeps == ["es", "zh"] and "es, with permission" in falls
    can = {l: got[("can", l)] for l in LANGS}
    able = {l: got[("able", l)] for l in LANGS}
    right = {l: got[("right", l)] for l in LANGS}
    others = [l for l in LANGS if l not in keeps]
    beyond_able = [l for l in LANGS if can[l] - {"able"}]
    assert beyond_able == others
    assert [l for l in LANGS if "permitted" in can[l]] == others
    within = [l for l in LANGS if able[l] <= right[l]]
    shared = [l for l in LANGS if able[l] & right[l]]
    assert within == [] and shared == others
    assert able["ca"] <= right["ca"] | {"able"}  # the alternative reading of dret 4 1
    print(f"Can, may and command: {models} models, {counter} with an impossible duty under another sense; "
          f"read broadly, «ought implies can» rules them out only in {keeps}; «able» within «right» in {within}; shared sense in {shared}.")



def covers(got, concept, sense):
    return [l for l in LANGS if sense in got[(concept, l)]]


def check_consciousness(got):
    """conciencia_por_sentido: care for every being «with consciousness», by sense and by language."""
    beings = list(product((False, True), repeat=4))  # feels, can pact, can cooperate, can follow norms
    sense = {"awareness": lambda b: b[0], "conscience": lambda b: b[3]}
    agent = lambda b: b[3]
    sentient_only = (True, False, False, False)
    by_feeling = {b for b in beings if b[0]}
    rules = [{b for b, x in zip(beings, bits) if x} for bits in product((False, True), repeat=len(beings))]
    covered = lambda ss, b: any(sense[x](b) for x in ss)
    protects = lambda ss, prot: all(b in prot for b in beings if covered(ss, b))
    left_out = 0
    for lang in LANGS:
        ss = got[("consciousness", lang)]
        assert ss <= set(sense), (lang, ss)
        assert protects(ss, by_feeling) == ("conscience" not in ss), lang
        for prot in rules:
            if protects(ss, prot):
                assert sentient_only in prot, lang
        assert protects(ss, set(beings))
        assert any(covered(ss, b) and not agent(b) for b in beings)
    for x in sense:
        left_out += sum(protects({x}, prot) and sentient_only not in prot for prot in rules)
        assert any(sense[x](b) and not agent(b) for b in beings) == (x == "awareness")
    assert left_out
    conscience = covers(got, "consciousness", "conscience")
    assert conscience == ["es", "ca", "fr"]
    print(f"Consciousness: {len(rules)} care rules; read with one sense, {left_out} leave the sentient being out; "
          f"care by feeling alone falls short of the broad reading in {conscience}.")


def silence_gives(fiable, acepta, objeta, consiente):
    """SilencioDa: if every reliable person who does not accept objects and nobody objects, all consent."""
    rule = all(not f or a or o for f, a, o in zip(fiable, acepta, objeta))
    return not (rule and not any(objeta)) or all(consiente)


def check_consent(got):
    """consentimiento_por_sentido: when silence gives consent, by sense and by language."""
    sense = {"accept": lambda a, o: a, "tolerate": lambda a, o: not o}
    open_sense = lambda a, o: False  # an open sense may be false for everyone
    cases = 0
    for n in (1, 2, 3):
        for fiable in subsets(n):
            for lang in LANGS + ("accept", "tolerate"):
                ss = {lang} if lang in sense else got[("consent", lang)]
                always = all(
                    silence_gives(fiable, acepta, objeta,
                                  [any(sense.get(x, open_sense)(a, o) for x in ss) for a, o in zip(acepta, objeta)])
                    for acepta, objeta in product(subsets(n), repeat=2))
                cases += 2 ** (2 * n)
                assert always == ("tolerate" in ss or all(fiable)), (lang, fiable)
    tolerate = covers(got, "consent", "tolerate")
    assert tolerate == ["ca", "fr"]
    assert all(got[("consent", l)] == {"accept"} for l in LANGS if l not in tolerate)
    print(f"Consent: {cases} groups; silence gives consent in every group exactly when «tolerate» is covered, "
          f"otherwise exactly when all are reliable; «consent» covers «tolerate» in {tolerate}.")


def check_authority(got):
    """autoridad_por_sentido: clashing titles, by sense of «authority»."""
    P = A = (0, 1)
    PPA = list(product(P, P, A))
    PA = list(product(P, A))
    clash_coherent = 0
    for t in subsets(len(PPA)):
        titulo = {x for x, b in zip(PPA, t) if b}
        clash = any((i, j, x) in titulo and (k, j, 1 - x) in titulo for i, k, j, x in product(P, P, P, A))
        for d in subsets(len(PA)):
            debe = {x for x, b in zip(PA, d) if b}
            coherent = not any((j, x) in debe and (j, 1 - x) in debe for j, x in PA)
            gives = all((j, x) in debe for _, j, x in titulo)
            assert not (gives and clash and coherent)
            clash_coherent += clash and coherent
    assert clash_coherent
    assert covers(got, "authority", "command") == [l for l in LANGS if l != "de"]
    assert covers(got, "authority", "prestige") == list(LANGS)
    print(f"Authority: clashing titles in a coherent morality in {clash_coherent} cases; "
          f"no sense of «command» in de.")


if __name__ == "__main__":
    check_words_with_several_senses()
    rows = check_dictionary_register()
    check_sense_tables(rows)
    check_premise_sentences(rows)
    got = check_lean_dictionary(rows)
    check_can_may_and_command(got)
    check_consciousness(got)
    check_consent(got)
    check_authority(got)
