# Homebrew Tap for Nakata

## Install Nakata CLI (macOS & Linux)

```bash
brew install nakata-app/tap/nakata
```

Or tap first:

```bash
brew tap nakata-app/tap
brew trust nakata-app/tap   # Homebrew 7+ requires explicit trust for third-party taps
brew install nakata
```

## Install Nakata Desktop (macOS Apple Silicon)

```bash
brew tap nakata-app/tap
brew trust nakata-app/tap
brew install --cask nakata
```

Installs the Apple-notarized **Nakata Desktop** published at
[`nakata-app/nakata-releases`](https://github.com/nakata-app/nakata-releases).
The cask pins the download SHA-256 (`8f59cf00...a8a7` for v0.1.34), and the
`.dmg` passes `spctl --assess` as `Notarized Developer ID`.

Nakata is Apache-2.0 open source ([`nakata-app/nakata`](https://github.com/nakata-app/nakata))
and free forever with your own model key (BYOK). Reproducible benchmark
harness: [`nakata-app/nakata-bench`](https://github.com/nakata-app/nakata-bench).
