class DesahogoCli < Formula
  desc "See what is eating your disk and free up space safely, from the terminal"
  homepage "https://github.com/P0ND4/desahogo"
  url "https://github.com/P0ND4/desahogo/releases/download/v0.4.0/desahogo-cli-0.4.0-macos-universal.tar.gz"
  sha256 "2bc122481d42b0a66793172031445e3e0c910f84707be731239f541734d9b3bd"
  license "MIT"

  depends_on :macos

  def install
    bin.install "desahogo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/desahogo version")
  end
end
