class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.13.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.13.0/red-aarch64-apple-darwin.tar.gz"
      sha256 "84741f387af625bdf7481feac700e5cc9a83bfcd584e4296a00f6a7aad72714f"
    else
      url "https://github.com/codersauce/red/releases/download/v0.13.0/red-x86_64-apple-darwin.tar.gz"
      sha256 "c26c52dcaaf8f58f5cc71ed88de719fcc1e5b7cc82802c995164ade9b578df15"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.13.0/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ac7f79745517372cdbaf938dd2ef8f8d2321b6008c1be7e441b7bcfae4836057"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
