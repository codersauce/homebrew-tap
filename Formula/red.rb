class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.12.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.12.0/red-aarch64-apple-darwin.tar.gz"
      sha256 "a9ff4102b3b4bbce12d839faf848d9d092ea8771ad38f69ce5a910fd38456448"
    else
      url "https://github.com/codersauce/red/releases/download/v0.12.0/red-x86_64-apple-darwin.tar.gz"
      sha256 "0e2691b20f178001e6d0492a3d258f4de525e6511a572c473533284b8d51a51f"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.12.0/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0732742fc90d796e5a28ccc507ca2f437530e58308da10587175415df5999097"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
