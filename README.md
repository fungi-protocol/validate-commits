# validate-commits

Runs `nix flake check` on each commit in a range, so every commit in a pull
request is checked, not only its tip. In a shallow clone it fetches the
history it needs.

```sh
nix run github:fungi-protocol/validate-commits -- main..HEAD
```

## GitHub Action

```yaml
on: [pull_request, merge_group]

jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7
        with:
          fetch-depth: 2
      - uses: DeterminateSystems/nix-installer-action@main
      - uses: fungi-protocol/validate-commits@main
```

On `pull_request` or `merge_group` it validates the commits being merged.
Other events must set the `revisions` input, as `X` or `A..B`. The ref in
`uses:` picks the validate-commits version. Inputs are described in
[action.yml](action.yml).
