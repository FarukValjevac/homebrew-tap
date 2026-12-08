# homebrew-tap

Homebrew installs [stackexpiry](https://github.com/FarukValjevac/stackexpiry) and
[pq-readiness](https://github.com/FarukValjevac/pq-readiness) from this repository:

```bash
brew install --cask FarukValjevac/tap/stackexpiry
brew install FarukValjevac/tap/pq-readiness
```

Homebrew finds them by name: `FarukValjevac/tap` means `github.com/FarukValjevac/homebrew-tap`.
`Casks/stackexpiry.rb` points to the binaries of the latest stackexpiry release; `Formula/pq-readiness.rb` installs
the latest pq-readiness release from PyPI. Each release updates its own file automatically, so there is nothing to
edit here by hand.
