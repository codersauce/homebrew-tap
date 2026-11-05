class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.11.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.11.1/red-aarch64-apple-darwin.tar.gz"
      sha256 "c52143720d8f200d1e0747c2ba8bbdd5f458fa2b4410383dd568f50082f2c51c"
    else
      url "https://github.com/codersauce/red/releases/download/v0.11.1/red-x86_64-apple-darwin.tar.gz"
      sha256 "f59edbf2a9a707af2fb0d8da56e28c59a85d025d0681bcf82dbdebe9a06452a4"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.11.1/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "26d61a8d9718746f918764b45785183efcb9f052257807640950df8d48bef593"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
