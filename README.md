# henriquemeireles7/homebrew-tap

Official Homebrew tap for [`clot`](https://github.com/henriquemeireles7/clot) and getzenyOS CLI tools.

## Install `clot`

```sh
brew install henriquemeireles7/tap/clot
```

Or tap first, then install:

```sh
brew tap henriquemeireles7/tap
brew install clot
```

Upgrade to the latest release:

```sh
brew update && brew upgrade clot
```

## What gets installed

- `clot` — sub-100ms local CI gate, AI anti-cheat linter, secret scanner, and merge queue
- `clot-scan` — standalone 0.8 MB scanner compiled with zero `.Net` and zero `.Process` capabilities
- `clot-issue` — local SQLite issue board (`.git/clot/issues.db`)

## Supported platforms

| Platform | Architecture | Status |
| --- | --- | --- |
| macOS | Apple Silicon (`arm64`) | Supported |
| Linux | `x86_64` | Supported |
| Linux | `arm64` (`aarch64`) | Supported |

## Release signatures

Every `clot` release's `SHA256SUMS` is dual-signed with **SLH-DSA-SHAKE-128s** (FIPS 205) and **Ed25519**.
Homebrew verifies archive SHA-256 hashes on download; to verify the cryptographic signatures offline or during install, see [`clot` release verification](https://github.com/henriquemeireles7/clot#1-install-choose-1-line-or-inspectable-strict-signature-route).

## License

Apache-2.0. See [LICENSE](LICENSE).
