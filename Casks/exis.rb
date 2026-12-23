cask "exis" do
  version "2.5.0"
  sha256 "f7486b614c4501dc350bfccdd477571e5e621c3a13c41bfc6f3ee59742e4fdb1"

  url "https://github.com/mduhanfindikci/exis/releases/download/v#{version}/EXIS-v#{version}-AppleSilicon.dmg"
  name "EXIS"
  desc "Unified Memory, Thermal & Local AI Control Center for Apple Silicon Macs"
  homepage "https://github.com/mduhanfindikci/exis"

  depends_on arch: :arm64

  app "EXIS.app"


  zap trash: [
    "~/Library/Application Support/EXIS",
    "~/Library/Caches/com.mduhanfindikci.exis",
    "~/Library/Preferences/com.mduhanfindikci.exis.plist",
    "~/Library/Caches/com.exis.app",
    "~/Library/Preferences/com.exis.app.plist",
  ]

  caveats <<~EOS
    EXIS is an independent, ad-hoc signed open-source build (not Apple notarized).
    To open directly on macOS, run: xattr -dr com.apple.quarantine /Applications/EXIS.app
    Manual fan control remains optional and read-only until you install exis-fan-helper in-app.
    To remove the optional root fan helper before uninstalling, click "Remove Helper" inside EXIS or delete /Library/Application Support/EXIS.
  EOS
end
