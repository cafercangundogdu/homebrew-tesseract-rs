class TesseractRs < Formula
  desc "Command-line OCR tool built on tesseract-rs Rust bindings"
  homepage "https://github.com/cafercangundogdu/tesseract-rs"
  url "https://static.crates.io/crates/tesseract-rs-cli/tesseract-rs-cli-0.1.0.crate"
  sha256 "684985cd132d09a31d9ec8bbd19dea5d1a886fdc367b20c3eea8e2afa851438b"
  license "MIT"

  depends_on "pkg-config" => :build
  depends_on "rust" => :build
  depends_on "tesseract"

  # Links against the Homebrew Tesseract instead of compiling the bundled
  # sources (use-system-tesseract feature).
  def install
    system "cargo", "install", *std_cargo_args(path: "."),
           "--no-default-features", "--features", "use-system-tesseract"
  end

  test do
    assert_match "tesseract-rs", shell_output("#{bin}/tesseract-rs --version")
  end
end
