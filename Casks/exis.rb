cask "exis" do
  version "2.0.0"
  sha256 "588c5bcfbcc70b493e51e9535f107e600cb1bfdef8a033a12de65f467ca9be1d"

  url "https://github.com/mduhanfindikci/exis/releases/download/v#{version}/EXIS-v#{version}-AppleSilicon.dmg"
  name "EXIS"
  desc "Unified Memory, Thermal & Local AI Control Center for Apple Silicon Macs"
  homepage "https://github.com/mduhanfindikci/exis"

  depends_on arch: :arm64

  app "EXIS.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/EXIS.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/EXIS",
    "~/Library/Caches/com.exis.app",
    "~/Library/Preferences/com.exis.app.plist",
  ]
end
