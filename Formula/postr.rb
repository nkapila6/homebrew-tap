class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn from the terminal"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_darwin_arm64.tar.gz"
      sha256 "1acde3ab587fff32dd524ab55e25727435491b37dc975d2449e5acdeb1e51877"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_darwin_amd64.tar.gz"
      sha256 "e3560754f1a87ab0283dbda7a131c57e0fad69170c29b4ba3717fd510c4993f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_linux_arm64.tar.gz"
      sha256 "642eacec5ae08c2a031461bf67826fd2e6a2ee622e4a240e2ba2a6b469afee90"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_linux_amd64.tar.gz"
      sha256 "2e0fd4ee9e2874fd46c03f456e5553393d4b61499b05216419b501584b80f9a6"
    end
  end

  def install
    bin.install "postr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postr --version")
  end
end
