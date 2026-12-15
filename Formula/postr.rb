class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn from the terminal"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_darwin_arm64.tar.gz"
      sha256 "7079073fb85e3a999bff6975f3b16fd61dd2490c62c793917159b94ebc2aeea4"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_darwin_amd64.tar.gz"
      sha256 "efccb4914bbe4abc4cee5db65e7c9c150f05b246b82ecef82df29407e5c84b46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_linux_arm64.tar.gz"
      sha256 "b7bce84e646aa6fc4dac4d736e5ade5ecd90d8b120df55a594b607dfa160cc1f"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.3/postr_linux_amd64.tar.gz"
      sha256 "8bef0d3d7fd38f9cac1a4aca731c022284782ae0e8d2602cd614930a386807c9"
    end
  end

  def install
    bin.install "postr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postr --version")
  end
end
