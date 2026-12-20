cask "exis" do
  version "2.0.1"
  sha256 "aba37a5fcaf3b7783bdba370907e44808d99ed36f3659b4b966cbac4610ed616"

  url "https://github.com/mduhanfindikci/exis/releases/download/v#{version}/EXIS-v#{version}-AppleSilicon.dmg"
  name "EXIS"
  desc "Unified Memory, Thermal & Local AI Control Center for Apple Silicon Macs"
  homepage "https://github.com/mduhanfindikci/exis"

  depends_on arch: :arm64

  app "EXIS.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/EXIS.app"],
                   sudo: false,
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/EXIS",
    "~/Library/Caches/com.exis.app",
    "~/Library/Preferences/com.exis.app.plist",
  ]

  caveats <<~EOS
    EXIS is an independent, ad-hoc signed open-source build (not Apple notarized).
    This Cask clears the macOS quarantine attribute after installation so EXIS opens directly.
    Manual fan control remains optional and read-only until you install exis-fan-helper in-app.
  EOS
end
