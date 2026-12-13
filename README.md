# tpl3k-template-example

An example template for [tpl3k](https://github.com/pa-decarvalho/templator3000):
a small Python project.

```sh
tpl3k init git+https://github.com/pa-decarvalho/tpl3k-template-example.git
```

- `.tpl3k/template.toml`: the questions, computed values and file rules.
- `files/`: what is generated. Files ending in `.j2` are rendered with
  MiniJinja, the others are copied as they are (`ci.yml` keeps its
  `${{ ... }}`); paths are rendered too.
- Releases are Git tags `vX.Y.Z`: a project's `version = "^1"` follows them,
  `tpl3k outdated` and `tpl3k upgrade` move it.
