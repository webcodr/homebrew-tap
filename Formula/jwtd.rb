class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "4.0.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.2/jwtd-darwin-arm64.tar.gz"
      sha256 "15762c58bdfdf82bc71c6f741da34dd52590182be8df7638fa10833f8bfab1c9"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.2/jwtd-darwin-amd64.tar.gz"
      sha256 "9874b0f60b9c96e048d0ca228388b421954f19412e71c826087dee9f48a2a089"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.2/jwtd-linux-arm64.tar.gz"
      sha256 "c296cc419d6ef6a695fcbd33037b136d66cfc2631c663d4000c761cf31dded24"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.2/jwtd-linux-amd64.tar.gz"
      sha256 "2581cc1f0388bf6972576c3e089fe83792c9b03f8961e60ae0cd8a3620931547"
    end
  end

  def install
    bin.install "jwtd"
  end

  test do
    assert_match "jwtd", shell_output("#{bin}/jwtd --help")
  end
end
