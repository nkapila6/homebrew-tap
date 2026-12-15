class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn from the terminal"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.5/postr_darwin_arm64.tar.gz"
      sha256 "14e05264cef45deeac7a659134219a5ce661344ed9eb0e4fc60ecdfe0d3d2c7c"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.5/postr_darwin_amd64.tar.gz"
      sha256 "1f2cb61c75d60fcb069ed1a440c1fa0dea6e3200083b5e01241d46c435956f80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.5/postr_linux_arm64.tar.gz"
      sha256 "08c3f0e4c40d75282a8f0a8884b8eca2ce72c08925012ef75262d3b9564f8472"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.5/postr_linux_amd64.tar.gz"
      sha256 "6eccae595725e6e32ce55269c18aa66041257765d75d1ccd69ae183b5611f5d9"
    end
  end

  def install
    bin.install "postr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postr --version")
  end
end
