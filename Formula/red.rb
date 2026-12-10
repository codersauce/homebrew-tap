class Red < Formula
  desc "Modern, modal text editor built in Rust"
  homepage "https://github.com/codersauce/red"
  version "0.14.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codersauce/red/releases/download/v0.14.0/red-aarch64-apple-darwin.tar.gz"
      sha256 "a7e5de09bb02870b615960907db3b33158e72dd31407b40298e7a858b609c7f4"
    else
      url "https://github.com/codersauce/red/releases/download/v0.14.0/red-x86_64-apple-darwin.tar.gz"
      sha256 "f5ad2644d4add581d8ae7de93e0f8ec4bf3eee39af1e51d913d3acb27cee0781"
    end
  elsif OS.linux?
    url "https://github.com/codersauce/red/releases/download/v0.14.0/red-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7ec5e1d0811931fc30779579cc2a53497f724de7a0e426f09973ec1d0c209e7e"
  end

  def install
    bin.install "red"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/red --version")
    assert_match "red self-check ok", shell_output("#{bin}/red --self-check")
  end
end
