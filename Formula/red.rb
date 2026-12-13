class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.16.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.16.0/red-aarch64-apple-darwin.tar.gz"
      sha256 "82308a19391fd07ab09c11cebe8b71731a701959848a248f2870688a17f849f1"
    else
      url "https://github.com/codersauce/red/releases/download/v0.16.0/red-x86_64-apple-darwin.tar.gz"
      sha256 "42d8c908ce203019fe499b76751f7501754f06d9ee44683e2d54b6c68c5b6542"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.16.0/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "02f5a6802d4c7b3d4e11a7897ab009997f80176a947a4852631fd123c202857f"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
