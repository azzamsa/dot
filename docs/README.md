# Guide

## Create a New Release

Versions are CalVer `YY.M.MICRO` with no `v` prefix, e.g. `26.12.0`. `MICRO`
counts releases within the month (`26.12.0`, `26.12.1`, then `27.1.0`).

```bash
# Tag is computed automatically; pass one (e.g. 26.12.5) to override.
mise run release
```

- Check the Git log.
- Push the release commit.
  - Wait until all CI checks pass.
- Push the release tag.
