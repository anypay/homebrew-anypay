# Agent notes for homebrew-anypay

## Verify locally before pushing

This tap has no GitHub Actions workflows. Before any push or PR:

1. `ruby -c Formula/<name>.rb` for every changed formula.
2. If Homebrew is installed: `brew audit --formula Formula/<name>.rb` and `brew style Formula/<name>.rb`.
3. Never merge a formula change unless `brew install` would actually succeed from a public URL. Do not put a token in a public formula.
