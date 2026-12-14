class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.16.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.16.1/red-aarch64-apple-darwin.tar.gz"
      sha256 "feec90026eb65ee37c00aa9b2789836f48caf492167f573038cb9d97bb2baefd"
    else
      url "https://github.com/codersauce/red/releases/download/v0.16.1/red-x86_64-apple-darwin.tar.gz"
      sha256 "2a91f640a402e6f3e22071954f6e0302b6fbcf9a605cecfeda141354ebcf5591"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.16.1/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7759a246dc41f2629c8157d000777193584d3b2431a2e9df01c57db8b95bf0e1"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
