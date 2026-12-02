<p align="center">
  <img src="docs/assets/banner.svg" alt="Anypay Homebrew Tap" width="100%" />
</p>

<p align="center">
  <a href="https://www.anypayx.com"><img src="https://img.shields.io/badge/Anypay-Bitcoin%20%26%20Stablecoin%20Payments-0077C0?style=for-the-badge&labelColor=161616" alt="Anypay" /></a>
  <a href="https://github.com/anypay/homebrew-anypay"><img src="https://img.shields.io/badge/Homebrew-Tap-F5C867?style=for-the-badge&labelColor=161616&logo=homebrew" alt="Homebrew tap" /></a>
  <img src="https://img.shields.io/badge/Formulas-3-069354?style=for-the-badge&labelColor=161616" alt="3 formulas" />
</p>

<p align="center">
  <a href="https://www.anypayx.com">Website</a> ·
  <a href="https://www.anypayx.com/docs">Docs</a> ·
  <a href="https://github.com/anypay">GitHub</a>
</p>

---

# Anypay Homebrew tap

The one Homebrew tap for Anypay command-line tools.

```bash
brew tap anypay/anypay
```

## Formulas

Every formula lives in [`Formula/`](Formula/).

| Install | Formula | What it is | Source | Version |
|---|---|---|---|---|
| `brew install anypay/anypay/anypay` | [`Formula/anypay.rb`](Formula/anypay.rb) | Official Anypay CLI (Go), installed as `anypay` | [anypay/anypay-cli](https://github.com/anypay/anypay-cli) | 0.1.0 |
| `brew install anypay/anypay/prices` | [`Formula/prices.rb`](Formula/prices.rb) | Prices server: real-time crypto prices (Rust) | [anypay/prices-rs](https://github.com/anypay/prices-rs) | 0.0.17 |
| `brew install anypay/anypay/walletbot` | [`Formula/walletbot.rb`](Formula/walletbot.rb) | WalletBot: self-custody, headless payment bot | [anypay/walletbot](https://github.com/anypay/walletbot) | v1.10.0 |

The `anypay` formula installs prebuilt **macOS and Linux** binaries (Apple Silicon, Intel, amd64, and arm64) from `anypay-cli` GitHub Releases, checked against the SHA-256 values in the formula. `prices` and `walletbot` still install macOS-only binaries and do not provide Linux binaries.

## Install, upgrade, remove

```bash
brew tap anypay/anypay
brew install anypay        # or: prices, walletbot
brew update && brew upgrade
brew uninstall anypay
brew untap anypay/anypay
```

If a formula name clashes with another tap on your machine, use the full name, for example `brew install anypay/anypay/prices`.

## Moved here from other taps

This tap replaces two older ones. Their formulas and git history were merged into this repository.

| Old tap | New command |
|---|---|
| `brew tap anypay/prices` (`anypay/homebrew-prices`) | `brew tap anypay/anypay` then `brew install prices` |
| `brew tap anypay/walletbot` (`anypay/homebrew-walletbot`) | `brew tap anypay/anypay` then `brew install walletbot` |

The old tap repositories are archived with a "moved" notice. They keep working for people who already have them tapped, but they are no longer updated. To switch:

```bash
brew untap anypay/prices anypay/walletbot
brew tap anypay/anypay
brew install prices walletbot
```

`scripts/walletbot/get_release.sh` is a helper carried over from the old WalletBot tap for looking up a release tarball checksum.

## Updating a formula

1. Download each architecture's asset from the source project's releases page.
2. Compute checksums: `shasum -a 256 <file>`.
3. Edit `BUILD_VERSION`, `AMD_SHASUM_256` and `ARM_SHASUM_256` at the top of the formula.
4. Check it locally:
   ```bash
   brew tap anypay/anypay "$PWD"
   brew audit --formula anypay/anypay/<name>
   brew style Formula/<name>.rb
   ```
5. Push to `main`.

The `anypay` formula is maintained here by hand from the public `anypay-cli` release assets. To bump it, update `BUILD_VERSION` and the four sha256 values from that release's `checksums.txt`. The `anypay-cli` GoReleaser cask upload is disabled so it cannot push a conflicting `anypay` package into this tap.

## Anypay

Part of [Anypay](https://www.anypayx.com), Bitcoin & Stablecoin payments for business.

| Project | Role |
| --- | --- |
| [anypay-cli](https://github.com/anypay/anypay-cli) | Official Go CLI (the `anypay` formula) |
| [anypay-go](https://github.com/anypay/anypay-go) | Older Go client / server (superseded by anypay-cli) |
| [prices-rs](https://github.com/anypay/prices-rs) | Prices server (the `prices` formula) |
| [walletbot](https://github.com/anypay/walletbot) | Self-custody headless wallet (the `walletbot` formula) |
| [anypay](https://github.com/anypay/anypay) | Invoice & payments platform / API |

This repository contains Homebrew formulas and documentation. No license file is present; the licenses of the distributed binaries are defined in their source repositories.

---

<p align="center">
  <a href="https://www.anypayx.com"><img src="docs/assets/logo.svg" alt="Anypay" width="56" /></a><br/>
  <sub>Bitcoin & Stablecoin Payments For Business · <a href="https://www.anypayx.com">anypayx.com</a> · <a href="https://x.com/xanypay">@xanypay</a></sub>
</p>
