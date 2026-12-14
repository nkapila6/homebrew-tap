class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn from the terminal"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.1/postr_darwin_arm64.tar.gz"
      sha256 "35a4d535b36c7f47e46bd901c33036597c15420202a9e332141a81ee1fd37e11"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.1/postr_darwin_amd64.tar.gz"
      sha256 "3ffc694a236b18b214fedd45b6682053ec29d4d50008d9f048f26d7aab934276"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.1/postr_linux_arm64.tar.gz"
      sha256 "173a2fdd0bf7c8f56d83ae8bcb69a12d74665527b99812085b687dec8897ca6f"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.1/postr_linux_amd64.tar.gz"
      sha256 "f878472ebcf53881bdac2914b57cd25054877903952e6c464d9042753cb0cc57"
    end
  end

  def install
    bin.install "postr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postr --version")
  end
end
