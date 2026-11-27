class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.9.0/jwtd-darwin-arm64.tar.gz"
      sha256 "ff7cf814ae5ebe19f425a613dce8bc9f2ee1ceb50bb3d14b7108be81f77f1805"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.9.0/jwtd-darwin-amd64.tar.gz"
      sha256 "ea1b7a60067d21c67c6bf07c9970a6bc9f240543a41ef0fdbafc1a87a74dc7ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.9.0/jwtd-linux-arm64.tar.gz"
      sha256 "96a871246e5618714f5363094a4d7468f306e69c0dd752ab2a64d648d244d965"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.9.0/jwtd-linux-amd64.tar.gz"
      sha256 "4e2aeab2f8face82ccdae55bdb8c6f3eda69a26023c6638a5051a647939074e6"
    end
  end

  def install
    bin.install "jwtd"
    generate_completions_from_executable(bin/"jwtd", "completion")
  end

  test do
    assert_match "jwtd", shell_output("#{bin}/jwtd --help")
  end
end
