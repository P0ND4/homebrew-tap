class DesahogoCli < Formula
  desc "See what is eating your disk and free up space safely, from the terminal"
  homepage "https://github.com/P0ND4/desahogo"
  url "https://github.com/P0ND4/desahogo/releases/download/v0.5.2/desahogo-cli-0.5.2-macos-universal.tar.gz"
  sha256 "0495878c810478b80d44ae1e115e36c7795959901fb01f887774bb96a549efd3"
  license "MIT"

  depends_on :macos

  def install
    bin.install "desahogo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/desahogo version")
  end
end
