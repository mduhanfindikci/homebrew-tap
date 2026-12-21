cask "exis" do
  version "2.1.0"
  sha256 "6a8aec0b06b33edfad0f944a166e292f6cc0b8c3b05a988d9bebe283f7a35663"

  url "https://github.com/mduhanfindikci/exis/releases/download/v#{version}/EXIS-v#{version}-AppleSilicon.dmg"
  name "EXIS"
  desc "Unified Memory, Thermal & Local AI Control Center for Apple Silicon Macs"
  homepage "https://github.com/mduhanfindikci/exis"

  depends_on arch: :arm64

  app "EXIS.app"

  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/EXIS.app"],
                   sudo: false,
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/EXIS",
    "~/Library/Caches/com.mduhanfindikci.exis",
    "~/Library/Preferences/com.mduhanfindikci.exis.plist",
    "~/Library/Caches/com.exis.app",
    "~/Library/Preferences/com.exis.app.plist",
  ]

  caveats <<~EOS
    EXIS is an independent, ad-hoc signed open-source build (not Apple notarized).
    This Cask clears the macOS quarantine attribute after installation so EXIS opens directly.
    Manual fan control remains optional and read-only until you install exis-fan-helper in-app.
    To remove the optional root fan helper before uninstalling, click "Remove Helper" inside EXIS or delete /Library/Application Support/EXIS.
  EOS
end
