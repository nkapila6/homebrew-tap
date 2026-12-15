class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn from the terminal"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.2/postr_darwin_arm64.tar.gz"
      sha256 "908098aa5c16c29e00b834a2b699509c20dfbf7154af85c42cd1822e9e5d6cc8"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.2/postr_darwin_amd64.tar.gz"
      sha256 "d5c6a5d86c4d1a379ebe9dbb4c7dc0ce916574fa2cc4fb254cc16d037236525b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.2/postr_linux_arm64.tar.gz"
      sha256 "dc87ef3e43c595f1d371e00c7ed6d1b7d319f942e747ce7f17e9c55ee2e30114"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.2/postr_linux_amd64.tar.gz"
      sha256 "7c097bc40aa4f34e600cff8d9243d0e96bc59ff5c42e71f33ffd35c5751f7f70"
    end
  end

  def install
    bin.install "postr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postr --version")
  end
end
