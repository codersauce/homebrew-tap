class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.16.2"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.16.2/red-aarch64-apple-darwin.tar.gz"
      sha256 "7f401624542cba064441562fce980a60138e658ca446bd3b62f4f8039755eb73"
    else
      url "https://github.com/codersauce/red/releases/download/v0.16.2/red-x86_64-apple-darwin.tar.gz"
      sha256 "55be7fa794a20d5b6937be4bc7fc42e7c297f4684bb4f48c962f939e317d8f11"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.16.2/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9eb82b03ffb01ed031d024668f6bc02376b1b46eb8aa1e2dcf976cace1fb3bf2"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
