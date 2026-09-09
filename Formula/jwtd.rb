class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.7.0/jwtd-darwin-arm64.tar.gz"
      sha256 "a60edc224d57f9c3e934e9655709b570f94de7317b6019710f319cc1f6e8ced1"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.7.0/jwtd-darwin-amd64.tar.gz"
      sha256 "7c6486f81ee5fa49176c18269820938009299478243f73f0b0aa3a3e364a9446"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.7.0/jwtd-linux-arm64.tar.gz"
      sha256 "39540130e5bc34c0ddf43790e44c80cb2118389accedd762a3cadab15dd37411"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.7.0/jwtd-linux-amd64.tar.gz"
      sha256 "5ecfa1ba62757dfb9e542d90255ea79a7b2c66ede3199139c5965d956a511e2a"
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
