class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "4.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.1/jwtd-darwin-arm64.tar.gz"
      sha256 "127b8e876929144a35e8cd2878efae75adca7de3b47690ec019f525a164c7a11"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.1/jwtd-darwin-amd64.tar.gz"
      sha256 "30e374903a9fb4669ad8da644c7b0a3d8dba0d65309bce4b1aaf92d036ec0238"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.1/jwtd-linux-arm64.tar.gz"
      sha256 "6bacbd20b85dbd2bda44fc318e23f294345918cb69835c8fee97ebf6f82ac88e"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.1/jwtd-linux-amd64.tar.gz"
      sha256 "79aa09724d9674c10b12678226f173c8e6ae871a9888e6bf22fdc54fd05b20f1"
    end
  end

  def install
    bin.install "jwtd"
  end

  test do
    assert_match "jwtd", shell_output("#{bin}/jwtd --help")
  end
end
