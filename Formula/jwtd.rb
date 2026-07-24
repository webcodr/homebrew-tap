class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "4.0.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.3/jwtd-darwin-arm64.tar.gz"
      sha256 "34947ee7cec9b8c127bb844911a778b7956cd5a5ae8c3c34574193516d31825b"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.3/jwtd-darwin-amd64.tar.gz"
      sha256 "4f3671118f3e114f4dd8c183a685ed8f6062e218a0fe890ace1bc48b3ff1befc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.3/jwtd-linux-arm64.tar.gz"
      sha256 "e01d7c1ae3708744a019e20934c0e2ab0408ed0af476cf892164e2069ee8dfbc"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v4.0.3/jwtd-linux-amd64.tar.gz"
      sha256 "fc370a4dee8791d087cc31633bc8925b57247056a0a08ed40d110ff4849aec63"
    end
  end

  def install
    bin.install "jwtd"
  end

  test do
    assert_match "jwtd", shell_output("#{bin}/jwtd --help")
  end
end
