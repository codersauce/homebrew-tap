class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.10.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.10.0/red-aarch64-apple-darwin.tar.gz"
      sha256 "522d66afaf6e909368a08c07b60deed6d0797a2727c75015a2be0bc93ef547f1"
    else
      url "https://github.com/codersauce/red/releases/download/v0.10.0/red-x86_64-apple-darwin.tar.gz"
      sha256 "503977f50c9d7697748a22fe167c284bfd0115460276c1cddef608f6db4c3cf5"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.10.0/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0ba754fa8776de657ecb538760c33d77d133d33421dcfab23c3b48afab975a55"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
