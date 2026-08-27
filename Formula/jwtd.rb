class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.6.0/jwtd-darwin-arm64.tar.gz"
      sha256 "49f4b00ebba3dea6f949d0f18be71a53d62ed074d857d476fdd518a265d49e67"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.6.0/jwtd-darwin-amd64.tar.gz"
      sha256 "82fe2619c3c9be8e608038e28a2541974dd1fb8d07e5500bea65096b12ae69fe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.6.0/jwtd-linux-arm64.tar.gz"
      sha256 "c9b6632716ea806c11eb186a3f6617b522ed255fc9201e984e9ae6f4a2b43401"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.6.0/jwtd-linux-amd64.tar.gz"
      sha256 "5ebf8d7836a477a7172ac736e90b688a2b8e9a52dd75fa7db79a90565e7a1f27"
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
