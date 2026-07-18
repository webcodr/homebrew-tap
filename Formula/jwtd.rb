class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "2.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v2.1.1/jwtd-darwin-arm64.tar.gz"
      sha256 "26ff5cf294b109aee8c87e05512d83867a77fc833bf8302b8a74dd33bbb46476"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v2.1.1/jwtd-darwin-amd64.tar.gz"
      sha256 "63eedf050feeaa214fc4e346206ca3a723763294884f22ce74d3454f6d43f08c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v2.1.1/jwtd-linux-arm64.tar.gz"
      sha256 "b30faf7175803037f9384f38027e5921b9ba8ba230f0728285db5f729e556e28"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v2.1.1/jwtd-linux-amd64.tar.gz"
      sha256 "fef1f10ee17c47c895b6febbfbc8f7e48dd5403df26bab26d3527ba95353534c"
    end
  end

  def install
    bin.install "jwtd"
  end

  test do
    assert_match "jwtd", shell_output("#{bin}/jwtd --help")
  end
end
