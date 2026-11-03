class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.11.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.11.0/red-aarch64-apple-darwin.tar.gz"
      sha256 "cc7f424e7cd79c07428e9dd459eb8bf81fa2bd7d8357f528cc704b78b8b08a4d"
    else
      url "https://github.com/codersauce/red/releases/download/v0.11.0/red-x86_64-apple-darwin.tar.gz"
      sha256 "f11411232e8a2398e1e20025037f93ec1122285fc9b0910ab94ae77e475e9133"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.11.0/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "06ec9c8e18344f7816e24e2984104c306a63e89497fe818b3cc5aea357712f46"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
