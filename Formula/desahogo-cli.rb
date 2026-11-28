class DesahogoCli < Formula
  desc "See what is eating your disk and free up space safely, from the terminal"
  homepage "https://github.com/P0ND4/desahogo"
  url "https://github.com/P0ND4/desahogo/releases/download/v0.5.1/desahogo-cli-0.5.1-macos-universal.tar.gz"
  sha256 "642ff7827b4c89fea46a32a0fee2d47b2af056ca62a93adb31928417c2aea724"
  license "MIT"

  depends_on :macos

  def install
    bin.install "desahogo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/desahogo version")
  end
end
