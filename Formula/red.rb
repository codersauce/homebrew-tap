class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.15.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.15.0/red-aarch64-apple-darwin.tar.gz"
      sha256 "f0e5e6f00ff8f131d153ce94e8a55485eb5dbf7b42e770ac184685dfac9c6125"
    else
      url "https://github.com/codersauce/red/releases/download/v0.15.0/red-x86_64-apple-darwin.tar.gz"
      sha256 "deae52d4e5946a460e177347ddb0b2e2ae42287fea1b708f0228d53ef840b45e"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.15.0/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a194c553ace17e5768850b6e45f25498232c78d75f8f926f649f1a8669ac1654"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
