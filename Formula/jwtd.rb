class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.7.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.7.1/jwtd-darwin-arm64.tar.gz"
      sha256 "e0272f061b1e5eddfd26141a16f325859d1aef94daae72369a50bad6ac54e640"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.7.1/jwtd-darwin-amd64.tar.gz"
      sha256 "1e8ed644b4b9fe2257e4cf4d24ac2b835849b0f7cc9d15ecde92274db1bd139b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.7.1/jwtd-linux-arm64.tar.gz"
      sha256 "1818423a49a6eeb3b38a0b4481bbac2c9345751f47ddb0f9531d9a99e9a01b8b"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.7.1/jwtd-linux-amd64.tar.gz"
      sha256 "ce0eb655b8a62eb01f20449f03e2949bcfcc9516e73160e24fc687d075da5b03"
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
