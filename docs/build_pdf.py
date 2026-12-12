# Builds a PDF from a Markdown file of docs/ (documentation.md by default)
# The Markdown is turned into an HTML page with the colors of the game, then Chrome or Edge prints it as a PDF
# Usage: python docs/build_pdf.py [file.md]   (the PDF gets the same name as the Markdown file)
# Needs Python 3 and Google Chrome or Microsoft Edge, no other package
import html
import pathlib
import re
import subprocess
import sys

DOCS_FOLDER = pathlib.Path(__file__).resolve().parent
DEFAULT_SOURCE = DOCS_FOLDER / "documentation.md"
FONT_FILE = DOCS_FOLDER / "site" / "assets" / "font" / "PixelOperator8.ttf"
BROWSERS = [
    r"C:\Program Files\Google\Chrome\Application\chrome.exe",
    r"C:\Program Files (x86)\Google\Chrome\Application\chrome.exe",
    r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
    r"C:\Program Files\Microsoft\Edge\Application\msedge.exe",
    "/usr/bin/google-chrome",
    "/usr/bin/chromium",
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
]

STYLE = """
@font-face { font-family: "Pixel"; src: url("%(font)s"); }
@page { size: A4; margin: 18mm 16mm 18mm 16mm;
  @bottom-right { content: counter(page); font: 9pt "Segoe UI", sans-serif; color: #5a6380; }
  @bottom-left { content: "CramptoGame · %(subtitle)s"; font: 9pt "Segoe UI", sans-serif; color: #5a6380; } }
@page cover { margin: 0; @bottom-right { content: none; } @bottom-left { content: none; } }
* { box-sizing: border-box; }
body { font: 10.5pt/1.5 "Segoe UI", "Helvetica Neue", Arial, sans-serif; color: #1c2340; margin: 0; }
.cover { page: cover; width: 210mm; height: 297mm; display: flex; flex-direction: column; justify-content: center; align-items: center;
  text-align: center; background: #141b33; color: #fff; margin: 0; padding: 20mm; page-break-after: always; }
h2#sommaire { page-break-before: avoid; margin-top: 8mm; }
.cover .paper { background: #f5f0e1; color: #1c2340; padding: 14mm 18mm; border-left: 6px solid #e88a8a;
  box-shadow: 6px 6px 0 #0a0f20; transform: rotate(-1.5deg); }
.cover h1 { font: 34pt "Pixel", monospace; margin: 0; }
.cover .subtitle { font: 13pt "Pixel", monospace; margin-top: 6mm; color: #3a4a8a; }
.cover .portraits { margin-top: 18mm; display: flex; gap: 6mm; }
.cover .portraits img { width: 22mm; height: 22mm; image-rendering: pixelated; background: #f5f0e1; padding: 2mm; }
.cover .meta { margin-top: 14mm; font-size: 10pt; color: #b8c2e0; }
h1 { font: 22pt "Pixel", monospace; }
h2 { font: 17pt "Pixel", monospace; color: #fff; background: #141b33; padding: 4mm 5mm; margin: 0 0 5mm;
  page-break-before: always; border-left: 6px solid #5ac7ff; }
h3 { font-size: 13pt; color: #141b33; border-bottom: 2px solid #5ac7ff; padding-bottom: 1mm; margin-top: 7mm;
  page-break-after: avoid; }
h4 { font-size: 11pt; color: #141b33; page-break-after: avoid; }
p { margin: 2mm 0 3mm; }
a { color: #1f5fbf; text-decoration: none; }
code { font: 9pt Consolas, monospace; background: #eef1f8; padding: 0 1mm; border-radius: 2px; }
pre { background: #141b33; color: #e6ebff; padding: 3mm 4mm; border-radius: 3px; font: 8.5pt/1.45 Consolas, monospace;
  white-space: pre-wrap; page-break-inside: avoid; }
pre code { background: none; color: inherit; padding: 0; font: inherit; }
blockquote { margin: 3mm 0; padding: 2mm 5mm; background: #f5f0e1; border-left: 5px solid #e88a8a; }
table { width: 100%%; border-collapse: collapse; margin: 3mm 0 5mm; font-size: 8.8pt; page-break-inside: auto; }
tr { page-break-inside: avoid; }
th { background: #141b33; color: #fff; text-align: left; padding: 1.6mm 2mm; font-weight: 600; }
td { padding: 1.4mm 2mm; border-bottom: 1px solid #d5dbea; vertical-align: top; }
tr:nth-child(even) td { background: #f4f6fb; }
figure { margin: 4mm 0 5mm; text-align: center; page-break-inside: avoid; }
figure img { max-width: 100%%; max-height: 105mm; border: 3px solid #141b33; border-radius: 3px; }
figcaption { font-size: 8.8pt; color: #5a6380; margin-top: 1mm; font-style: italic; }
hr { display: none; }
ul, ol { margin: 2mm 0 3mm; padding-left: 7mm; }
li { margin: 0.8mm 0; }
.toc-page ol { columns: 1; }
"""


def make_slug(text: str) -> str:
    # Same anchors as GitLab: lowercase, no punctuation, spaces become hyphens, no double hyphens
    text = re.sub(r"<[^>]+>", "", text).lower()
    text = re.sub(r"[^\w\- ]", "", text)
    text = text.replace(" ", "-")
    return re.sub(r"-{2,}", "-", text).strip("-")


def format_inline(text: str) -> str:
    # The code is put aside first, so that the stars and the brackets inside it are kept as they are
    codes = []

    def keep_code(match: re.Match) -> str:
        codes.append("<code>" + html.escape(match.group(1)) + "</code>")
        return "\x00%d\x00" % (len(codes) - 1)

    text = re.sub(r"`([^`]+)`", keep_code, text)
    text = html.escape(text, quote=False)
    text = re.sub(r"!\[([^\]]*)\]\(([^)]+)\)", r'<img src="\2" alt="\1">', text)
    text = re.sub(r"\[([^\]]+)\]\(([^)]+)\)", r'<a href="\2">\1</a>', text)
    text = re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", text)
    text = re.sub(r"(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?![\w*])", r"<em>\1</em>", text)
    return re.sub(r"\x00(\d+)\x00", lambda match: codes[int(match.group(1))], text)


def split_row(line: str) -> list:
    return [cell.strip() for cell in line.strip().strip("|").split("|")]


def convert(markdown: str) -> str:
    lines = markdown.split("\n")
    output = []
    index = 0
    while index < len(lines):
        line = lines[index]
        stripped = line.strip()
        if stripped == "" or stripped.startswith("<!--"):
            index += 1
            continue
        if stripped.startswith("```"):
            code = []
            index += 1
            while index < len(lines) and not lines[index].strip().startswith("```"):
                code.append(lines[index])
                index += 1
            output.append("<pre><code>" + html.escape("\n".join(code)) + "</code></pre>")
            index += 1
            continue
        heading = re.match(r"^(#{1,4}) (.*)$", stripped)
        if heading:
            level = len(heading.group(1))
            text = heading.group(2)
            output.append('<h%d id="%s">%s</h%d>' % (level, make_slug(text), format_inline(text), level))
            index += 1
            continue
        if stripped == "---":
            output.append("<hr>")
            index += 1
            continue
        image = re.match(r"^!\[([^\]]*)\]\(([^)]+)\)$", stripped)
        if image:
            output.append('<figure><img src="%s" alt="%s"><figcaption>%s</figcaption></figure>' % (
                image.group(2), html.escape(image.group(1)), html.escape(image.group(1))))
            index += 1
            continue
        if stripped.startswith("|"):
            rows = []
            while index < len(lines) and lines[index].strip().startswith("|"):
                rows.append(split_row(lines[index]))
                index += 1
            table = "<table><thead><tr>" + "".join("<th>%s</th>" % format_inline(cell) for cell in rows[0]) + "</tr></thead><tbody>"
            for row in rows[2:]:
                table += "<tr>" + "".join("<td>%s</td>" % format_inline(cell) for cell in row) + "</tr>"
            output.append(table + "</tbody></table>")
            continue
        if stripped.startswith(">"):
            quote = []
            while index < len(lines) and lines[index].strip().startswith(">"):
                quote.append(lines[index].strip()[1:].strip())
                index += 1
            paragraphs = "\n".join(quote).split("\n\n")
            output.append("<blockquote>" + "".join("<p>%s</p>" % format_inline(p.replace("\n", " ")) for p in paragraphs) + "</blockquote>")
            continue
        if re.match(r"^(- |\d+\. )", stripped):
            output.append(convert_list(lines, index))
            index = convert_list.next_index
            continue
        paragraph = []
        while index < len(lines) and lines[index].strip() != "" and not re.match(r"^(#|\||>|```|- |\d+\. |!\[)", lines[index].strip()):
            paragraph.append(lines[index].strip())
            index += 1
        output.append("<p>%s</p>" % format_inline(" ".join(paragraph)))
    return "\n".join(output)


def convert_list(lines: list, index: int) -> str:
    # A list with one level of sub list (lines indented by at least 2 spaces)
    is_ordered = re.match(r"^\d+\. ", lines[index].strip()) is not None
    tag = "ol" if is_ordered else "ul"
    items = []
    while index < len(lines):
        line = lines[index]
        if line.strip() == "":
            break
        indent = len(line) - len(line.lstrip())
        item = re.match(r"^(- |\d+\. )(.*)$", line.strip())
        if indent < 2 and item:
            items.append([item.group(2), []])
        elif indent >= 2 and item and items:
            items[-1][1].append(item.group(2))
        elif items:
            items[-1][0] += " " + line.strip()
        else:
            break
        index += 1
    convert_list.next_index = index
    result = "<%s>" % tag
    for text, sub_items in items:
        result += "<li>" + format_inline(text)
        if sub_items:
            result += "<ul>" + "".join("<li>%s</li>" % format_inline(sub) for sub in sub_items) + "</ul>"
        result += "</li>"
    return result + "</%s>" % tag


# A short document keeps its sections on the same page instead of starting each one on a new page
SHORT_STYLE = "h2 { page-break-before: auto; margin-top: 9mm; }"


def make_cover(subtitle: str, is_main: bool) -> str:
    portraits = "".join('<img src="site/assets/characters/character%d.png" alt="">' % number for number in range(1, 7))
    meta = "Règles, déroulé, personnages et documentation technique<br>" if is_main else ""
    return ('<section class="cover"><div class="paper"><h1>CramptoGame</h1>'
            '<div class="subtitle">%s</div></div>'
            '<div class="portraits">%s</div>'
            '<div class="meta">%sVersion de la branche Rework · décembre 2026</div></section>') % (html.escape(subtitle), portraits, meta)


def main() -> None:
    files = [argument for argument in sys.argv[1:] if not argument.startswith("--")]
    source = pathlib.Path(files[0]).resolve() if files else DEFAULT_SOURCE
    is_main = source == DEFAULT_SOURCE
    html_file = DOCS_FOLDER / (source.stem + "_print.html")
    pdf_file = source.with_suffix(".pdf")
    markdown = source.read_text(encoding="utf-8")
    # The first title is shown on the cover page: "# CramptoGame · Subtitle"
    title = re.search(r"^# (.*)$", markdown, re.MULTILINE)
    subtitle = title.group(1).split(" · ", 1)[-1] if title and " · " in title.group(1) else "Documentation du jeu"
    markdown = re.sub(r"^# .*\n", "", markdown, count=1)
    body = convert(markdown)
    style = STYLE % {"font": FONT_FILE.as_uri(), "subtitle": subtitle} + ("" if is_main else SHORT_STYLE)
    page = ('<!DOCTYPE html><html lang="fr"><head><meta charset="utf-8"><title>CramptoGame · %s</title>'
            "<style>%s</style></head><body>%s%s</body></html>") % (html.escape(subtitle), style, make_cover(subtitle, is_main), body)
    html_file.write_text(page, encoding="utf-8")
    if "--html-only" in sys.argv:
        print("HTML :", html_file)
        return
    browser = next((path for path in BROWSERS if pathlib.Path(path).exists()), None)
    if browser is None:
        sys.exit("Chrome or Edge was not found: open %s and print it as a PDF." % html_file.name)
    subprocess.run([browser, "--headless=new", "--disable-gpu", "--no-pdf-header-footer", "--allow-file-access-from-files",
                    "--print-to-pdf=" + str(pdf_file), html_file.as_uri()], check=True, capture_output=True)
    html_file.unlink()
    print("PDF :", pdf_file)


if __name__ == "__main__":
    main()
