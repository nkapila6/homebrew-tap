class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn from the terminal"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_darwin_arm64.tar.gz"
      sha256 "da1410f5063a5286dd6209a6b0ea3bb17cd350d1265c5fd5f30adf8cac27bb02"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_darwin_amd64.tar.gz"
      sha256 "7b8cfb0ae61d83a09e58da4b2a86119e25fea10e286bcbcd5e4c697f3810f693"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_linux_arm64.tar.gz"
      sha256 "5bf4b676e10142b15bedf623f9b6d9d6593771c090a1ba4f377b436bcd59f962"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_linux_amd64.tar.gz"
      sha256 "65c55fb5d37184d1f77714fd0eb228d6a37062b7263b025172dd9fa8b2e9741e"
    end
  end

  def install
    bin.install "postr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postr --version")
  end
end
