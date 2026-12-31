class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn, from the terminal or a window"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.11/postr_darwin_arm64.tar.gz"
      sha256 "3039ce1cce58135c3406832d39d3bd39d959a2a42e713049ca6a4b633c366372"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.11/postr_darwin_amd64.tar.gz"
      sha256 "b6b769743c309d2229fb55b39e7ccdbafd6f535dca97b47cedb55d7b3b5101b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.11/postr_linux_arm64.tar.gz"
      sha256 "17a6af46677c604d9c92a13d59abcb9411410096df141457a914a400b9cc2263"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.11/postr_linux_amd64.tar.gz"
      sha256 "b4b6a4718e0b0311304aa74c9f925eb5bf214d58f900a4b374a99f5bb1ae09ba"
    end
  end

  def install
    bin.install "postr", "postr-gui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postr --version")
    assert_match version.to_s, shell_output("#{bin}/postr-gui -version")
  end
end
