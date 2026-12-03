class TesseractRs < Formula
  desc "Command-line OCR tool built on tesseract-rs Rust bindings"
  homepage "https://github.com/cafercangundogdu/tesseract-rs"
  url "https://static.crates.io/crates/tesseract-rs-cli/tesseract-rs-cli-0.2.1.crate"
  sha256 "da3f2feeac15f38b11b03af4c91b0833c754270e852492b66b91517c80661c1b"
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
