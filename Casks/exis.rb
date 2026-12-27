cask "exis" do
  version "2.6.0"
  sha256 "305955ade7994839317ded6b26d5ee5f4bdecf8a0f1d9c6af118f25a80518c0e"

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
