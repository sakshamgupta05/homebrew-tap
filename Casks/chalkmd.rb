cask "chalkmd" do
  version "0.1.2"
  sha256 "4d45ad3c09a43bf9743b94cd2f6366fbacdbb992340824db0504da8b9be1fad1"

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
