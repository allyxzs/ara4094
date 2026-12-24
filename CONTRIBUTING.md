# Contributing / Contribuindo / Contribuir

[EN] Contributions in EN/PT/ES are welcome. Open an issue for large changes, keep the app local-first (no account or server) and update all three languages.

[PT] Contribuições em EN/PT/ES são bem-vindas. Abra uma issue para mudanças grandes, mantenha o app local-first (sem conta nem servidor) e atualize os três idiomas.

[ES] Las contribuciones en EN/PT/ES son bienvenidas. Abre un issue para cambios grandes, mantén la app local-first (sin cuenta ni servidor) y actualiza los tres idiomas.

## Crystal first

Crystal is the primary language: logic in src/ara4094.cr, coverage in spec/ara4094_spec.cr. Keep index.html self-contained and accessible.

```sh
crystal spec
crystal run src/demo.cr
node tests/run.mjs
```

Use clear, detailed commit messages. In the PR, describe the change, link the issue and list the tests run.
