class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.10.0/jwtd-darwin-arm64.tar.gz"
      sha256 "d7f8f1eacd35aeb052460df38ce60f6b8edaf1f86d9eab89d40f2a7c303ab9cf"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.10.0/jwtd-darwin-amd64.tar.gz"
      sha256 "328fbc166e396b2ea6d942cf6a213fce76a3fc2daf75f1320ac474df2f7b3e6c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.10.0/jwtd-linux-arm64.tar.gz"
      sha256 "a7c5799ce55286584018b2ca3422be4b60d5bed36149f2c22f8387637dc59db4"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.10.0/jwtd-linux-amd64.tar.gz"
      sha256 "b804f34a938430552679299a34091dcfbc483ff712a08beeb4ae684451a8b290"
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
