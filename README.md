# Homebrew Tap for Korio

This is the official Homebrew tap for Korio CLI tools:

- [`korioinc/multica-setup`](https://github.com/korioinc/multica-setup)
- [`korioinc/openbot-setup`](https://github.com/korioinc/openbot-setup)

## Install

```bash
brew install korioinc/tap/multica-setup
brew install korioinc/tap/openbot-setup
```

## Upgrade

```bash
brew update
brew upgrade multica-setup openbot-setup
```

## Release automation

The scheduled `Update formula` workflow checks the latest public GitHub releases
for `multica-setup` and `openbot-setup`, verifies their tags and package
versions, calculates tag archive SHA-256 checksums, validates each updated
formula with Homebrew, and commits the updates. It then explicitly dispatches
the macOS and Linux test-bot workflow because bot-authenticated pushes do not
trigger another workflow. No cross-repository token is required.

Maintainers can run the same workflow immediately after publishing a release:

```bash
gh workflow run update-formula.yml --repo korioinc/homebrew-tap
gh workflow run update-formula.yml --repo korioinc/homebrew-tap -f formula=openbot-setup
```

This uses the latest published GitHub release. Source releases must publish the
Git tag before this workflow runs. Release tags use stable semantic versions
without a `v` prefix, such as `0.1.0`.

Pull requests and pushes to `main` are checked by Homebrew's `test-bot` on
macOS and Linux.
