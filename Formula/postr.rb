class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn, from the terminal or a window"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.8/postr_darwin_arm64.tar.gz"
      sha256 "eff46ae3478d9c5a5a14566247e66297b8fb68af4b71239d6fe585cf5b52ccc2"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.8/postr_darwin_amd64.tar.gz"
      sha256 "a6adf9618221811c267ea92fa276c8f4bbb6d28944c4775273928292d2203179"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.8/postr_linux_arm64.tar.gz"
      sha256 "74356b449f155906f7dee559b02ecf895139a7d329748adff6de8f0c551fac74"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.8/postr_linux_amd64.tar.gz"
      sha256 "a156ebca8ed0de95e0828300a14d4d16adb288f0c52ed9b8d35d39d85bd715dd"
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
