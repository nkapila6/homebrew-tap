class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn from the terminal"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.4/postr_darwin_arm64.tar.gz"
      sha256 "7c61e2a9c8ac523182c211fc311f4e59084c9137d197066c46cac89c71511048"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.4/postr_darwin_amd64.tar.gz"
      sha256 "4d0bef9f674ea55df3360ee91f56c8858d97a8e80361ce7b7dd3b98ea01da6d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.4/postr_linux_arm64.tar.gz"
      sha256 "fcc9f496a29d66b3c9bebd80020ee0c79936cd381d2006be9d5f83c1d38ecd77"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.4/postr_linux_amd64.tar.gz"
      sha256 "9d916198251c30d8ebfec5e91197047b16a402ddf384e885da7ae8abda34d914"
    end
  end

  def install
    bin.install "postr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postr --version")
  end
end
