class Postr < Formula
  desc "Schedule posts to YouTube, Instagram and LinkedIn, from the terminal or a window"
  homepage "https://github.com/nkapila6/postr"

  on_macos do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.9/postr_darwin_arm64.tar.gz"
      sha256 "1dbf4f85136f7069ce5fa558d1dc79b21c377a3bb19303e9241c0a8fc86cb173"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.9/postr_darwin_amd64.tar.gz"
      sha256 "bf84594d76c827c92e2eb45345ee12ef6c7da46534cdd635a006c8f2fd6b9d57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.9/postr_linux_arm64.tar.gz"
      sha256 "11d294f6c9830c7302a70004e24bc7dce7a14eae25220065407f27fb1d3aacb6"
    end
    on_intel do
      url "https://github.com/nkapila6/postr/releases/download/v0.0.9/postr_linux_amd64.tar.gz"
      sha256 "7df5531bcdc806929b8726cfb5c41e567ab652b621819cb7fb4d4b91f4c4c48c"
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
