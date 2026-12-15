# tpl3k-template-example

An example template for [tpl3k](https://github.com/pa-decarvalho/templator3000):
a small Python project that uses every feature a single template has.

```sh
tpl3k init git+https://github.com/pa-decarvalho/tpl3k-template-example.git
```

`.tpl3k/template.toml` holds the questions, computed values and file rules;
`files/` is what is generated.

| Feature | Where |
| --- | --- |
| A question of each type: `string` (with `validate`), `choice`, `bool`, `int`, `multichoice`, `list`, `table` | `[questions]` |
| A value worked out from the answers | `[computed]`: `package_name` |
| Values for the project's next templates | `[exports]` |
| Oldest tpl3k accepted | `min_tool_version` |
| A variable in a folder's name | `files/src/{{ package_name }}/` |
| A variable in a file's name | `files/tests/test_{{ package_name }}.py.j2` |
| A file generated on a condition | `when`: `cli.py`, with `use_click` |
| Conditions, loops and a macro in a file | `files/pyproject.toml.j2` |
| Rendered (`.j2`, [MiniJinja](https://github.com/mitsuhiko/minijinja)) or copied as is | `ci.yml` keeps its `${{ ... }}` |
| The executable bit | `files/scripts/run.sh.j2` |
| `merge`, the default strategy | `ci.yml`, `src/`, `tests/`, `run.sh` |
| `create-only`: written once | `README.md` |
| `overwrite`: always the template's | `files/scripts/check.sh` |
| `append`: a block in a file others write too | `.gitignore` |
| `deep-merge`: tables merged with other templates' | `pyproject.toml`, with `lists = "union"` |

Every question has a default, so the `init` above asks nothing. To choose
first (`README.md` is written only once), run `tpl3k init` alone, add this to
`.tpl3k/project.toml`, then `tpl3k sync`:

```toml
[[layers]]
src = "https://github.com/pa-decarvalho/tpl3k-template-example"
version = "^2.1"

[layers.answers]
project_name = "web-shop"
use_click = true
line_length = 88
ruff_rules = ["E", "F", "I"]
keywords = ["shop", "web"]
urls = { Homepage = "https://example.com" }
```

Several templates in one project:
[Several templates](https://github.com/pa-decarvalho/tpl3k/blob/main/docs/several-templates.md).

Releases are Git tags `vX.Y.Z`: a project's `version = "^2"` follows them,
`tpl3k outdated` and `tpl3k upgrade` move it.
