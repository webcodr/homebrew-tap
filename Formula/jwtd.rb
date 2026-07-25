class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.2.0/jwtd-darwin-arm64.tar.gz"
      sha256 "0239f4f73a5b0e810c20ae2c9f9d7550536d354fc1464a393d14e235ba811eb8"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.2.0/jwtd-darwin-amd64.tar.gz"
      sha256 "5b2c905c7a00ba3122055a39cfbceee219dc22e26e25839c651b0b6b1c286f85"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.2.0/jwtd-linux-arm64.tar.gz"
      sha256 "1d4cb498637f2a80a4ed9d92dd1de761922cad313c703a0ed9edc44a0e9fd8d9"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.2.0/jwtd-linux-amd64.tar.gz"
      sha256 "1d15f71111cf20732d6fe162201c91ae40bd2ffb89ff160c4a13015eccfb66f1"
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
