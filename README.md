# bboxy450-plugins

The source of the plugins for [bboxy450-singularity](https://github.com/bboxy450/bboxy450-singularity)
and [bboxy450-harness](https://github.com/bboxy450/bboxy450-harness). Each plugin builds to
one WASM file.

| Plugin | For | What it does | Target |
|---|---|---|---|
| `gitkb/` | Singularity, `data_source` contract | Source-aware documents and tasks over the pinned `git-kb` CLI | `wasm32-wasip1` |
| `imsorrydave/` | Harness, turn-end cartridge | A reply that reads as a refusal is judged, then rerun on a fallback profile | `wasm32-unknown-unknown` |

```sh
make wasm     # dist/*.wasm and dist/SHA256SUMS
make test
```

## Installing one

- **Singularity**: put `bboxy450-term-<contract>-<name>.wasm` (mode 0755) in
  `<project>/.bboxy/plugins/`, then trust its digest and enable it in Settings, Plugins.
  The app runs it inside its WASM plugin runtime:
  [Contract plugins](https://github.com/bboxy450/bboxy450-singularity/blob/main/plugins/wasm/README.md).
- **Harness**: put the cartridge in the harness plugins directory:
  [bboxy450-harness](https://github.com/bboxy450/bboxy450-harness).

## GitKB is built where it runs

`gitkb` pins the `git-kb` binary it may start at build time: its path, SHA-256 and version
go into the plugin and into its `bboxy:run` section. Build it on the machine that has that
binary: `make wasm GITKB_BIN=/path/to/git-kb`. A build with no backend, as CI makes,
answers its shape and refuses every call with `backend_changed`.

## Releases

A pushed tag `v*` builds every plugin and attaches the `.wasm` files and `SHA256SUMS` to a
GitHub release. Verify a download against `SHA256SUMS`.

## Licence and credit

[LICENSE](LICENSE), [NOTICE](NOTICE) and [ATTRIBUTION.md](ATTRIBUTION.md). Slop respectfully.
Keep the credit attached.
