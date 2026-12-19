class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn from the terminal"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.6/postr_darwin_arm64.tar.gz"
      sha256 "602c35e838e43a22d48d512a580647e2f60b87e5f1411089d9f107a19739e2ee"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.6/postr_darwin_amd64.tar.gz"
      sha256 "9303572c1569f33a60143f48827a75bfa31098fcc2c11dce380dbb1d47d415ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.6/postr_linux_arm64.tar.gz"
      sha256 "033fd6bcc35623e4a0f85b23ff7317164308d9987297e85933c6666a3989c85f"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.6/postr_linux_amd64.tar.gz"
      sha256 "c712d86e2cacea1c6ef66208514c5bbe07e122d6002f293359ae6de536953601"
    end
  end

  def install
    bin.install "postr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postr --version")
  end
end
