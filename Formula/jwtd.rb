class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.1.0/jwtd-darwin-arm64.tar.gz"
      sha256 "e8cd844604f1346635a2906366bbcb29752f0fda24691bc82612db87fc721b32"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.1.0/jwtd-darwin-amd64.tar.gz"
      sha256 "3207c9cafe6268b8807aa87e01353f57bb791ce1b7c65778a0792d666bee252c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.1.0/jwtd-linux-arm64.tar.gz"
      sha256 "0cd08da836f5e67078eaec3ccf00f0b1225ac5b8bd3efe1e5545535c48c451a7"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.1.0/jwtd-linux-amd64.tar.gz"
      sha256 "128afc9bbc52ea9b663edcc2ac0a47cf622a0792012c6d2c64d54a333e58fdf6"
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
