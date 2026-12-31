class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn, from the terminal or a window"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.10/postr_darwin_arm64.tar.gz"
      sha256 "9f6171f461009887eb50078c952844c9399c7f5f64a97290aac7f79d185a0965"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.10/postr_darwin_amd64.tar.gz"
      sha256 "f001a996b11284d76674fc3b2396ad2ef6ba4fe58c3aba265b074d6a7a0c3c8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.10/postr_linux_arm64.tar.gz"
      sha256 "c5231a0217b3e80c04dc3a95ede098a380e299013d2427f3c9636b82d3c5d5df"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.10/postr_linux_amd64.tar.gz"
      sha256 "0de242241a01fafc8fb0633fba7f3214c742d323d52a066a459c2eedc04dbb3f"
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
