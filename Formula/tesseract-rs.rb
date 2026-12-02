class TesseractRs < Formula
  desc "Command-line OCR tool built on tesseract-rs Rust bindings"
  homepage "https://github.com/cafercangundogdu/tesseract-rs"
  url "https://static.crates.io/crates/tesseract-rs-cli/tesseract-rs-cli-0.2.0.crate"
  sha256 "fee1425cfb9ec054d1ab2623f5c66dae4c38e64fef8b4b937c3d411afdc09892"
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
