class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.15.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.15.1/red-aarch64-apple-darwin.tar.gz"
      sha256 "254c9ba93353b887f8de0f8b5f3de113f1f797a2b8f83f590c049f0833bacf94"
    else
      url "https://github.com/codersauce/red/releases/download/v0.15.1/red-x86_64-apple-darwin.tar.gz"
      sha256 "d43625b982e629a4d9f99a410c3507b5858db7b07dec4921387042e0d40ad763"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.15.1/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "319cecb011860546722be68f356f9212c86eb64f4b9326c20dffa1a82d76364f"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
