class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.18.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.18.0/red-aarch64-apple-darwin.tar.gz"
      sha256 "6f91819b7afb8b58c1ef140002e1a87a05d1d4c0c0bdfdc3a0bdb3f0af4fe92b"
    else
      url "https://github.com/codersauce/red/releases/download/v0.18.0/red-x86_64-apple-darwin.tar.gz"
      sha256 "eea3b5d2429e60fcc206ea83d93a624953cef0a24567a12e9989a6704c38784a"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.18.0/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "07fd729bf3171d7b28a9e51ba92f70f16ab4a89c7cad32d7311dd110929917fd"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
