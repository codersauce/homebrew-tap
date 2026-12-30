class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.18.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.18.1/red-aarch64-apple-darwin.tar.gz"
      sha256 "289d308169cfa9794ae7558d6c58988a257d4f81160528ef194edffa0efc9278"
    else
      url "https://github.com/codersauce/red/releases/download/v0.18.1/red-x86_64-apple-darwin.tar.gz"
      sha256 "c9e60467ed5182db4fe30c918674725de0687463581a321ad685d0846d6c5239"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.18.1/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e0d1a85a2acd9792b61c21971d7883c0de59b4e8174f79f4051ff8cb87a3508c"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
