cask "chalkmd" do
  version "0.1.3"
  sha256 "f9da1e4740eddedac831b5854897e6ea7e6bb5d02b2abccdfbc9fb88f2a45397"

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
