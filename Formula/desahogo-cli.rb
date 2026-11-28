class DesahogoCli < Formula
  desc "See what is eating your disk and free up space safely, from the terminal"
  homepage "https://github.com/P0ND4/desahogo"
  url "https://github.com/P0ND4/desahogo/releases/download/v0.5.0/desahogo-cli-0.5.0-macos-universal.tar.gz"
  sha256 "d4b11ab1bc721df04cc7032084038fa1d6944d67d47ecd3bc842b5ae3374663d"
  license "MIT"

  depends_on :macos

  def install
    bin.install "desahogo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/desahogo version")
  end
end
