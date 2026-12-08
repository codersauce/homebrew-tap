class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.13.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.13.1/red-aarch64-apple-darwin.tar.gz"
      sha256 "26cab0bbcdb1826753c3300534464edf600c881bbb3de82478c2e1caff9aa760"
    else
      url "https://github.com/codersauce/red/releases/download/v0.13.1/red-x86_64-apple-darwin.tar.gz"
      sha256 "027111fe35813bbb64726acaac13c5d75dcc80217413af498c98445beec1a530"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.13.1/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "78bc7c11d04ecf0551b407353c520037a256d87cb594d6ea055c593057a7369e"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
