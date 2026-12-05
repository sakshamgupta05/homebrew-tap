cask "chalkmd" do
  version "0.1.4"
  sha256 "731f2b0cc91ea3ed2472dbbe261b2904a57c2129e96031331e4f082c3c41d40b"

  url "https://chalkmd.sakshamgupta.dev/downloads/ChalkMD_#{version}_aarch64.dmg"
  name "ChalkMD"
  desc "Local-first Markdown notes with Mermaid diagrams, Excalidraw sketches, and optional Cloud Sync"
  homepage "https://chalkmd.sakshamgupta.dev"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "ChalkMD.app"

  zap trash: [
    "~/Library/Application Support/app.chalkmd.desktop",
    "~/Library/Caches/app.chalkmd.desktop",
    "~/Library/Preferences/app.chalkmd.desktop.plist",
    "~/Library/Saved Application State/app.chalkmd.desktop.savedState",
  ]
end
