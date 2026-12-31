class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn from the terminal"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.7/postr_darwin_arm64.tar.gz"
      sha256 "1d239c6314ba575deca59d462ab602acda7c87cbef2f2319d7b48d119c6e62d1"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.7/postr_darwin_amd64.tar.gz"
      sha256 "c6c222551e398fc76075020583a17bec318aa2837a5045911537f178ade68349"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.7/postr_linux_arm64.tar.gz"
      sha256 "c0ff7064c347c2c107aec2a6abff267238b2afe6cc445c6fcfeb9cba17b500ad"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.7/postr_linux_amd64.tar.gz"
      sha256 "d132de0c79d25e304672fb002f525a072039482396330c9689a15ee5198fdbfa"
    end
  end

  def install
    bin.install "postr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postr --version")
  end
end
