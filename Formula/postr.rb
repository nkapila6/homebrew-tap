class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn from the terminal"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.4/postr_darwin_arm64.tar.gz"
      sha256 "e03c85e2d18c3a8ffa211f84d31e5e6bec1a278d85da8f8b306d0d7b1b358580"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.4/postr_darwin_amd64.tar.gz"
      sha256 "cf2d38d17903287eaad67761b04f8f399c54e034c9b89e2039fb4913c20144c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.4/postr_linux_arm64.tar.gz"
      sha256 "490c37e85b18fff453c7b160800155095a057cfa6a130694ad6ecb42f9b895f3"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.4/postr_linux_amd64.tar.gz"
      sha256 "c42093542da047d6ccabb52ff22f5a554e4b9bec1d2011bf9dbceb592df116a3"
    end
  end

  def install
    bin.install "postr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postr --version")
  end
end
