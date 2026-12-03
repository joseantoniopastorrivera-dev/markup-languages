"""Static checks for the HTML and CSS exercises (standard library only).

HTML, for every index.html under the given folders:
  - every element is closed in the right order (void elements excepted);
  - every id is unique;
  - every in-page link (href="#x") and every <label for="x"> points to an id.
CSS, for every stylesheet an index.html links with <link rel="stylesheet">:
  - braces and comments are balanced;
  - every .class and #id in a selector appears in that HTML page.

Usage: python .github/scripts/check_html_css.py DIR [DIR ...]
"""

import re
import sys
from html.parser import HTMLParser
from pathlib import Path

VOID_ELEMENTS = {
    "area", "base", "br", "col", "embed", "hr", "img", "input",
    "link", "meta", "source", "track", "wbr",
}
# At-rules whose body holds rules with selectors; other at-rules
# (@keyframes, @font-face, @page) hold no selectors and are skipped.
NESTING_AT_RULES = ("@media", "@supports", "@layer", "@container")
CLASS_RE = re.compile(r"\.(-?[_a-zA-Z][\w-]*)")
ID_RE = re.compile(r"#(-?[_a-zA-Z][\w-]*)")


class PageParser(HTMLParser):
    """Collect structure errors, ids, classes, links and stylesheets."""

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.errors = []
        self.stack = []
        self.ids = {}
        self.classes = set()
        self.fragment_links = []
        self.label_targets = []
        self.stylesheets = []

    def handle_starttag(self, tag, attrs):
        self._collect(tag, dict(attrs))
        if tag not in VOID_ELEMENTS:
            self.stack.append((tag, self.getpos()[0]))

    def handle_startendtag(self, tag, attrs):
        # <br/> or <circle/> in inline SVG: opens and closes at once
        self._collect(tag, dict(attrs))

    def handle_endtag(self, tag):
        line = self.getpos()[0]
        if tag in VOID_ELEMENTS:
            self.errors.append(f"line {line}: </{tag}> closes a void element")
        elif not self.stack:
            self.errors.append(f"line {line}: </{tag}> has no opening tag")
        elif self.stack[-1][0] != tag:
            open_tag, open_line = self.stack[-1]
            self.errors.append(
                f"line {line}: </{tag}> closes <{open_tag}> opened on line {open_line}"
            )
            # Recover: drop up to the matching tag if it is open
            if any(name == tag for name, _ in self.stack):
                while self.stack.pop()[0] != tag:
                    pass
        else:
            self.stack.pop()

    def _collect(self, tag, attrs):
        line = self.getpos()[0]
        if attrs.get("id"):
            element_id = attrs["id"]
            if element_id in self.ids:
                self.errors.append(
                    f"line {line}: duplicate id '{element_id}' "
                    f"(first on line {self.ids[element_id]})"
                )
            else:
                self.ids[element_id] = line
        self.classes.update((attrs.get("class") or "").split())
        href = attrs.get("href") or ""
        if tag == "a" and href.startswith("#") and href != "#":
            self.fragment_links.append((href[1:], line))
        if tag == "label" and attrs.get("for"):
            self.label_targets.append((attrs["for"], line))
        if tag == "link" and "stylesheet" in (attrs.get("rel") or "").split():
            self.stylesheets.append(attrs.get("href") or "")


def check_html(path):
    parser = PageParser()
    parser.feed(path.read_text(encoding="utf-8"))
    parser.close()
    errors = list(parser.errors)
    for tag, line in parser.stack:
        errors.append(f"line {line}: <{tag}> is never closed")
    for target, line in parser.fragment_links:
        if target not in parser.ids:
            errors.append(f"line {line}: link to '#{target}' has no matching id")
    for target, line in parser.label_targets:
        if target not in parser.ids:
            errors.append(f"line {line}: <label for='{target}'> has no matching id")
    return parser, errors


def split_rules(css):
    """Return the top-level (prelude, body) pairs of a CSS text."""
    rules, depth, start, body_start = [], 0, 0, 0
    for i, char in enumerate(css):
        if char == "{":
            if depth == 0:
                prelude, body_start = css[start:i].strip(), i + 1
            depth += 1
        elif char == "}":
            depth -= 1
            if depth < 0:
                raise ValueError("unmatched '}'")
            if depth == 0:
                rules.append((prelude, css[body_start:i]))
                start = i + 1
    if depth != 0:
        raise ValueError("unclosed '{'")
    return rules


def selectors(css):
    """Yield every selector prelude, entering @media-like blocks."""
    for prelude, body in split_rules(css):
        if prelude.startswith(NESTING_AT_RULES):
            yield from selectors(body)
        elif not prelude.startswith("@"):
            yield prelude


def check_css(path, page):
    text = path.read_text(encoding="utf-8")
    if text.count("/*") != text.count("*/"):
        return ["unbalanced comment markers"]
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    text = re.sub(r"\"[^\"]*\"|'[^']*'", '""', text)  # strings may hold { or #
    errors = []
    try:
        preludes = list(selectors(text))
    except ValueError as error:
        return [str(error)]
    for prelude in preludes:
        prelude = re.sub(r"\[[^\]]*\]", "", prelude)  # [href$=".pdf"] holds dots
        for name in CLASS_RE.findall(prelude):
            if name not in page.classes:
                errors.append(f"selector '{prelude}': class '{name}' is not in the HTML")
        for name in ID_RE.findall(prelude):
            if name not in page.ids:
                errors.append(f"selector '{prelude}': id '{name}' is not in the HTML")
    return errors


def main(folders):
    pages = sorted(page for folder in folders for page in Path(folder).rglob("index.html"))
    if not pages:
        print("No index.html found")
        return 1
    failed = 0
    for page_path in pages:
        page, errors = check_html(page_path)
        report = [(page_path, errors)]
        for href in page.stylesheets:
            css_path = page_path.parent / href
            if not css_path.is_file():
                report.append((css_path, ["stylesheet linked from index.html is missing"]))
            else:
                report.append((css_path, check_css(css_path, page)))
        for path, path_errors in report:
            print(f"{'ok  ' if not path_errors else 'FAIL'} {path.as_posix()}")
            for error in path_errors:
                print(f"     {error}")
            failed += bool(path_errors)
    print(f"{failed} file(s) with errors" if failed else "All HTML and CSS checks passed")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
