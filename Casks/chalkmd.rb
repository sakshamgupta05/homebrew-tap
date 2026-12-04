cask "chalkmd" do
  arch arm: "arm64"

  version "0.1.1"
  sha256 "9baec66548aff16bec8fff44b29ccad5b67c1f450db438d18110510106e6a472"

  url "https://chalkmd.sakshamgupta.dev/downloads/ChalkMD-#{version}-#{arch}.dmg"
  name "ChalkMD"
  desc "Local-first Markdown notes with Mermaid diagrams, Excalidraw sketches, and optional sync"
  homepage "https://chalkmd.sakshamgupta.dev"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "ChalkMD.app"

  zap trash: [
    "~/Library/Application Support/app.chalkmd.desktop",
    "~/Library/Caches/app.chalkmd.desktop",
    "~/Library/Preferences/app.chalkmd.desktop.plist",
    "~/Library/Saved Application State/app.chalkmd.desktop.savedState",
  ]
end
