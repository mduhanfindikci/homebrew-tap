cask "exis" do
  version "2.6.0"
  sha256 "305955ade7994839317ded6b26d5ee5f4bdecf8a0f1d9c6af118f25a80518c0e"

  url "https://github.com/mduhanfindikci/exis/releases/download/v#{version}/EXIS-v#{version}-AppleSilicon.dmg"
  name "EXIS"
  desc "Zero-root local AI, unified memory, storage cleanup & system cockpit for Apple Silicon"
  homepage "https://github.com/mduhanfindikci/exis"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "EXIS.app"

  # Removes only EXIS-owned locations (ExisPaths). Never touches user AI models.
  zap trash: [
    "~/.config/exis",
    "~/.config/localai-guard",
    "~/Library/Application Support/com.mduhanfindikci.exis",
    "~/Library/Application Support/EXIS",
    "~/Library/Caches/com.mduhanfindikci.exis",
    "~/Library/Logs/EXIS",
    "~/Library/Preferences/com.mduhanfindikci.exis.plist",
    "~/Library/LaunchAgents/com.mduhanfindikci.exis.plist",
  ]

  caveats <<~EOS
    EXIS v#{version} runs 100% zero-root and offline by default (localhost / 127.0.0.1 only).
    This build is ad-hoc signed (not Apple notarized). If macOS Gatekeeper blocks first launch:
      xattr -dr com.apple.quarantine /Applications/EXIS.app
    Your local AI models (~/.ollama, ~/.lmstudio, ~/.cache/huggingface) are never touched on uninstall.
  EOS
end
