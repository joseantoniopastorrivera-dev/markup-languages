<p align="center">
  <img src="docs/assets/header.svg" alt="Markup Languages: LMSGI, 1st year of DAM, web and XML" width="100%">
</p>

<p align="center"><b>Exercises, projects and mock exams in HTML5, CSS3, XML, DTD, XSD and XSLT.</b></p>

Coursework for Markup Languages and Information Management Systems (LMSGI), 1st year of DAM (Multiplatform Application Development).

```text
 +-----------+     +-----------+     +-----------+
 | XML data  | --> | DTD / XSD | --> |   XSLT    |
 | document  |     | validate  |     | transform |
 +-----------+     +-----------+     +-----------+
                                           |
                                           v
 +-----------+     +-----------+     +-----------+
 |  browser  | <-- | CSS3 page | <-- | HTML page |
 +-----------+     +-----------+     +-----------+
```

---

## Getting started

```powershell
gh repo clone joseantoniopastorrivera-dev/markup-languages
cd markup-languages
```

Open any `index.html` in a browser. Validate and transform the XML exercises with `xmllint` and `xsltproc` (libxml2 and libxslt):

```powershell
xmllint --noout --dtdvalid ecosistema-xml-xsd-xslt/ejercicio-1-dtd-xml/reglas.dtd ecosistema-xml-xsd-xslt/ejercicio-1-dtd-xml/datos.xml
xmllint --noout --schema ecosistema-xml-xsd-xslt/ejercicio-1-xsd-xml/reglas.xsd ecosistema-xml-xsd-xslt/ejercicio-1-xsd-xml/datos.xml
xsltproc ecosistema-xml-xsd-xslt/ejercicio-5-xslt/ejercicio5.xsl ecosistema-xml-xsd-xslt/ejercicio-5-xslt/ejercicio5.xml
```

---

## Blocks

| Folder | Content | Key principle |
| --- | --- | --- |
| `fundamentos-html5-css3/ejercicios-html/` | 12 HTML exercises: semantic structure, lists, tables, anchors, figures, forms, `details` and `dl` | Pick the element by meaning, not by look |
| `fundamentos-html5-css3/ejercicios-css/` | 12 CSS exercises: selectors, box model, Flexbox, Grid, positioning, media queries, variables, transitions and animations | Keep style out of the HTML |
| `fundamentos-html5-css3/proyectos/` | 10 websites (landings, services, catalogues, a calculator layout), most of them multi-page, and a set of proposed CSS exercises | Combine structure and style into a full site |
| `fundamentos-html5-css3/docs/` | Theory notes and cheat sheets for HTML5, CSS3, forms, Flexbox, Grid and media queries | Read the notes before the exercises |
| `ecosistema-xml-xsd-xslt/ejercicio-N-dtd-xml/` | 10 XML documents validated against an external or internal DTD | A well-formed document can still break its DTD |
| `ecosistema-xml-xsd-xslt/ejercicio-N-xsd-xml/` | 10 XML documents validated against an XSD | Types and restrictions catch bad data |
| `ecosistema-xml-xsd-xslt/xsd-xml-*/` | 2 XSD exercises: a contact form and an invoice | One schema per document type |
| `ecosistema-xml-xsd-xslt/ejercicio-xsd-caso-final-*/` | 4 XSD case studies: temperatures, records, orders and a streaming catalogue | Model the domain before the schema |
| `ecosistema-xml-xsd-xslt/ejercicio-N-xslt/` | 16 XSLT exercises whose stylesheets turn XML into HTML pages or new XML | Templates select, XPath navigates |
| `ecosistema-xml-xsd-xslt/simulacro-examen/` | 3 mock exams, each with XML, XSD and XSLT | Validate first, then transform |

---

## Continuous integration

Every pull request and every push to `main` runs:

| Workflow | Job | What it checks |
| --- | --- | --- |
| `exercises.yml` | HTML and CSS | `check_html_css.py`: closed tags, unique ids, in-page links, labels and CSS selectors that match the page |
| `exercises.yml` | XSLT | `transform_xslt.sh`: XSLT exercises 5 to 16 transform with `xsltproc` without errors |
| `markdown-lint.yml` | Markdown lint | Every Markdown file against `.markdownlint.jsonc` |

<details>
<summary><b>Run the checks locally</b></summary>

```powershell
python .github/scripts/check_html_css.py fundamentos-html5-css3/ejercicios-html fundamentos-html5-css3/ejercicios-css
bash .github/scripts/transform_xslt.sh
npx markdownlint-cli2 "**/*.md"
```

`transform_xslt.sh` needs `xsltproc` on the path.

</details>

---

## Standards

| Area | Standards |
| --- | --- |
| Web | HTML5, CSS3 (Flexbox and Grid) |
| XML | XML, DTD (Document Type Definition), XSD (XML Schema Definition) |
| Transformation | XSLT (Extensible Stylesheet Language Transformations) and XPath |

---

## Maintainer

| | Name | GitHub | Role |
| --- | --- | --- | --- |
| <img src="https://github.com/joseantoniopastorrivera-dev.png?size=120" width="60" height="60" alt="José Antonio Pastor Rivera"> | **José Antonio Pastor Rivera** | [@joseantoniopastorrivera-dev](https://github.com/joseantoniopastorrivera-dev) | Creator |

&copy; 2025-2026 José Antonio Pastor Rivera, IES Isidra de Guzmán (DAM).
