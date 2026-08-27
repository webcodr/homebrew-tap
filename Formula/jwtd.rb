class Jwtd < Formula
  desc "Decode and pretty-print JSON Web Tokens with syntax highlighting"
  homepage "https://github.com/webcodr/jwtd"
  version "5.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.5.0/jwtd-darwin-arm64.tar.gz"
      sha256 "abf60aa01dacaff0afaeb593616473261cf137c1efb185fa8c248ec81879ded2"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.5.0/jwtd-darwin-amd64.tar.gz"
      sha256 "b06a62b149faef78a3cc1aa8417fe6cc62530b1fc15dc76fc77fc93767725e71"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/jwtd/releases/download/v5.5.0/jwtd-linux-arm64.tar.gz"
      sha256 "fb736fc3d7e6b1baf96eceb81277567cdd64ddd4613b608e51204387b9eb01ed"
    else
      url "https://github.com/webcodr/jwtd/releases/download/v5.5.0/jwtd-linux-amd64.tar.gz"
      sha256 "66ad0397b03010e3b66aa9be7fa78a24c786bc695c32f9e4065a079ea34021b0"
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
