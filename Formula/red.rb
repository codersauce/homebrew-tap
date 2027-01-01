class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.18.2"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.18.2/red-aarch64-apple-darwin.tar.gz"
      sha256 "6b4b75a62ccdcbcc7b7350962e09239108befc4cad45089523eac58700b30e99"
    else
      url "https://github.com/codersauce/red/releases/download/v0.18.2/red-x86_64-apple-darwin.tar.gz"
      sha256 "13e908dca3ced822787e7f7840827fc03240a8590e214bed61fec02bdbe0649b"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.18.2/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9d2aab92e5bdc8e070d009e691a997d9b28acced2e35ad1d5f7b4261d2400670"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
