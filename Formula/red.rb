class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.17.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.17.0/red-aarch64-apple-darwin.tar.gz"
      sha256 "744772e5d5364a9ecca49f6b3c41a4aad74342536a4ff4b5d5231c8ed0be12c9"
    else
      url "https://github.com/codersauce/red/releases/download/v0.17.0/red-x86_64-apple-darwin.tar.gz"
      sha256 "8f231ff43985b9c9e2b3433f32c44eb38396cab0d57a381241720e88e1b89cc1"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.17.0/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "761ef0541b01c49d8d4f8875a0a22bd732f11bde973d6529458b893361f10853"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
