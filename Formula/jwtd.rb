class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.0.0/jwtd-darwin-arm64.tar.gz"
      sha256 "d32635f26274942e1be85e7a1267ea970141a8889c639c1c460979e351aebbb2"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.0.0/jwtd-darwin-amd64.tar.gz"
      sha256 "2c66e4f8bc775a5f8c3f959367638bbf7e6fdca37bda4fd9ed6c5b875ca093fe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.0.0/jwtd-linux-arm64.tar.gz"
      sha256 "8cc73d6c588f30c134eaf0b0e664fc1749ab929df054b24d3e57a35d3ef01d0e"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.0.0/jwtd-linux-amd64.tar.gz"
      sha256 "6c395fd14af893b93b3524734db7b371d5a936b9b48c98afa5531291c53a3347"
    end
  end

  def install
    bin.install "jwtd"
  end

  test do
    assert_match "jwtd", shell_output("#{bin}/jwtd --help")
  end
end
