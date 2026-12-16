class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.16.3"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.16.3/red-aarch64-apple-darwin.tar.gz"
      sha256 "09d22aaf3a470cda9af09f021a15e71c33c07471f74d2641a45d3a6055afc4fa"
    else
      url "https://github.com/codersauce/red/releases/download/v0.16.3/red-x86_64-apple-darwin.tar.gz"
      sha256 "72c252ea212e7f6846a28edabf57180f628eec130ab8880cbf634971a8797fd5"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.16.3/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "afc1648f75a8a25442135ba87588f9732617d48f1eac82f368670126ee981347"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
