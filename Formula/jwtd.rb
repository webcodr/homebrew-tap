class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "3.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v3.0.0/jwtd-darwin-arm64.tar.gz"
      sha256 "ccb115fc76dd7768dcecdc57cc8be677bf9965e0fd90c1e3c8347647f41bae98"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v3.0.0/jwtd-darwin-amd64.tar.gz"
      sha256 "af61f208f3837144b6efafe39ef04cf4b4f8238b751afcb08df71f4a5d9f7cf9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v3.0.0/jwtd-linux-arm64.tar.gz"
      sha256 "9d105367d98bf5e3f36743986e3ecc394e2e4b24f3ab230a6998f4264c18e0bd"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v3.0.0/jwtd-linux-amd64.tar.gz"
      sha256 "28c315df827ee8e62c09d18252ab6770f04f78a88a08f9ae83eb06d7318a05c1"
    end
  end

  def install
    bin.install "jwtd"
  end

  test do
    assert_match "jwtd", shell_output("#{bin}/jwtd --help")
  end
end
