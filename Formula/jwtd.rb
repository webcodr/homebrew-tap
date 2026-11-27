class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.8.0/jwtd-darwin-arm64.tar.gz"
      sha256 "b90de1722ef3fbce693f45d79375c8e69d07713ad1f2200886218415bfb7b8f2"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.8.0/jwtd-darwin-amd64.tar.gz"
      sha256 "8deaf85cc7a26e8a2e8ffdf79841108ea276a988a8c4e382585dcb417dcfcb13"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.8.0/jwtd-linux-arm64.tar.gz"
      sha256 "c026ff1e5fd8cfa581c450a19ec52cda114c2798b54b29b62fb5a24bc3212461"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.8.0/jwtd-linux-amd64.tar.gz"
      sha256 "8ae8946a7139f2b3887e875439068def8e295ae3c4178c3c010f216b57905b0c"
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
