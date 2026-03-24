# homebrew-origin-hunter

Homebrew tap for [origin-hunter](https://github.com/Steake/origin-hunter).

## Install

```bash
brew tap Steake/origin-hunter
brew install origin-hunter
```

## Updating the formula after a release

After tagging a new release and the [release workflow](https://github.com/Steake/origin-hunter/actions/workflows/release.yml) finishes building binaries:

1. Download each `.tar.gz` asset and compute its SHA256:
   ```bash
   shasum -a 256 origin-hunter-v<VERSION>-<TARGET>.tar.gz
   ```
2. Update the four `sha256` fields in `Formula/origin-hunter.rb`.
3. Bump `version` to match.
4. Commit and push.
