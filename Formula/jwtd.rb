class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.11.0/jwtd-darwin-arm64.tar.gz"
      sha256 "ecc2d127207857d1efe4acd7d1b73c3bf9ae9d2fa7a5c40a24036b57dc8038e5"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.11.0/jwtd-darwin-amd64.tar.gz"
      sha256 "8ed79925ed4e3fc141952516e2b302ed791cb00d048b088cd73e01b5d11d3232"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.11.0/jwtd-linux-arm64.tar.gz"
      sha256 "b7fb7fa882aa969e9eb3fecf45347146f7d661e04ee13354e71bbe09a05ff265"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.11.0/jwtd-linux-amd64.tar.gz"
      sha256 "f9c594e7bc5005f71fcdd9a0c5ab3a8fa6bdceaf27180c1ff68bbb1374032ade"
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
