# tpl3k-template-example

An example template for [tpl3k](https://github.com/pa-decarvalho/templator3000):
a small Python project that uses every feature a single template has.

```sh
tpl3k --trust init git+https://github.com/pa-decarvalho/tpl3k-template-example.git
```

`--trust`: it runs a command after the first sync, `git init`, and one at an
upgrade (its `[[migrations]]` and `[[hooks]]`). Without it, tpl3k shows them
and writes nothing.

`.tpl3k/template.toml` holds the questions, variables and file rules,
with `.tpl3k/template.d/` for the services and the refused answers;
`template/` is what is generated.

| Feature | Where |
| --- | --- |
| A question of each type: `string` (with `validate`), `choice`, `bool`, `int`, `multichoice`, `list`, `table` | `[questions]` |
| Values never asked: a plain one, one worked out from the answers | `[variables]`: `build_requires`, `package_name` |
| A choice shown by its label, its value kept | `ruff_rules`: `{ value = "E", label = "E: pycodestyle errors" }` |
| An example in the empty field; an answer written in the editor | `placeholder`: `author`; `multiline`: `description` |
| A question asked only on a condition | `when`: `docs_title`, with `use_docs` |
| Answers that do not go together | `[[checks]]`, in `template.d/checks.toml`: a project named `click` that uses Click |
| Values for the project's next templates | `[exports]` |
| Oldest tpl3k accepted | `min_tool_version` |
| Messages after the first sync and after an upgrade | `message_after_generate`, `message_after_upgrade` |
| Commands between two releases: a file renamed in 2.5.0 | `[[migrations]]`: `scripts/run.sh` to `scripts/start.sh` |
| A command after the first sync | `[[hooks]]`: `git init`, `on = "generate"` |
| The manifest in several files | `.tpl3k/template.d/` |
| A variable in a folder's name | `template/src/{{ package_name }}/` |
| A variable in a file's name | `template/tests/test_{{ package_name }}.py.j2` |
| One folder per item of a list | `template/services/{% for service in services %}{{ service }}{% endfor %}/` |
| One file per item | `template/deploy/{% for environment in environments %}{{ environment }}.yaml{% endfor %}.j2` |
| One file per item, with a filter | `for`: `services/{{ service }}/README.md`, not for `legacy` |
| A folder generated on a condition, in its name | `template/{% if use_docs %}docs{% endif %}/` |
| A file generated on a condition | `when`: `cli.py`, with `use_click` |
| Conditions, loops and a macro in a file | `template/pyproject.toml.j2` |
| A part several files include, never generated itself | `.tpl3k/includes/greeting.j2`, in `__main__.py` and `cli.py` |
| Macros several files import | `.tpl3k/includes/python.j2`: `docstring`, in `__init__.py` and the services' `main.py` |
| A list or a text with its quotes: `tojson` | `keywords`, `ruff_rules` and `urls` in `pyproject.toml.j2` |
| Rendered (`.j2`, [MiniJinja](https://github.com/mitsuhiko/minijinja)) or copied as is | `ci.yml` keeps its `${{ ... }}` |
| The executable bit | `template/scripts/start.sh.j2` |
| `merge`, the default strategy | `ci.yml`, `src/`, `tests/`, `start.sh` |
| A rule for several files, with an exception | `[files."scripts/*"]`, then `scripts/start.sh` |
| `create-only`: written once | `README.md` |
| `overwrite`: always the template's | `template/scripts/check.sh` |
| `append`: a block in a file others write too | `.gitignore` |
| `deep-merge`: tables merged with other templates' | `pyproject.toml`, with `lists = "union"` |

The `init` above asks every question, its default filled in: Enter keeps
it, and only an answer that differs goes to the manifest. To answer in a
file instead (`README.md` is written only once), add `--no-sync` to it, set
the answers in `.tpl3k/project.toml`, then `tpl3k sync`. Or answer on the
command line, `-a <key>=<value>` or `--answers-file <toml>`:

```sh
tpl3k --trust init git+https://github.com/pa-decarvalho/tpl3k-template-example.git -a project_name=web-shop -a use_click=true
```

In the manifest, for example, the whole file:

```toml
[[layers]]
src = "https://github.com/pa-decarvalho/tpl3k-template-example"
version = "^2.3"

[layers.answers]
project_name = "web-shop"
author = "Jane Doe"
use_click = true
line_length = 88
ruff_rules = ["E", "F", "I"]
keywords = ["shop", "web"]
services = ["api", "legacy"]
environments = ["dev", "prod"]
use_docs = true
urls = { Homepage = "https://example.com" }
```

Several templates in one project:
[Several templates](https://github.com/pa-decarvalho/tpl3k/blob/main/docs/several-templates.md).

It needs tpl3k 0.14 or later (0.15 asks every question); the last release
for an older one: `v2.6.0` for 0.13, `v2.5.0` for 0.12, `v2.4.0` for 0.11, `v2.3.0` for 0.10, `v2.2.0` for 0.8 and 0.9,
`v2.1.0` for 0.7.

Releases are Git tags `vX.Y.Z`: a project's `version = "^2"` follows them,
`tpl3k outdated` and `tpl3k upgrade` move it.
