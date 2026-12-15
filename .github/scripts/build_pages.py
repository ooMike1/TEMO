#!/usr/bin/env python3
"""Build localized static pages and social preview cards from the files listed in PAGES."""

from __future__ import annotations

import html
import json
import re
import shutil
import subprocess
import sys
import unicodedata
from collections import Counter
from pathlib import Path

import cairo
import gi

gi.require_version("Pango", "1.0")
gi.require_version("PangoCairo", "1.0")
from gi.repository import Pango, PangoCairo  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
REPO_URL = "https://github.com/ooMike1/etica-comprobable"
SITE_URL = "https://oomike1.github.io/etica-comprobable"
CITATION = (ROOT / "CITATION.cff").read_text(encoding="utf-8")


def cff(key: str) -> str:
    return re.search(rf'^[\s-]*{key}:\s*"?([^"\n]+)"?', CITATION, re.M).group(1)


AUTHOR = f"{cff('given-names')} {cff('family-names')}"
RELEASED = cff("date-released")

# Language code, Open Graph locale, and Pango language.
LANGS = [
    ("en", "en_US", "en"),
    ("es", "es_ES", "es"),
    ("ca", "ca_ES", "ca"),
    ("zh", "zh_CN", "zh-cn"),
    ("fr", "fr_FR", "fr"),
    ("de", "de_DE", "de"),
    ("ja", "ja_JP", "ja"),
    ("pt", "pt_BR", "pt"),
    ("ru", "ru_RU", "ru"),
    ("hi", "hi_IN", "hi"),
    ("id", "id_ID", "id"),
    ("ar", "ar_AR", "ar"),
    ("sw", "sw_KE", "sw"),
    ("ha", "ha_NG", "ha"),
    ("am", "am_ET", "am"),
]
RTL = {"ar"}
# Source file, without its language, and folder where it is published.
PAGES = [
    ("README", ""),
    ("SYNTHESIS", "synthesis/"),
    ("STATE", "state/"),
    ("RELIGION", "religion/"),
]


def source(stem: str, lang: str) -> str:
    return f"{stem}.md" if lang == "en" else f"{stem}.{lang}.md"


# Only the translations that exist are published; links to the others go to GitHub.
PUBLISHED = {
    source(stem, lang): f"{lang}/{folder}"
    for stem, folder in PAGES
    for lang, _, _ in LANGS
    if (ROOT / source(stem, lang)).exists()
}

CSS = """\
:root {
  color-scheme: light dark;
  --bg: #fafaf8; --fg: #1b1f24; --muted: #57606a; --accent: #8a5a00;
  --link: #0b57d0; --border: #e2e5e9; --code: #f0f2f5;
}
@media (prefers-color-scheme: dark) {
  :root {
    --bg: #0f172a; --fg: #e2e8f0; --muted: #94a3b8; --accent: #e5b95c;
    --link: #7dd3fc; --border: #25324a; --code: #1e293b;
  }
}
* { box-sizing: border-box; }
body {
  margin: 0; background: var(--bg); color: var(--fg);
  font: 17px/1.65 system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
}
main { max-width: 780px; margin: 0 auto; padding: 2rem 1.25rem 4rem; }
.topbar {
  display: flex; justify-content: flex-end; margin-bottom: 1rem;
  font-size: 0.9rem;
}
.topbar a {
  display: inline-block; padding: 0.35rem 0.85rem; border-radius: 999px;
  border: 1px solid var(--border); text-decoration: none; color: var(--fg);
}
.topbar a:hover { border-color: var(--accent); color: var(--accent); }
h1 { font-size: 1.95rem; line-height: 1.25; margin: 0 0 0.75rem; }
h2 {
  font-size: 1.35rem; line-height: 1.3; margin: 2.2rem 0 0.75rem;
  padding-bottom: 0.35rem; border-bottom: 1px solid var(--border);
}
h3 { font-size: 1.08rem; margin: 1.5rem 0 0.5rem; }
a { color: var(--link); text-underline-offset: 2px; }
p, ul, ol { margin: 0 0 1rem; }
ul, ol { padding-inline-start: 1.45rem; }
li { margin: 0.35rem 0; }
li > ul { margin-top: 0.35rem; margin-bottom: 0.35rem; }
code {
  font: 0.9em/1.4 ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
  background: var(--code); padding: 0.12em 0.35em; border-radius: 4px;
}
pre {
  background: var(--code); padding: 1rem 1.15rem; border-radius: 8px;
  overflow-x: auto; border: 1px solid var(--border);
}
pre code { background: none; padding: 0; }
"""


def hreflangs(folder: str) -> list[tuple[str, str]]:
    """Language and URL of every published version of a page, then the default one."""
    links = [
        (c, f"{SITE_URL}/{c}/{folder}")
        for c, _, _ in LANGS
        if f"{c}/{folder}" in PUBLISHED.values()
    ]
    return links + [("x-default", f"{SITE_URL}/en/{folder}")]


def last_modified(filename: str) -> str:
    """Date of the last commit that changed a file, or the release date without history."""
    try:
        out = subprocess.run(
            ["git", "log", "-1", "--format=%cs", "--", filename],
            cwd=ROOT, capture_output=True, text=True, check=True,
        ).stdout.strip()
    except (OSError, subprocess.CalledProcessError):
        out = ""
    return out or RELEASED


def write_sitemap(out_root: Path, pages: list[tuple[str, str, str]]) -> None:
    entries = []
    for page, folder, modified in pages:
        alts = "".join(
            f'\n    <xhtml:link rel="alternate" hreflang="{c}" href="{u}"/>'
            for c, u in hreflangs(folder)
        )
        entries.append(
            f"  <url>\n    <loc>{SITE_URL}/{page}</loc>\n    <lastmod>{modified}</lastmod>{alts}\n  </url>"
        )
    (out_root / "sitemap.xml").write_text(
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" '
        'xmlns:xhtml="http://www.w3.org/1999/xhtml">\n'
        + "\n".join(entries)
        + "\n</urlset>\n",
        encoding="utf-8",
    )


def esc_attr(text: str) -> str:
    return html.escape(text, quote=False).replace('"', "&quot;")


def strip_markdown(text: str) -> str:
    text = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", text)
    return text.replace("**", "").replace("*", "").replace("`", "").strip()


def first_sentence(text: str) -> str:
    m = re.search(r"^(.*?(?:\.(?=\s|$)|[。።।]))", text)
    return m.group(1).strip() if m else text.strip()


def parse_meta(md: str) -> tuple[str, str, str, str, str]:
    lines = md.splitlines()
    h1 = next(l[2:].strip() for l in lines if l.startswith("# "))
    if " · " in h1:
        title, subtitle = h1.split(" · ", 1)
    else:
        title, subtitle = h1, ""
    ver_match = re.search(r"\*\*(v[\d.]+)\*\*", md)
    version = ver_match.group(1) if ver_match else ""
    paras = [p.strip() for p in re.split(r"\n\s*\n", md) if p.strip()]
    summary = first_sentence(strip_markdown(paras[2])) if len(paras) > 2 else ""
    return h1, title, subtitle, version, summary


def rewrite_url(href: str, rel_prefix: str) -> str:
    if href.startswith(("http://", "https://", "#")):
        return href
    base, sep, frag = href.partition("#")
    if base in PUBLISHED:
        return f"{rel_prefix}{PUBLISHED[base]}{sep}{frag}"
    return f"{REPO_URL}/blob/main/{href.lstrip('./')}"


def render_inline(text: str, rel_prefix: str) -> str:
    codes: list[str] = []
    links: list[str] = []

    def save_code(m: re.Match[str]) -> str:
        codes.append(f"<code>{html.escape(m.group(1))}</code>")
        return f"\x00C{len(codes) - 1}\x00"

    def save_link(m: re.Match[str]) -> str:
        label = render_inline(m.group(1), rel_prefix)
        href = html.escape(rewrite_url(m.group(2), rel_prefix), quote=True)
        links.append(f'<a href="{href}">{label}</a>')
        return f"\x00L{len(links) - 1}\x00"

    masked = re.sub(r"`([^`]+)`", save_code, text)
    masked = re.sub(r"\[([^\]]+)\]\(([^)]+)\)", save_link, masked)
    rendered = render_emphasis(masked)
    for i, link_html in enumerate(links):
        rendered = rendered.replace(f"\x00L{i}\x00", link_html)
    for i, code_html in enumerate(codes):
        rendered = rendered.replace(f"\x00C{i}\x00", code_html)
    return rendered


def render_emphasis(text: str) -> str:
    escaped = html.escape(text)
    escaped = re.sub(r"\*\*([^*]+)\*\*", r"<strong>\1</strong>", escaped)
    escaped = re.sub(r"\*([^*]+)\*", r"<em>\1</em>", escaped)
    return escaped


def heading_id(text: str) -> str:
    """Name a section as GitHub does, so that links to it work in both places."""
    slug = strip_markdown(text).lower().replace(" ", "-")
    return "".join(c for c in slug if c in "-_" or unicodedata.category(c)[0] in "LNM")


def render_markdown(md: str, rel_prefix: str) -> str:
    lines = md.splitlines()
    ids: Counter[str] = Counter()
    out: list[str] = []
    i = 0
    n = len(lines)

    while i < n:
        line = lines[i]
        if not line.strip():
            i += 1
            continue

        if line.startswith("```"):
            i += 1
            code_lines: list[str] = []
            while i < n and not lines[i].startswith("```"):
                code_lines.append(lines[i])
                i += 1
            i += 1
            out.append(f"<pre><code>{html.escape(chr(10).join(code_lines))}</code></pre>")
            continue

        hm = re.match(r"^(#{1,3})\s+(.*)$", line)
        if hm:
            lvl, text = len(hm.group(1)), hm.group(2).strip()
            name = heading_id(text)
            anchor = f"{name}-{ids[name]}" if ids[name] else name
            ids[name] += 1
            out.append(f'<h{lvl} id="{anchor}">{render_inline(text, rel_prefix)}</h{lvl}>')
            i += 1
            continue

        if re.match(r"^\d+\.\s+", line):
            out.append("<ol>")
            while i < n and re.match(r"^\d+\.\s+", lines[i]):
                item = re.sub(r"^\d+\.\s+", "", lines[i])
                out.append(f"<li>{render_inline(item, rel_prefix)}</li>")
                i += 1
            out.append("</ol>")
            continue

        if line.startswith("- "):
            out.append("<ul>")
            while i < n and lines[i].startswith("- "):
                item = render_inline(lines[i][2:], rel_prefix)
                i += 1
                sub_items: list[str] = []
                while i < n and re.match(r"^  +- ", lines[i]):
                    sub_text = re.sub(r"^  +- ", "", lines[i])
                    sub_items.append(f"<li>{render_inline(sub_text, rel_prefix)}</li>")
                    i += 1
                if sub_items:
                    out.append(f"<li>{item}<ul>{''.join(sub_items)}</ul></li>")
                else:
                    out.append(f"<li>{item}</li>")
            out.append("</ul>")
            continue

        para: list[str] = []
        while (
            i < n
            and lines[i].strip()
            and not lines[i].startswith(("#", "```", "- "))
            and not re.match(r"^\d+\.\s+", lines[i])
        ):
            para.append(lines[i].strip())
            i += 1
        out.append(f"<p>{render_inline(' '.join(para), rel_prefix)}</p>")

    return "\n".join(out)


def draw_text(
    ctx: cairo.Context,
    text: str,
    x: float,
    y: float,
    width: int,
    font: str,
    color: tuple[float, float, float],
    pango_lang: str,
    line_spacing: float = 1.28,
    align: Pango.Alignment = Pango.Alignment.LEFT,
) -> float:
    layout = PangoCairo.create_layout(ctx)
    layout.set_width(int(width * Pango.SCALE))
    layout.set_wrap(Pango.WrapMode.WORD_CHAR)
    layout.set_alignment(align)
    layout.set_line_spacing(line_spacing)
    layout.set_font_description(Pango.FontDescription.from_string(font))
    attrs = Pango.AttrList()
    attrs.insert(Pango.attr_language_new(Pango.Language.from_string(pango_lang)))
    layout.set_attributes(attrs)
    layout.set_text(text, -1)

    ctx.save()
    ctx.set_source_rgb(*color)
    ctx.move_to(x, y)
    PangoCairo.show_layout(ctx, layout)
    ctx.restore()
    _, logical = layout.get_pixel_extents()
    return float(logical.height)


def render_card(
    out_path: Path,
    title: str,
    subtitle: str,
    version: str,
    summary: str,
    pango_lang: str,
) -> None:
    w, h = 1200, 630
    surface = cairo.ImageSurface(cairo.FORMAT_ARGB32, w, h)
    ctx = cairo.Context(surface)

    # Background gradient
    bg = cairo.LinearGradient(0, 0, w, h)
    bg.add_color_stop_rgb(0.0, 0.059, 0.090, 0.165)   # #0f172a
    bg.add_color_stop_rgb(1.0, 0.118, 0.161, 0.231)   # #1e293b
    ctx.set_source(bg)
    ctx.paint()

    # Subtle decorative accent arc on right
    ctx.save()
    ctx.set_source_rgba(0.898, 0.725, 0.361, 0.06)
    ctx.arc(1120, 110, 320, 0, 6.283185)
    ctx.fill()
    ctx.restore()

    # Left vertical gold stripe
    stripe = cairo.LinearGradient(0, 0, 0, h)
    stripe.add_color_stop_rgb(0.0, 0.910, 0.761, 0.420)
    stripe.add_color_stop_rgb(1.0, 0.710, 0.510, 0.176)
    ctx.set_source(stripe)
    ctx.rectangle(0, 0, 12, h)
    ctx.fill()

    pad_x = 84
    content_w = w - 2 * pad_x
    y = 66.0

    # Version pill
    if version:
        pill_h = 38
        pill_w = 104
        ctx.save()
        ctx.set_source_rgba(0.898, 0.725, 0.361, 0.16)
        r = 19
        ctx.new_sub_path()
        ctx.arc(pad_x + pill_w - r, y + r, r, -1.5708, 1.5708)
        ctx.arc(pad_x + r, y + r, r, 1.5708, 4.7124)
        ctx.close_path()
        ctx.fill_preserve()
        ctx.set_source_rgba(0.898, 0.725, 0.361, 0.45)
        ctx.set_line_width(1.5)
        ctx.stroke()
        ctx.restore()
        draw_text(
            ctx,
            version,
            pad_x,
            y + 7,
            pill_w,
            "Noto Sans Bold 15",
            (0.937, 0.808, 0.510),
            "en",
            1.0,
            Pango.Alignment.CENTER,
        )
        y += pill_h + 26

    # Main title
    title_h = draw_text(
        ctx,
        title,
        pad_x,
        y,
        content_w,
        "Noto Sans Bold 44",
        (0.973, 0.980, 0.988),
        pango_lang,
        1.15,
    )
    y += title_h + 14

    # Subtitle
    if subtitle:
        sub_h = draw_text(
            ctx,
            subtitle,
            pad_x,
            y,
            content_w,
            "Noto Sans SemiBold 24",
            (0.898, 0.725, 0.361),
            pango_lang,
            1.25,
        )
        y += sub_h + 28

    # Short gold rule
    ctx.set_source_rgba(0.898, 0.725, 0.361, 0.55)
    ctx.rectangle(pad_x, y, 72, 3)
    ctx.fill()
    y += 28

    # Summary paragraph (keep numbers and "Lean 4" glued to their following token)
    draw_text(
        ctx,
        re.sub(r"\b(Lean|\d+) (?=\S)", "\\1\u00a0", summary),
        pad_x,
        y,
        content_w,
        "Noto Sans 19",
        (0.820, 0.855, 0.902),
        pango_lang,
        1.42,
    )

    # Bottom-right neutral footer (keeps bottom-left clear for X's domain badge)
    draw_text(
        ctx,
        "Lean 4 · Python · ooMike1",
        pad_x,
        h - 56,
        content_w,
        "Noto Sans Medium 14",
        (0.580, 0.639, 0.722),
        "en",
        1.0,
        Pango.Alignment.RIGHT,
    )

    out_path.parent.mkdir(parents=True, exist_ok=True)
    surface.write_to_png(str(out_path))


def build_page(
    out_dir: Path,
    lang: str,
    locale: str,
    filename: str,
    h1: str,
    site_name: str,
    summary: str,
    body_html: str,
    page_url: str,
    image_url: str,
    folder: str,
    version: str,
    modified: str,
) -> None:
    alternates = [
        f'  <link rel="alternate" hreflang="{c}" href="{u}">' for c, u in hreflangs(folder)
    ]
    # Structured data for search engines, and the tags Google Scholar reads.
    ld = json.dumps(
        {
            "@context": "https://schema.org",
            "@type": "ScholarlyArticle",
            "headline": h1,
            "description": summary,
            "inLanguage": lang,
            "url": page_url,
            "image": image_url,
            "version": version,
            "author": {"@type": "Person", "name": AUTHOR, "url": REPO_URL.rsplit("/", 1)[0]},
            "datePublished": RELEASED,
            "dateModified": modified,
            "license": "https://creativecommons.org/licenses/by/4.0/",
            "isAccessibleForFree": True,
            "isPartOf": {"@type": "WebSite", "name": site_name, "url": f"{SITE_URL}/en/"},
        },
        ensure_ascii=False,
    ).replace("</", "<\\/")
    gh_url = REPO_URL if filename == "README.md" else f"{REPO_URL}/blob/main/{filename}"
    t = esc_attr(h1)
    d = esc_attr(summary)
    s = esc_attr(site_name)
    u = esc_attr(page_url)
    img = esc_attr(image_url)

    doc = f"""<!doctype html>
<html lang="{lang}" dir="{'rtl' if lang in RTL else 'ltr'}">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{html.escape(h1, quote=False)}</title>
  <meta name="description" content="{d}">
  <link rel="canonical" href="{u}">
{chr(10).join(alternates)}
  <meta name="citation_title" content="{t}">
  <meta name="citation_author" content="{esc_attr(AUTHOR)}">
  <meta name="citation_publication_date" content="{RELEASED.replace("-", "/")}">
  <meta name="citation_language" content="{lang}">
  <script type="application/ld+json">{ld}</script>
  <meta property="og:type" content="website">
  <meta property="og:site_name" content="{s}">
  <meta property="og:locale" content="{locale}">
  <meta property="og:url" content="{u}">
  <meta property="og:title" content="{t}">
  <meta property="og:description" content="{d}">
  <meta property="og:image" content="{img}">
  <meta property="og:image:type" content="image/png">
  <meta property="og:image:width" content="1200">
  <meta property="og:image:height" content="630">
  <meta property="og:image:alt" content="{t}">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="{t}">
  <meta name="twitter:description" content="{d}">
  <meta name="twitter:image" content="{img}">
  <meta name="twitter:image:alt" content="{t}">
  <style>
{CSS}  </style>
</head>
<body>
  <main>
    <div class="topbar"><a href="{html.escape(gh_url, quote=True)}">GitHub ↗</a></div>
    <article>
{body_html}
    </article>
  </main>
</body>
</html>
"""
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "index.html").write_text(doc, encoding="utf-8")


def main() -> None:
    out_root = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "_site"
    out_root.mkdir(parents=True, exist_ok=True)
    (out_root / ".nojekyll").write_text("", encoding="utf-8")
    # Files served as they are, such as search engine verification and IndexNow keys.
    if (ROOT / ".github/site").is_dir():
        shutil.copytree(ROOT / ".github/site", out_root, dirs_exist_ok=True)
    sitemap: list[tuple[str, str, str]] = []

    for lang, locale, pango_lang in LANGS:
        for stem, folder in PAGES:
            filename = source(stem, lang)
            if filename not in PUBLISHED:
                continue
            md = (ROOT / filename).read_text(encoding="utf-8")
            h1, title, subtitle, version, summary = parse_meta(md)
            if not folder:
                site_name = title
            page = PUBLISHED[filename]
            modified = last_modified(filename)
            sitemap.append((page, folder, modified))
            render_card(
                out_root / page / "card.png", title, subtitle, version, summary, pango_lang
            )
            # English is also published at the root of the site, with its canonical URL under en/.
            for path in (page, folder) if lang == "en" else (page,):
                build_page(
                    out_root / path,
                    lang,
                    locale,
                    filename,
                    h1,
                    site_name,
                    summary,
                    render_markdown(md, "../" * path.count("/")),
                    f"{SITE_URL}/{page}",
                    f"{SITE_URL}/{page}card.png",
                    folder,
                    version,
                    modified,
                )
    write_sitemap(out_root, sitemap)


if __name__ == "__main__":
    main()
