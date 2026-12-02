# Homebrew tap for tesseract-rs

[`tesseract-rs`](https://github.com/cafercangundogdu/tesseract-rs) is a Rust
OCR crate with an optional command-line tool
([`tesseract-rs-cli`](https://crates.io/crates/tesseract-rs-cli)).

This tap installs the `tesseract-rs` command-line tool, linked against the
Homebrew `tesseract` formula.

## Install

```sh
brew tap cafercangundogdu/tesseract-rs
brew install tesseract-rs
```

## Usage

```sh
tesseract-rs image.png
tesseract-rs -l eng+tur --psm 6 -o hocr scanned.png
```

## Notes

- The formula builds with `--no-default-features --features
  use-system-tesseract`, so it links against the Homebrew `tesseract`
  formula instead of compiling the bundled Tesseract/Leptonica sources.
- To install the library crate instead, add it to your `Cargo.toml`:
  `tesseract-rs = "0.6"` (or `cargo install tesseract-rs-cli` for the CLI).
