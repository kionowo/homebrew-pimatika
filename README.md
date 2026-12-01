# homebrew-pimatika

Homebrew tap for [Pimatika](https://pimatika.dev)'s `pimatika-cli` on macOS
(Apple Silicon and Intel).

```sh
brew install kionowo/pimatika/pimatika
```

Homebrew checks each binary against the SHA-256 pinned in `Formula/pimatika.rb`,
which matches the `SHA256SUMS` published with the release. The Python binding
is installed separately, from PyPI (CPython 3.12):

```sh
pip install pimatika
```
