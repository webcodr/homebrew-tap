class Srchr < Formula
  desc "Interactive live-grep file search"
  homepage "https://github.com/webcodr/srchr"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/srchr/releases/download/v0.2.0/srchr-v0.2.0-macos-aarch64.tar.gz"
      sha256 "8682e7a2e82f288a31085edcc0511349f263881eaced47d834b37356093f16fd"
    else
      url "https://github.com/webcodr/srchr/releases/download/v0.2.0/srchr-v0.2.0-macos-x86-64.tar.gz"
      sha256 "60be0414241387879077b063644dd34e54ad130436a307cd5cd8dafe2420709b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webcodr/srchr/releases/download/v0.2.0/srchr-v0.2.0-linux-aarch64.tar.gz"
      sha256 "d44f18e947578997bf084a2591af380e16dad78660b147fc90a0d55877ddcc3d"
    else
      url "https://github.com/webcodr/srchr/releases/download/v0.2.0/srchr-v0.2.0-linux-x86-64.tar.gz"
      sha256 "278f386ce1c9025bb0747581b2852386823e8554aaf273989ae1112961265690"
    end
  end

  def install
    bin.install "srchr"
  end

  test do
    assert_match "Live-grep file search", shell_output("#{bin}/srchr --help")
  end
end
