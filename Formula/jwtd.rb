class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.3.0/jwtd-darwin-arm64.tar.gz"
      sha256 "23407a53c02b53265af4f06863df6326d7b93a68c074e201126866d3677b79cf"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.3.0/jwtd-darwin-amd64.tar.gz"
      sha256 "b4abaa0aaecc62cc8da8a47e8d93a2c6eb01bf724abdda100988fe05db434553"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.3.0/jwtd-linux-arm64.tar.gz"
      sha256 "90a9f975bd65cad74d04a7cb2a62f24397ae69c26d63a91f4daa0ea10cc3452d"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.3.0/jwtd-linux-amd64.tar.gz"
      sha256 "6b4d0e38ae00883243a5ad1dc770e2432e91ddecb9e5de934ffd97098b282a30"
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
