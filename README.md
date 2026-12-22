# homebrew-tap

Homebrew installs [stackexpiry](https://github.com/FarukValjevac/stackexpiry),
[pq-readiness](https://github.com/FarukValjevac/pq-readiness), [TerLLM](https://github.com/FarukValjevac/TerLLM)
and the [AI Factory](https://github.com/FarukValjevac/AI_Factory) from this repository:

```bash
brew install --cask FarukValjevac/tap/stackexpiry
brew install FarukValjevac/tap/pq-readiness
brew install FarukValjevac/tap/terllm
brew install FarukValjevac/tap/ai-factory
```

Homebrew finds them by name: `FarukValjevac/tap` means `github.com/FarukValjevac/homebrew-tap`.
`Casks/stackexpiry.rb` points to the binaries of the latest stackexpiry release; `Formula/pq-readiness.rb` and
`Formula/terllm.rb` install the latest pq-readiness and TerLLM releases from PyPI, and `Formula/ai-factory.rb` the
latest AI Factory release from GitHub (it needs Claude Code). Each release updates its own file
automatically, so there is nothing to edit here by hand.
