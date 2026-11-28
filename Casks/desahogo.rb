cask "desahogo" do
  version "0.2.1"
  sha256 "696663db91a96a34540e4d77bb2a30ef90abb8389f550e4c8beb9d8be85c81be"

  url "https://github.com/P0ND4/desahogo/releases/download/v#{version}/Desahogo.dmg"
  name "Desahogo"
  desc "See what is eating your disk and free up space safely"
  homepage "https://github.com/P0ND4/desahogo"

  depends_on macos: ">= :big_sur"

  app "Desahogo.app"

  # Desahogo is open source and ad-hoc signed (not notarized by Apple).
  # Removing the quarantine flag lets it open without the Gatekeeper warning.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Desahogo.app"]
  end

  zap trash: [
    "~/Library/Caches/io.github.p0nd4.desahogo",
    "~/Library/HTTPStorages/io.github.p0nd4.desahogo",
    "~/Library/Preferences/io.github.p0nd4.desahogo.plist",
    "~/Library/Saved Application State/io.github.p0nd4.desahogo.savedState",
    "~/Library/WebKit/io.github.p0nd4.desahogo",
  ]

  caveats <<~EOS
    To scan absolutely everything, grant Full Disk Access:
      System Settings → Privacy & Security → Full Disk Access → enable Desahogo
  EOS
end
