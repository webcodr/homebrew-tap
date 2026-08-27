class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.4.0/jwtd-darwin-arm64.tar.gz"
      sha256 "bdba25af28731b80ba57fd815066a16700c917a1dee01f127ae6e33af3035210"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.4.0/jwtd-darwin-amd64.tar.gz"
      sha256 "ae7cf93b0babb0f7ea0725c7cf2aa55b4765ba0614cfacb6cd6db41a14c3236e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.4.0/jwtd-linux-arm64.tar.gz"
      sha256 "e1335132915f9576f9196a6bfbc44d3380b5f962f0d053bfae43ff3f60be0822"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.4.0/jwtd-linux-amd64.tar.gz"
      sha256 "b6836d3fb9fb85dc0709a8f526656a5850ed35e2563f2c6286bd6e12e0882700"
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
